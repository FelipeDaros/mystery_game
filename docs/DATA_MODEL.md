# Modelo de Dados

O projeto usa **Cloud Firestore** (NoSQL) como banco de dados. Não há servidor próprio — toda a persistência é feita via Firebase SDK no client Flutter.

---

## Coleções do Firestore

### `cases/{caseId}`

Metadados públicos do caso.

```
cases/caso-01
  id:               "caso-01"
  title:            "A Morte do Colecionador"
  synopsis:         "..."
  difficulty:       "easy" | "medium" | "hard"
  estimatedMinutes: 45
  isFree:           true
  coverAsset:       "assets/cases/caso-01/cover.jpg"
  sceneAsset:       "assets/cases/caso-01/scene.jpg"
```

### `cases/{caseId}/clues/{clueId}`

Pistas do caso. Leitura pública. Escrita apenas via seed admin.

```
cases/caso-01/clues/pista-01
  id:          "pista-01"
  caseId:      "caso-01"
  title:       "Copo de vinho"
  description: "Sedimento no fundo do copo..."
  type:        "physical" | "testimonial" | "documentary"
  weight:      1 | 2 | 3
  imageAsset:  "assets/cases/caso-01/clues/copo.jpg" | null
  locationId:  "escritorio" | null
```

### `cases/{caseId}/suspects/{suspectId}`

Suspeitos do caso. Leitura pública.

```
cases/caso-01/suspects/suspeito-01
  id:               "suspeito-01"
  caseId:           "caso-01"
  name:             "Carla Valdez"
  role:             "Sobrinha e herdeira"
  avatarAsset:      "assets/cases/caso-01/suspects/carla.jpg"
  hasOpportunity:   true
  hasMotive:        true
  initialStatement: "Eu amava meu tio..."
  dialogueKeys:     ["heranca", "testamento", "noite_do_crime", "relacionamento"]
```

### `solutions/{caseId}`

Solução do caso como **hash SHA-256**. Leitura pública — o hash não é reversível, então o client pode ler sem revelar a resposta.

```
solutions/caso-01
  answerHash: "a3f8c2..." (SHA-256 de "culpritId:motive:method:mystery_game_v1")
```

**Formato do hash:**
```
SHA-256("suspeito-02:divida:veneno:mystery_game_v1")
```

O salt `mystery_game_v1` é hardcoded no client (`lib/features/game/accusation_service.dart`) e no script de seed (`scripts/seed.mjs`).

### `players/{userId}`

Dados do jogador. Leitura e escrita restritas ao próprio usuário autenticado.

### `players/{userId}/progress/{caseId}`

Progresso do jogador em cada caso.

```
players/{uid}/progress/caso-01
  accusationAttempts: 2
  progress:           "notStarted" | "inProgress" | "solved" | "failed"
  unlockedClueIds:    ["pista-01", "pista-03"]
  completedAt:        Timestamp | null
```

### `players/{userId}/events/{eventId}`

Log de eventos do jogador (auditoria e analytics).

```
players/{uid}/events/{auto-id}
  type:      "accusation_submitted" | "clue_unlocked"
  caseId:    "caso-01"
  payload:   { culpritSuspectId, motive, method, isCorrect }
  createdAt: Timestamp
```

### `leaderboards/{caseId}/scores/{scoreId}`

Pontuações por caso. Leitura pública. Escrita futuramente via Cloud Function.

```
leaderboards/caso-01/scores/{auto-id}
  playerId:     "{uid}"
  score:        1800
  completedAt:  Timestamp
  attemptCount: 1
```

---

## Entidades Dart (`mystery_shared`)

Modelos imutáveis com Freezed, compartilhados entre camadas.

### `MysteryCase`

```dart
enum CaseDifficulty { easy, medium, hard }
enum CaseStatus { available, locked, comingSoon }

class MysteryCase {
  final String id;
  final String title;
  final String synopsis;
  final CaseDifficulty difficulty;
  final int estimatedMinutes;
  final bool isFree;
  final String coverAsset;
  final String sceneAsset;
  final CaseStatus status;
}
```

### `Clue`

```dart
enum ClueType { physical, testimonial, documentary }

class Clue {
  final String id;
  final String caseId;
  final String title;
  final String description;
  final ClueType type;
  final int weight;           // 1–3
  final String? imageAsset;
  final String? locationId;
}
```

### `Suspect`

```dart
class Suspect {
  final String id;
  final String caseId;
  final String name;
  final String role;
  final String avatarAsset;
  final bool hasOpportunity;
  final bool hasMotive;
  final String initialStatement;
  final List<String> dialogueKeys;
}
```

### `Accusation`

```dart
class Accusation {
  final String culpritSuspectId;
  final String motive;
  final String method;
  final DateTime submittedAt;
}
```

### `PlayerProgress`

```dart
enum CaseProgress { notStarted, inProgress, solved, failed }

class PlayerProgress {
  final String playerId;
  final String caseId;
  final CaseProgress status;
  final List<String> unlockedClueIds;
  final int accusationAttempts;
  final DateTime? completedAt;
}
```

---

## Regras de Segurança (Firestore)

```
cases/**         → read: true,  write: false
solutions/**     → read: true,  write: false   ← hash SHA-256, não texto plano
leaderboards/**  → read: true,  write: false
players/{uid}/** → read/write: auth.uid == uid
```

---

## Validação de Acusação (hash-based, sem Cloud Functions)

Não há Cloud Functions (requer plano Blaze do Firebase). A validação é feita no client:

1. Client submete acusação: `culpritSuspectId`, `motive`, `method`
2. Client lê `solutions/{caseId}.answerHash` do Firestore
3. Client computa: `SHA-256("culpritId:motive:method:mystery_game_v1")`
4. Client compara os hashes → resultado imediato
5. Client persiste resultado em `players/{uid}/progress/{caseId}`

**Segurança:** o hash é one-way — o jogador pode lê-lo mas não consegue derivar a resposta correta sem tentar todas as combinações possíveis (culprit × motive × method).
