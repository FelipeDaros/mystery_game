/**
 * Revisa um caso gerado pela IA e atualiza seu status no Firestore.
 *
 * Uso:
 *   node scripts/approve_case.mjs --case-id <id> --approve
 *   node scripts/approve_case.mjs --case-id <id> --preview
 *   node scripts/approve_case.mjs --case-id <id> --reject --note "motivo"
 *
 * Exemplos:
 *   node scripts/approve_case.mjs --case-id caso-draft-abc12345 --preview
 *   node scripts/approve_case.mjs --case-id caso-draft-abc12345 --approve
 *   node scripts/approve_case.mjs --case-id caso-draft-abc12345 --reject --note "Suspeitos muito óbvios"
 */

import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';
import { readFileSync } from 'fs';

// ─── CLI args ─────────────────────────────────────────────────────────────────

const args = process.argv.slice(2);
const get = (flag, fallback = null) => {
  const i = args.indexOf(flag);
  return i !== -1 ? args[i + 1] ?? fallback : fallback;
};
const hasFlag = (flag) => args.includes(flag);

const caseId = get('--case-id');
const approve = hasFlag('--approve');
const preview = hasFlag('--preview');
const reject = hasFlag('--reject');
const rejectNote = get('--note', '');

if (!caseId) {
  console.error('❌ Informe --case-id <id>');
  process.exit(1);
}
if (!approve && !preview && !reject) {
  console.error('❌ Informe --approve, --preview ou --reject');
  process.exit(1);
}

// ─── Firebase ─────────────────────────────────────────────────────────────────

const serviceAccount = JSON.parse(readFileSync('./service-account.json', 'utf8'));
initializeApp({ credential: cert(serviceAccount) });
const db = getFirestore();

// ─── Carregar caso ────────────────────────────────────────────────────────────

async function loadCase() {
  const snap = await db.collection('cases').doc(caseId).get();
  if (!snap.exists) throw new Error(`Caso "${caseId}" não encontrado em cases/.`);

  const data = snap.data();
  if (data.reviewStatus === 'approved') {
    throw new Error(`Caso "${caseId}" já está aprovado.`);
  }
  if (data.reviewStatus === 'rejected' && !preview) {
    throw new Error(`Caso "${caseId}" já foi rejeitado. Gere um novo.`);
  }
  return data;
}

async function loadSubcollections() {
  const [suspectsSnap, cluesSnap] = await Promise.all([
    db.collection('cases').doc(caseId).collection('suspects').get(),
    db.collection('cases').doc(caseId).collection('clues').get(),
  ]);
  return {
    suspects: suspectsSnap.docs.map((d) => d.data()),
    clues: cluesSnap.docs.map((d) => d.data()),
  };
}

async function loadSolution() {
  const snap = await db.collection('solutions').doc(caseId).get();
  return snap.exists ? snap.data() : null;
}

// ─── Preview ──────────────────────────────────────────────────────────────────

async function printPreview(caseData) {
  const { suspects, clues } = await loadSubcollections();
  const solution = await loadSolution();

  console.log('\n══════════════════════════════════════════════════');
  console.log(`  ${caseData.title}`);
  console.log(`  ${caseData.difficulty?.toUpperCase()} · ${caseData.estimatedMinutes} min`);
  console.log(`  Status: ${caseData.reviewStatus}`);
  console.log('══════════════════════════════════════════════════');
  console.log(`\n  ${caseData.synopsis}\n`);

  console.log('── SUSPEITOS ─────────────────────────────────────');
  for (const s of suspects) {
    const tags = [
      s.hasMotive ? 'motivo' : '',
      s.hasOpportunity ? 'oportunidade' : '',
    ].filter(Boolean).join(', ');
    console.log(`  ${s.id}  ${s.name} (${s.role})  [${tags}]`);
    if (s.initialStatement) {
      console.log(`         "${s.initialStatement.slice(0, 80)}..."`);
    }
  }

  console.log('\n── PISTAS ────────────────────────────────────────');
  for (const cl of clues) {
    const stars = '★'.repeat(cl.weight) + '☆'.repeat(3 - cl.weight);
    console.log(`  ${cl.id}  [${(cl.type ?? '').padEnd(11)}] ${stars}  ${cl.title}`);
    console.log(`         ${cl.description.slice(0, 90)}...`);
  }

  if (solution) {
    console.log('\n── SOLUÇÃO ───────────────────────────────────────');
    console.log(`  Culpado : ${solution.culpritSuspectId}`);
    console.log(`  Motivo  : ${solution.motive} (${solution.motiveLabel})`);
    console.log(`  Método  : ${solution.method} (${solution.methodLabel})`);
    console.log(`  Hash    : ${solution.answerHash}`);
    if (solution.explanation) console.log(`\n  ${solution.explanation}`);
  }

  console.log('══════════════════════════════════════════════════\n');
}

// ─── Aprovar ──────────────────────────────────────────────────────────────────

async function approveCase() {
  await db.collection('cases').doc(caseId).update({
    reviewStatus: 'approved',
    reviewNote: null,
    approvedAt: FieldValue.serverTimestamp(),
  });
  console.log(`✅ Caso ${caseId} aprovado — agora visível no app.`);
}

// ─── Rejeitar ─────────────────────────────────────────────────────────────────

async function rejectCase() {
  await db.collection('cases').doc(caseId).update({
    reviewStatus: 'rejected',
    reviewNote: rejectNote || null,
    rejectedAt: FieldValue.serverTimestamp(),
  });
  console.log(`❌ Caso ${caseId} rejeitado.`);
  if (rejectNote) console.log(`   Nota: ${rejectNote}`);
}

// ─── Main ──────────────────────────────────────────────────────────────────────

async function main() {
  console.log('🎭 Mystery Game — Revisão de Casos\n');

  const caseData = await loadCase();

  if (preview || approve) {
    await printPreview(caseData);
  }

  if (preview) {
    console.log('(modo preview — nada alterado)\n');
    return;
  }

  if (reject) {
    await rejectCase();
    return;
  }

  await approveCase();
}

main().catch((err) => {
  console.error('\n❌ Erro:', err.message);
  process.exit(1);
});
