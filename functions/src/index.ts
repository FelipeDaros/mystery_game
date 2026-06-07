import * as admin from "firebase-admin";
import { onCall, HttpsError } from "firebase-functions/v2/https";

admin.initializeApp();
const db = admin.firestore();

// ─── validateAccusation ───────────────────────────────────────────────────────

interface AccusationRequest {
  caseId: string;
  culpritSuspectId: string;
  motive: string;
  method: string;
}

interface AccusationResponse {
  isCorrect: boolean;
  attemptsUsed: number;
  attemptsLeft: number;
  solution?: { culpritSuspectId: string; motive: string; method: string };
}

export const validateAccusation = onCall<AccusationRequest>(
  { region: "us-central1" },
  async (request) => {
    // Exige autenticação
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Usuário não autenticado.");
    }

    const { caseId, culpritSuspectId, motive, method } = request.data;
    const playerId = request.auth.uid;

    if (!caseId || !culpritSuspectId || !motive || !method) {
      throw new HttpsError("invalid-argument", "Campos obrigatórios ausentes.");
    }

    // Lê solução — só acessível pelo Admin SDK (client bloqueado pelas rules)
    const solutionDoc = await db.collection("solutions").doc(caseId).get();
    if (!solutionDoc.exists) {
      throw new HttpsError("not-found", `Solução para o caso ${caseId} não encontrada.`);
    }
    const solution = solutionDoc.data()!;

    // Lê progresso atual do jogador
    const progressRef = db.collection("players").doc(playerId).collection("progress").doc(caseId);
    const progressDoc = await progressRef.get();
    const progress = progressDoc.data() ?? { accusationAttempts: 0 };

    const attemptsUsed = (progress.accusationAttempts ?? 0) + 1;
    const maxAttempts = 3;

    if (attemptsUsed > maxAttempts) {
      throw new HttpsError("failed-precondition", "Número máximo de tentativas atingido.");
    }

    const isCorrect =
      culpritSuspectId === solution.culpritSuspectId &&
      motive === solution.motive &&
      method === solution.method;

    const attemptsLeft = maxAttempts - attemptsUsed;
    const caseOver = isCorrect || attemptsLeft === 0;

    // Salva progresso atualizado
    await progressRef.set(
      {
        accusationAttempts: attemptsUsed,
        progress: isCorrect ? "solved" : caseOver ? "failed" : "inProgress",
        completedAt: caseOver ? admin.firestore.FieldValue.serverTimestamp() : null,
      },
      { merge: true }
    );

    // Salva evento para histórico
    await db.collection("players").doc(playerId).collection("events").add({
      type: "accusation_submitted",
      caseId,
      payload: { culpritSuspectId, motive, method, isCorrect },
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    // Atualiza leaderboard se acertou
    if (isCorrect) {
      const scoreDoc = await progressRef.get();
      const score = scoreDoc.data()?.score ?? 0;
      await db
        .collection("leaderboards")
        .doc(caseId)
        .collection("scores")
        .doc(playerId)
        .set({ playerId, score, solvedAt: admin.firestore.FieldValue.serverTimestamp() });
    }

    const response: AccusationResponse = {
      isCorrect,
      attemptsUsed,
      attemptsLeft,
    };

    // Só revela a solução quando o caso termina (acerto ou derrota)
    if (caseOver && !isCorrect) {
      response.solution = {
        culpritSuspectId: solution.culpritSuspectId,
        motive: solution.motive,
        method: solution.method,
      };
    }

    return response;
  }
);
