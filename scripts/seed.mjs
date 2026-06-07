import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore } from 'firebase-admin/firestore';
import { readFileSync } from 'fs';
import { createHash } from 'crypto';

const SALT = 'mystery_game_v1';

function solutionHash(culpritSuspectId, motive, method) {
  return createHash('sha256')
    .update(`${culpritSuspectId}:${motive}:${method}:${SALT}`)
    .digest('hex');
}

const serviceAccount = JSON.parse(readFileSync('./service-account.json', 'utf8'));

initializeApp({ credential: cert(serviceAccount) });

const db = getFirestore();

// ─── CASO 1 ───────────────────────────────────────────────────────────────────

const caso = {
  id: 'caso-01',
  title: 'A Morte do Colecionador',
  synopsis:
    'Renato Valdez foi encontrado morto em seu escritório trancado. Veneno no copo de vinho. Quatro suspeitos. Você tem 3 tentativas.',
  difficulty: 'easy',
  estimatedMinutes: 45,
  isFree: true,
  coverAsset: 'assets/cases/caso-01/cover.jpg',
  sceneAsset: 'assets/cases/caso-01/scene.jpg',
};

const suspects = [
  {
    id: 'suspeito-01',
    caseId: 'caso-01',
    name: 'Carla Valdez',
    role: 'Sobrinha e herdeira',
    avatarAsset: 'assets/cases/caso-01/suspects/carla.jpg',
    hasOpportunity: true,
    hasMotive: true,
    initialStatement:
      'Eu amava meu tio. Sim, estávamos em conflito por causa da herança, mas nunca faria isso com ele.',
    dialogueKeys: ['heranca', 'testamento', 'noite_do_crime', 'relacionamento'],
  },
  {
    id: 'suspeito-02',
    caseId: 'caso-01',
    name: 'Marcos Dutra',
    role: 'Sócio de negócios',
    avatarAsset: 'assets/cases/caso-01/suspects/marcos.jpg',
    hasOpportunity: true,
    hasMotive: true,
    initialStatement:
      'Tínhamos uma reunião naquela noite, mas ela foi cancelada. Fui embora cedo, posso provar.',
    dialogueKeys: ['divida', 'reuniao_cancelada', 'saida_precipitada', 'recibo_farmacia'],
  },
  {
    id: 'suspeito-03',
    caseId: 'caso-01',
    name: 'Lúcia Ferreira',
    role: 'Assistente pessoal',
    avatarAsset: 'assets/cases/caso-01/suspects/lucia.jpg',
    hasOpportunity: true,
    hasMotive: true,
    initialStatement:
      'Fui demitida na véspera sem aviso. Estava furiosa, mas não a ponto de fazer algo assim.',
    dialogueKeys: ['demissao', 'chave_duplicada', 'acesso_escritorio', 'alibi'],
  },
  {
    id: 'suspeito-04',
    caseId: 'caso-01',
    name: 'André Ramos',
    role: 'Restaurador de arte',
    avatarAsset: 'assets/cases/caso-01/suspects/andre.jpg',
    hasOpportunity: false,
    hasMotive: true,
    initialStatement:
      'Descobri que várias peças da coleção eram falsificações. Confrontei Renato à tarde e fui embora.',
    dialogueKeys: ['falsificacoes', 'confronto', 'horario_saida', 'ameaca'],
  },
];

const clues = [
  {
    id: 'pista-01',
    caseId: 'caso-01',
    title: 'Copo de vinho',
    description:
      'Sedimento no fundo do copo. O laudo toxicológico indica presença de Digoxina em dose letal.',
    type: 'physical',
    weight: 3,
    imageAsset: 'assets/cases/caso-01/clues/copo.jpg',
    locationId: 'escritorio',
  },
  {
    id: 'pista-02',
    caseId: 'caso-01',
    title: 'Testamento recente',
    description:
      'Alterado há 3 dias por um notário. Carla Valdez foi removida como herdeira principal e substituída por uma ONG.',
    type: 'documentary',
    weight: 2,
    imageAsset: 'assets/cases/caso-01/clues/testamento.jpg',
    locationId: 'escritorio',
  },
  {
    id: 'pista-03',
    caseId: 'caso-01',
    title: 'Recibo de farmácia',
    description:
      'Compra de Digoxina feita dois dias antes, em nome falso. Perito grafológico confirma: a assinatura condiz com Marcos Dutra.',
    type: 'documentary',
    weight: 3,
    imageAsset: 'assets/cases/caso-01/clues/recibo.jpg',
    locationId: 'bolso_casaco',
  },
  {
    id: 'pista-04',
    caseId: 'caso-01',
    title: 'Chave duplicada',
    description:
      'Cópia da chave do escritório encontrada na gaveta da mesa. Identificada como cópia de emergência que Lúcia guardava.',
    type: 'physical',
    weight: 1,
    imageAsset: 'assets/cases/caso-01/clues/chave.jpg',
    locationId: 'escritorio',
  },
  {
    id: 'pista-05',
    caseId: 'caso-01',
    title: 'Depoimento do vizinho',
    description:
      'O vizinho ouviu uma discussão acalorada por volta das 22h. Identificou uma voz masculina grave — não era a de Renato.',
    type: 'testimonial',
    weight: 2,
    imageAsset: null,
    locationId: null,
  },
  {
    id: 'pista-06',
    caseId: 'caso-01',
    title: 'Mensagem no celular',
    description:
      'SMS de número não identificado recebido três dias antes: "Pague até amanhã ou se arrependa." O número foi rastreado até um chip pré-pago comprado perto do escritório de Marcos.',
    type: 'documentary',
    weight: 2,
    imageAsset: 'assets/cases/caso-01/clues/sms.jpg',
    locationId: 'celular_vitima',
  },
  {
    id: 'pista-07',
    caseId: 'caso-01',
    title: 'Agenda do escritório',
    description:
      'Reunião com "M.D." marcada para 21h30 daquela noite. Nenhum cancelamento registrado na agenda de Renato.',
    type: 'documentary',
    weight: 1,
    imageAsset: 'assets/cases/caso-01/clues/agenda.jpg',
    locationId: 'escritorio',
  },
  {
    id: 'pista-08',
    caseId: 'caso-01',
    title: 'Depoimento da governanta',
    description:
      'A governanta viu Marcos Dutra saindo às pressas por volta das 23h. Ele esqueceu o casaco — o mesmo onde foi encontrado o recibo da farmácia.',
    type: 'testimonial',
    weight: 2,
    imageAsset: null,
    locationId: null,
  },
];

const solutionPlain = { culpritSuspectId: 'suspeito-02', motive: 'divida', method: 'veneno' };
const solution = {
  answerHash: solutionHash(solutionPlain.culpritSuspectId, solutionPlain.motive, solutionPlain.method),
};

// ─── ESCRITA NO FIRESTORE ─────────────────────────────────────────────────────

async function seed() {
  console.log('🔥 Iniciando seed do Firestore...\n');

  // Caso principal
  await db.collection('cases').doc('caso-01').set(caso);
  console.log('✅ Caso criado: caso-01');

  // Suspeitos
  for (const suspect of suspects) {
    await db.collection('cases').doc('caso-01').collection('suspects').doc(suspect.id).set(suspect);
    console.log(`✅ Suspeito: ${suspect.name}`);
  }

  // Pistas
  for (const clue of clues) {
    await db.collection('cases').doc('caso-01').collection('clues').doc(clue.id).set(clue);
    console.log(`✅ Pista: ${clue.title}`);
  }

  // Solução como hash (client pode ler mas não consegue reverter)
  await db.collection('solutions').doc('caso-01').set(solution);
  console.log('✅ Solução criada (hash SHA-256)');

  console.log('\n🎉 Seed concluído com sucesso!');
}

seed().catch((err) => {
  console.error('❌ Erro no seed:', err);
  process.exit(1);
});
