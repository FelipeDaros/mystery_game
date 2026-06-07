import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Stream do usuário autenticado — null enquanto não autenticado
final authStateProvider = StreamProvider<User?>(
  (ref) => FirebaseAuth.instance.authStateChanges(),
);

// Garante que sempre há um usuário (anônimo se necessário)
final authInitProvider = FutureProvider<User>((ref) async {
  final auth = FirebaseAuth.instance;

  if (auth.currentUser != null) return auth.currentUser!;

  final credential = await auth.signInAnonymously();
  return credential.user!;
});
