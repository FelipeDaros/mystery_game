import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';

const _salt = 'mystery_game_v1';

class AccusationService {
  AccusationService()
      : _db = FirebaseFirestore.instance,
        _auth = FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String _computeHash(String culpritSuspectId, String motive, String method) {
    final input = '$culpritSuspectId:$motive:$method:$_salt';
    return sha256.convert(utf8.encode(input)).toString();
  }

  Future<AccusationServiceResult> validate({
    required String caseId,
    required String culpritSuspectId,
    required String motive,
    required String method,
  }) async {
    final playerId = _auth.currentUser?.uid;
    if (playerId == null) throw Exception('Usuário não autenticado');

    // Lê progresso atual para checar tentativas
    final progressRef = _db
        .collection('players')
        .doc(playerId)
        .collection('progress')
        .doc(caseId);

    final progressSnap = await progressRef.get();
    final attemptsUsed = ((progressSnap.data()?['accusationAttempts'] as int?) ?? 0) + 1;
    const maxAttempts = 3;

    if (attemptsUsed > maxAttempts) {
      throw Exception('Número máximo de tentativas atingido.');
    }

    // Lê o hash da solução do Firestore
    final solutionSnap = await _db.collection('solutions').doc(caseId).get();
    if (!solutionSnap.exists) throw Exception('Solução não encontrada.');

    final answerHash = solutionSnap.data()!['answerHash'] as String;
    final accusationHash = _computeHash(culpritSuspectId, motive, method);
    final isCorrect = accusationHash == answerHash;

    final attemptsLeft = maxAttempts - attemptsUsed;
    final caseOver = isCorrect || attemptsLeft == 0;

    // Persiste progresso
    await progressRef.set({
      'accusationAttempts': attemptsUsed,
      'progress': isCorrect ? 'solved' : caseOver ? 'failed' : 'inProgress',
      if (caseOver) 'completedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    // Salva evento
    await _db
        .collection('players')
        .doc(playerId)
        .collection('events')
        .add({
      'type': 'accusation_submitted',
      'caseId': caseId,
      'payload': {
        'culpritSuspectId': culpritSuspectId,
        'motive': motive,
        'method': method,
        'isCorrect': isCorrect,
      },
      'createdAt': FieldValue.serverTimestamp(),
    });

    return AccusationServiceResult(
      isCorrect: isCorrect,
      attemptsUsed: attemptsUsed,
      attemptsLeft: attemptsLeft,
    );
  }
}

class AccusationServiceResult {
  const AccusationServiceResult({
    required this.isCorrect,
    required this.attemptsUsed,
    required this.attemptsLeft,
  });

  final bool isCorrect;
  final int attemptsUsed;
  final int attemptsLeft;
}
