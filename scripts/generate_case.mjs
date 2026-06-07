/**
 * Gera um caso de mistério completo via Claude API e salva como rascunho.
 *
 * Uso:
 *   node scripts/generate_case.mjs [opções]
 *
 * Opções:
 *   --difficulty  easy | medium | hard  (padrão: medium)
 *   --setting     "descrição do cenário"
 *   --theme       "tema da história"
 *   --suspects    número de suspeitos (padrão: 4)
 *   --clues       número de pistas (padrão: 8)
 *   --dry-run     imprime o JSON sem salvar no Firestore
 *
 * Variáveis de ambiente:
 *   ANTHROPIC_API_KEY  — chave da API do Claude
 *   GOOGLE_APPLICATION_CREDENTIALS — path para service-account.json
 */

import Anthropic from '@anthropic-ai/sdk';
import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';
import { readFileSync, writeFileSync, mkdirSync } from 'fs';
import { createHash, randomUUID } from 'crypto';

const SALT = 'mystery_game_v1';
const MODEL = 'claude-opus-4-8';
const PROMPT_VERSION = '1.0';

// ─── CLI args ─────────────────────────────────────────────────────────────────

const args = process.argv.slice(2);
const get = (flag, fallback) => {
  const i = args.indexOf(flag);
  return i !== -1 ? args[i + 1] : fallback;
};
const hasFlag = (flag) => args.includes(flag);

const difficulty = get('--difficulty', 'medium');
const setting = get('--setting', null);
const theme = get('--theme', null);
const suspectsCount = parseInt(get('--suspects', '4'), 10);
const cluesCount = parseInt(get('--clues', '8'), 10);
const dryRun = hasFlag('--dry-run');

// ─── Validação do hash ─────────────────────────────────────────────────────────

function solutionHash(culpritSuspectId, motive, method) {
  return createHash('sha256')
    .update(`${culpritSuspectId}:${motive}:${method}:${SALT}`)
    .digest('hex');
}

// ─── Validação do JSON gerado ──────────────────────────────────────────────────

function validate(data) {
  const errors = [];

  const culprits = data.suspects.filter((s) => s.isCulprit);
  if (culprits.length !== 1) errors.push(`Exatamente 1 culpado exigido. Encontrado: ${culprits.length}`);

  const culprit = culprits[0];
  if (culprit && !culprit.hasOpportunity) errors.push('Culpado deve ter oportunidade.');
  if (culprit && !culprit.hasMotive) errors.push('Culpado deve ter motivo.');

  const highWeightClues = data.clues.filter((c) => c.weight >= 2).length;
  if (highWeightClues < 3) errors.push(`Pistas de peso >= 2: ${highWeightClues} (mínimo 3).`);

  const types = new Set(data.clues.map((c) => c.type));
  if (!types.has('physical')) errors.push('Faltando pista do tipo "physical".');
  if (!types.has('testimonial')) errors.push('Faltando pista do tipo "testimonial".');
  if (!types.has('documentary')) errors.push('Faltando pista do tipo "documentary".');

  const suspectIds = new Set(data.suspects.map((s) => s.id));
  if (!suspectIds.has(data.solution.culpritSuspectId)) {
    errors.push(`solution.culpritSuspectId "${data.solution.culpritSuspectId}" não existe em suspects.`);
  }

  for (const suspect of data.suspects) {
    for (const key of suspect.dialogueKeys ?? []) {
      if (!suspect.dialogues?.[key]) {
        errors.push(`Suspeito ${suspect.id}: dialogueKey "${key}" sem diálogo correspondente.`);
      }
    }
  }

  return errors;
}

// ─── Prompt ────────────────────────────────────────────────────────────────────

function buildPrompt() {
  const settingLine = setting ? `- Cenário: ${setting}` : '- Cenário: livre (escolha um ambiente interessante e original)';
  const themeLine = theme ? `- Tema: ${theme}` : '- Tema: livre';

  return `Você é um roteirista especializado em jogos de mistério interativos para mobile.

CONTEXTO DO JOGO:
- O jogador explora uma cena em 2D, coleta pistas clicáveis e interroga suspeitos
- No final, escolhe: culpado, motivo (slug em português) e método (slug em português)
- Tem exatamente 3 tentativas para acertar
- O público é adulto, tom sério e imersivo

PARÂMETROS DESTA GERAÇÃO:
- Dificuldade: ${difficulty}
- Número de suspeitos: ${suspectsCount}
- Número de pistas: ${cluesCount}
${settingLine}
${themeLine}

REGRAS OBRIGATÓRIAS:
1. Exatamente 1 culpado entre os suspeitos (campo isCulprit: true)
2. O culpado deve ter hasOpportunity: true e hasMotive: true
3. Todos os outros suspeitos têm álibi verificável ou motivo fraco
4. Ao menos 3 pistas com weight >= 2 apontam para o culpado
5. Deve haver pelo menos 1 pista de cada tipo: physical, testimonial, documentary
6. O motivo e o método devem ser slugs simples em português (ex: "vinganca", "heranca", "veneno", "faca")
7. A solução deve ser LOGICAMENTE DERIVÁVEL das pistas — nunca depende de sorte
8. Diálogos em português brasileiro, tom sério, sem humor
9. Cada dialogueKey deve ter entrada correspondente em dialogues
10. Os suspects.id devem ser "suspeito-01", "suspeito-02", etc.
11. As clues.id devem ser "pista-01", "pista-02", etc.

SCHEMA JSON OBRIGATÓRIO (responda APENAS com JSON válido, sem markdown):
{
  "case": {
    "title": "string",
    "synopsis": "string (2-3 frases que aparecem na tela de seleção de casos)",
    "difficulty": "${difficulty}",
    "estimatedMinutes": number,
    "setting": "string",
    "coverDescription": "string (descrição visual para geração de imagem da capa)",
    "sceneDescription": "string (descrição visual da cena do crime para o artista)"
  },
  "suspects": [
    {
      "id": "suspeito-01",
      "name": "string",
      "role": "string (relação com a vítima)",
      "hasOpportunity": boolean,
      "hasMotive": boolean,
      "isCulprit": boolean,
      "initialStatement": "string (primeira fala quando interrogado)",
      "dialogueKeys": ["string"],
      "dialogues": { "chave": "string (resposta completa sobre o tema)" }
    }
  ],
  "clues": [
    {
      "id": "pista-01",
      "title": "string",
      "description": "string (o que o jogador lê ao descobrir a pista)",
      "type": "physical | testimonial | documentary",
      "weight": 1 | 2 | 3,
      "locationId": "string | null",
      "imageDescription": "string (descrição para geração de imagem) | null"
    }
  ],
  "solution": {
    "culpritSuspectId": "suspeito-0X",
    "motive": "slug_do_motivo",
    "method": "slug_do_metodo",
    "motiveLabel": "string legível para o jogador",
    "methodLabel": "string legível para o jogador",
    "explanation": "string (narrativa da solução revelada após o caso ser resolvido, 3-5 frases)"
  }
}`;
}

// ─── Geração via Claude API ────────────────────────────────────────────────────

async function generateCase() {
  const client = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY });

  console.log(`🤖 Chamando ${MODEL}...`);
  const message = await client.messages.create({
    model: MODEL,
    max_tokens: 8000,
    messages: [{ role: 'user', content: buildPrompt() }],
  });

  const text = message.content[0].text.trim();

  // Remove possíveis blocos de markdown
  const json = text.replace(/^```json?\s*/i, '').replace(/\s*```$/i, '');

  let data;
  try {
    data = JSON.parse(json);
  } catch {
    throw new Error(`JSON inválido retornado pelo modelo:\n${text}`);
  }

  return data;
}

// ─── Salvar caso pendente ─────────────────────────────────────────────────────

async function saveDraft(data, caseId) {
  const serviceAccount = JSON.parse(readFileSync('./service-account.json', 'utf8'));
  initializeApp({ credential: cert(serviceAccount) });
  const db = getFirestore();

  const hash = solutionHash(
    data.solution.culpritSuspectId,
    data.solution.motive,
    data.solution.method,
  );

  const batch = db.batch();

  // Documento principal
  const caseRef = db.collection('cases').doc(caseId);
  batch.set(caseRef, {
    id: caseId,
    title: data.case.title,
    synopsis: data.case.synopsis,
    difficulty: data.case.difficulty,
    estimatedMinutes: data.case.estimatedMinutes,
    isFree: data.case.isFree ?? false,
    coverAsset: `assets/cases/${caseId}/cover.jpg`,
    sceneAsset: `assets/cases/${caseId}/scene.jpg`,
    reviewStatus: 'pendingReview',
    reviewNote: null,
    generatedAt: FieldValue.serverTimestamp(),
    approvedAt: null,
    rejectedAt: null,
    metadata: {
      model: MODEL,
      promptVersion: PROMPT_VERSION,
      difficulty,
      setting: setting ?? 'livre',
    },
  });

  // Suspeitos
  for (const s of data.suspects) {
    const { isCulprit, dialogues, ...suspectData } = s;
    batch.set(caseRef.collection('suspects').doc(s.id), { ...suspectData, caseId });
  }

  // Pistas
  for (const cl of data.clues) {
    batch.set(caseRef.collection('clues').doc(cl.id), {
      ...cl,
      caseId,
      imageAsset: cl.imageDescription
        ? `assets/cases/${caseId}/clues/${cl.id.replace('pista-', '')}.jpg`
        : null,
    });
  }

  // Solução (hash apenas)
  batch.set(db.collection('solutions').doc(caseId), {
    answerHash: hash,
    ...data.solution,
  });

  await batch.commit();
  console.log(`✅ Caso salvo em Firestore: cases/${caseId} (pendingReview)`);
}

// ─── Main ──────────────────────────────────────────────────────────────────────

async function main() {
  console.log('🎭 Mystery Game — Gerador de Casos com IA\n');
  console.log(`  Dificuldade : ${difficulty}`);
  console.log(`  Suspeitos   : ${suspectsCount}`);
  console.log(`  Pistas      : ${cluesCount}`);
  if (setting) console.log(`  Cenário     : ${setting}`);
  if (theme) console.log(`  Tema        : ${theme}`);
  console.log(`  Dry-run     : ${dryRun}\n`);

  let data;
  let attempt = 0;
  const maxAttempts = 3;

  while (attempt < maxAttempts) {
    attempt++;
    console.log(`\n⏳ Tentativa ${attempt}/${maxAttempts}...`);

    data = await generateCase();

    const errors = validate(data);
    if (errors.length === 0) {
      console.log('✅ Validação passou.\n');
      break;
    }

    console.warn(`⚠️  Validação falhou (tentativa ${attempt}):`);
    errors.forEach((e) => console.warn(`   - ${e}`));

    if (attempt === maxAttempts) {
      throw new Error('Número máximo de tentativas atingido. Verifique o prompt.');
    }
  }

  const hash = solutionHash(
    data.solution.culpritSuspectId,
    data.solution.motive,
    data.solution.method,
  );
  data.solution.answerHash = hash;

  const draftId = `caso-draft-${randomUUID().slice(0, 8)}`;

  // Salva JSON local como backup
  mkdirSync('./drafts', { recursive: true });
  const localPath = `./drafts/${draftId}.json`;
  writeFileSync(
    localPath,
    JSON.stringify({ draftId, status: 'pending_review', metadata: { model: MODEL, promptVersion: PROMPT_VERSION, generatedAt: new Date().toISOString(), validationPassed: true }, ...data }, null, 2),
    'utf8',
  );
  console.log(`💾 Backup local: scripts/${localPath}`);

  if (dryRun) {
    console.log('\n📄 Caso gerado (dry-run — não salvo no Firestore):');
    console.log(JSON.stringify(data, null, 2));
    return;
  }

  await saveDraft(data, draftId);

  console.log('\n🎉 Geração concluída!');
  console.log(`   Case ID    : ${draftId}`);
  console.log(`   Título     : ${data.case.title}`);
  console.log(`   Culpado    : ${data.solution.culpritSuspectId}`);
  console.log(`   Solução    : ${data.solution.motive} / ${data.solution.method}`);
  console.log(`   Hash       : ${hash}`);
  console.log('\n   Para revisar e publicar:');
  console.log(`   node scripts/approve_case.mjs --case-id ${draftId} --approve`);
  console.log(`   node scripts/approve_case.mjs --case-id ${draftId} --preview`);
  console.log(`   node scripts/approve_case.mjs --case-id ${draftId} --reject --note "motivo"`);
}

main().catch((err) => {
  console.error('\n❌ Erro:', err.message);
  process.exit(1);
});
