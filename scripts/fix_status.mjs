/**
 * Atualiza casos que estão sem status no Firestore.
 *
 * Uso:
 *   node scripts/fix_status.mjs                   # dry-run (mostra o que seria alterado)
 *   node scripts/fix_status.mjs --apply            # aplica as alterações
 *   node scripts/fix_status.mjs --status available # define outro status (default: available)
 *   node scripts/fix_status.mjs --review-status approved --apply
 */

import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';
import { readFileSync } from 'fs';

// ─── CLI args ─────────────────────────────────────────────────────────────────

const args = process.argv.slice(2);
const hasFlag = (flag) => args.includes(flag);
const get = (flag, fallback) => {
  const i = args.indexOf(flag);
  return i !== -1 ? args[i + 1] ?? fallback : fallback;
};

const apply       = hasFlag('--apply');
const targetStatus       = get('--status', 'available');
const targetReviewStatus = get('--review-status', 'approved');

const VALID_STATUS        = ['locked', 'available', 'inProgress', 'completed'];
const VALID_REVIEW_STATUS = ['pendingReview', 'approved', 'rejected'];

if (!VALID_STATUS.includes(targetStatus)) {
  console.error(`❌ --status inválido: "${targetStatus}". Valores válidos: ${VALID_STATUS.join(', ')}`);
  process.exit(1);
}
if (!VALID_REVIEW_STATUS.includes(targetReviewStatus)) {
  console.error(`❌ --review-status inválido: "${targetReviewStatus}". Valores válidos: ${VALID_REVIEW_STATUS.join(', ')}`);
  process.exit(1);
}

// ─── Firebase ─────────────────────────────────────────────────────────────────

const serviceAccount = JSON.parse(readFileSync('./service-account.json', 'utf8'));
initializeApp({ credential: cert(serviceAccount) });
const db = getFirestore();

// ─── Main ─────────────────────────────────────────────────────────────────────

async function main() {
  console.log('🎭 Mystery Game — Fix Status\n');
  if (!apply) console.log('  (dry-run — use --apply para salvar)\n');

  const snap = await db.collection('cases').get();

  if (snap.empty) {
    console.log('Nenhum caso encontrado em cases/.');
    return;
  }

  const toUpdate = snap.docs.filter((doc) => {
    const d = doc.data();
    return !d.status || !d.reviewStatus;
  });

  if (toUpdate.length === 0) {
    console.log('✅ Todos os casos já possuem status. Nada a fazer.');
    return;
  }

  console.log(`Casos sem status encontrados: ${toUpdate.length}\n`);

  for (const doc of toUpdate) {
    const d = doc.data();
    const missing = [!d.status && 'status', !d.reviewStatus && 'reviewStatus']
      .filter(Boolean)
      .join(', ');

    const update = {};
    if (!d.status)        update.status        = targetStatus;
    if (!d.reviewStatus)  update.reviewStatus  = targetReviewStatus;
    if (apply)            update.statusFixedAt = FieldValue.serverTimestamp();

    console.log(`  ${doc.id}  "${d.title ?? '(sem título)'}"`);
    console.log(`    campos ausentes : ${missing}`);
    console.log(`    novo valor      : ${JSON.stringify(update)}`);

    if (apply) {
      await db.collection('cases').doc(doc.id).update(update);
      console.log(`    ✅ atualizado`);
    }
    console.log();
  }

  if (apply) {
    console.log(`🎉 ${toUpdate.length} caso(s) atualizado(s).`);
  } else {
    console.log(`Rode com --apply para aplicar as alterações acima.`);
  }
}

main().catch((err) => {
  console.error('\n❌ Erro:', err.message);
  process.exit(1);
});
