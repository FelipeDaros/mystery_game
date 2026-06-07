# Arquitetura do Sistema

## Visão Geral

Monorepo Dart com dois packages principais: domínio compartilhado (`mystery_shared`) e cliente Flutter/Flame (`mystery_client`). Não há servidor próprio — o backend é **Firebase** (Auth + Firestore).

```
┌─────────────────────────────────────────────────┐
│                mystery_client                   │
│  Flutter + Flame + Riverpod + go_router         │
│                                                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────────┐  │
│  │  Auth    │  │  Cases   │  │    Game      │  │
│  │  Gate    │  │  Screen  │  │    Screen    │  │
│  └──────────┘  └──────────┘  └──────────────┘  │
│        │             │              │           │
│        └─────────────┴──────────────┘           │
│                      │                          │
│              mystery_shared                     │
│        (entidades, use cases, interfaces)        │
└──────────────────────┬──────────────────────────┘
                       │ Firebase SDK
          ┌────────────┼────────────┐
          ▼            ▼            ▼
    Firebase Auth  Firestore   (futuro)
    (anônimo)    (dados + progresso)  Cloud Functions
```

---

## Decisão de Arquitetura: Firebase em vez de Serverpod

**Motivação:** custo operacional zero no plano Spark (gratuito).

| Critério           | Serverpod (anterior)               | Firebase (atual)              |
|--------------------|------------------------------------|-------------------------------|
| Infraestrutura     | VPS próprio (~R$40–100/mês)        | Gerenciado pela Google        |
| Custo no MVP       | R$40–100/mês desde o dia 1         | R$0 (plano Spark gratuito)    |
| Autenticação       | Implementação manual               | Firebase Auth (built-in)      |
| Banco de dados     | PostgreSQL + Drift (migrations)    | Firestore (schemaless, realtime) |
| Validação server   | Endpoint Dart seguro               | Hash SHA-256 no client (ver abaixo) |
| Escalabilidade     | Manual (VPS)                       | Automática (Google infra)     |

---

## Camadas da Aplicação

### 1. Domínio — `mystery_shared`

Package Dart puro, sem dependências de framework. Contém:

- **Entidades**: `MysteryCase`, `Clue`, `Suspect`, `Accusation`, `PlayerProgress` (Freezed)
- **Interfaces**: `CaseRepository`, `ProgressRepository` (contratos abstratos)
- **Use cases**: `UnlockClueUseCase`, `SubmitAccusationUseCase` (lógica pura, testável)

### 2. Infraestrutura — Firebase

Implementações concretas dos repositórios no app Flutter:

- `FirestoreCaseRepository` → lê `cases/`, `cases/{id}/clues/`, `cases/{id}/suspects/`
- `AccusationService` → lê `solutions/{id}`, compara hash, escreve `players/{uid}/progress/`

### 3. Estado — Riverpod

State management reativo:

```
authInitProvider (FutureProvider)
  └── autentica anonimamente no boot

casesProvider (StreamProvider)
  └── stream de casos do Firestore

gameNotifierProvider (StateNotifier<AsyncValue<GameState>>)
  ├── load() — carrega caso, pistas, suspeitos, progresso
  ├── unlockClue() — chama UnlockClueUseCase
  └── interrogateSuspect() — abre sheet de depoimento
```

### 4. Game Engine — Flame

`MysteryGame` (FlameGame) gerencia a cena 2D:

- `CameraComponent.withFixedResolution(1600, 900)` com zoom/pan
- `CrimeScene` — layout do escritório (placeholder)
- `ClueObject` (CircleComponent + TapCallbacks) — hotspot por pista

Comunicação Flame → Flutter via callbacks injetados no construtor:

```dart
MysteryGame(onClueTapped: (clueId) => gameNotifier.unlockClue(clueId))
```

### 5. Apresentação — Flutter

Stack de layers na `GameScreen`:

```
Stack
├── GameWidget (Flame — camada inferior)
└── GameHud (Flutter overlay — HUD, botões)
    ├── ClueDetailSheet (BottomSheet)
    ├── EvidenceBoardSheet (DraggableScrollableSheet)
    ├── SuspectsSheet
    ├── InterrogationSheet
    └── AccusationSheet → AccusationService
```

---

## Segurança: Validação por Hash SHA-256

Como Cloud Functions requerem plano Blaze (pago), a solução é armazenada como hash:

```
[Seed admin]
SHA-256("suspeito-02:divida:veneno:mystery_game_v1") → answerHash
answerHash salvo em solutions/caso-01 (Firestore)

[Client, em tempo de jogo]
1. Lê solutions/caso-01.answerHash
2. Computa SHA-256(culprit + ":" + motive + ":" + method + ":mystery_game_v1")
3. Compara os hashes
4. Persiste resultado em players/{uid}/progress/caso-01
```

**Segurança do modelo:** o jogador pode ler o hash mas não pode revertê-lo para descobrir a resposta. Para forçar a resposta correta precisaria tentar todas as combinações de culpado × motivo × método.

**Limitação:** um jogador técnico poderia tentar todas as combinações offline. Isso é aceitável para o MVP — no futuro, Cloud Functions adicionam validação server-side.

---

## Fluxo de Autenticação

```
App boot
  └── Firebase.initializeApp()
        └── AuthGate (ConsumerWidget)
              ├── authInitProvider (loading) → SplashScreen
              ├── authInitProvider (error) → "Sem conexão"
              └── authInitProvider (data: User) → MaterialApp.router
                    └── go_router → HomeScreen
```

Firebase Auth anônimo: o jogador recebe um `uid` persistente sem criar conta. Em versões futuras, o progresso anônimo pode ser migrado para uma conta Google/Apple.

---

## Navegação (go_router)

```
/          → HomeScreen
/cases     → CasesScreen (lista do Firestore)
/game/:id  → GameScreen (Flame + overlays)
```

---

## Cloud Functions (não deployadas)

O arquivo `functions/src/index.ts` contém a Cloud Function `validateAccusation`. Não está deployada porque requer o plano Blaze. Será útil quando:

1. O projeto crescer e o risco de exploração do hash aumentar
2. O leaderboard precisar de validação server-side de pontuação
3. O sistema de dicas via Claude API for implementado (`requestHint`)
