import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mystery_shared/mystery_shared.dart';

import 'case_repository.dart';

final caseRepositoryProvider = Provider<FirestoreCaseRepository>(
  (ref) => FirestoreCaseRepository(FirebaseFirestore.instance),
);

final casesProvider = FutureProvider<List<MysteryCase>>((ref) {
  return ref.watch(caseRepositoryProvider).getCases();
});

final caseByIdProvider = FutureProvider.family<MysteryCase?, String>((ref, id) {
  return ref.watch(caseRepositoryProvider).getCaseById(id);
});
