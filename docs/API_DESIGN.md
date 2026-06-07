# API Design

## Visão Geral

O projeto **não usa API REST ou RPC própria**. Toda a comunicação com o backend é feita diretamente via **Firebase SDK** (Firestore + Auth) no client Flutter. Não há servidor intermediário.

---

## Leitura de Dados (Firestore)

### Casos disponíveis

```dart
// FirestoreCaseRepository.getCases()
FirebaseFirestore.instance
  .collection('cases')
  .snapshots()   // StreamProvider — reativo
```

**Retorno:** `Stream<List<MysteryCase>>`

---

### Caso por ID

```dart
// FirestoreCaseRepository.getCaseById(caseId)
FirebaseFirestore.instance
  .collection('cases')
  .doc(caseId)
  .get()
```

**Retorno:** `Future<MysteryCase>`

---

### Pistas do caso

```dart
// FirestoreCaseRepository.getClues(caseId)
FirebaseFirestore.instance
  .collection('cases')
  .doc(caseId)
  .collection('clues')
  .get()
```

**Retorno:** `Future<List<Clue>>`

---

### Suspeitos do caso

```dart
// FirestoreCaseRepository.getSuspects(caseId)
FirebaseFirestore.instance
  .collection('cases')
  .doc(caseId)
  .collection('suspects')
  .get()
```

**Retorno:** `Future<List<Suspect>>`

---

### Hash da solução

```dart
// AccusationService.validate()
FirebaseFirestore.instance
  .collection('solutions')
  .doc(caseId)
  .get()
// → doc.data()['answerHash'] as String
```

**Retorno:** `Future<DocumentSnapshot>` — campo `answerHash` (SHA-256)

---

## Escrita de Dados (Firestore)

### Progresso do jogador

```dart
// AccusationService.validate()
FirebaseFirestore.instance
  .collection('players')
  .doc(playerId)
  .collection('progress')
  .doc(caseId)
  .set({
    'accusationAttempts': attemptsUsed,
    'progress': 'solved' | 'failed' | 'inProgress',
    'completedAt': FieldValue.serverTimestamp(),  // se encerrado
  }, SetOptions(merge: true))
```

---

### Eventos de jogo (log)

```dart
// AccusationService.validate()
FirebaseFirestore.instance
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
  })
```

---

## Autenticação (Firebase Auth)

### Login anônimo (boot do app)

```dart
// auth_providers.dart
FirebaseAuth.instance.signInAnonymously()
// → UserCredential com uid persistente
```

O `uid` é usado como chave em `players/{uid}/...`. Sem criação de conta pelo usuário.

### Verificar usuário atual

```dart
FirebaseAuth.instance.currentUser   // User? — null se não autenticado
FirebaseAuth.instance.authStateChanges()  // Stream<User?>
```

---

## Validação de Acusação

Não há endpoint de validação. A lógica está em `AccusationService`:

```
1. Lê solutions/{caseId}.answerHash
2. Computa SHA-256("culpritId:motive:method:mystery_game_v1")
3. Compara localmente
4. Persiste resultado no Firestore
```

Código: `lib/features/game/accusation_service.dart`

---

## Regras de Acesso (Firestore Security Rules)

As regras definem quem pode ler/escrever cada coleção:

```js
// cases/**, solutions/**, leaderboards/**
allow read: if true;    // público
allow write: if false;  // apenas seed admin

// players/{userId}/**
allow read, write: if request.auth != null
                   && request.auth.uid == userId;
```

Arquivo: `firestore.rules`

---

## Cloud Functions (não deployadas — requer plano Blaze)

O arquivo `functions/src/index.ts` define a função `validateAccusation` como alternativa server-side à validação por hash. **Não está ativa.** Quando o plano Blaze for ativado:

```
POST (callable function): validateAccusation
  Input:  { caseId, culpritSuspectId, motive, method }
  Output: { isCorrect, attemptsUsed, attemptsLeft, score? }
```

Vantagem sobre o hash: o server nunca expõe o hash ao client, tornando impossível a exploração offline.

---

## Futuro: Dicas via Claude API

Quando Cloud Functions estiverem disponíveis, uma função `requestHint` chamará a API do Claude com o estado atual da partida (pistas desbloqueadas, suspeitos interrogados) para gerar dicas contextualizadas:

```
POST (callable function): requestHint
  Input:  { caseId, unlockedClueIds, interrogatedSuspectIds }
  Output: { hint: string }   ← gerado pela Claude API
```

Máximo 3 dicas por caso. Implementação na Fase 3 do roadmap.
