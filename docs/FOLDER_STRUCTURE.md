# Estrutura de Pastas

## Monorepo Raiz

```
mystery_game/                          ← raiz do monorepo (Melos)
├── melos.yaml                         ← configuração do monorepo
├── pubspec.yaml                       ← app Flutter principal (mystery_client)
├── firebase.json                      ← configuração do Firebase CLI
├── firestore.rules                    ← regras de segurança do Firestore
├── .firebaserc                        ← projeto Firebase ativo
│
├── lib/                               ← código Flutter do app
│   ├── main.dart
│   ├── core/
│   │   ├── theme/
│   │   │   └── app_theme.dart         ← AppColors, AppTextStyles, AppTheme
│   │   └── router/
│   │       └── app_router.dart        ← go_router (/, /cases, /game/:caseId)
│   └── features/
│       ├── auth/
│       │   ├── auth_gate.dart         ← AuthGate (login anônimo → app)
│       │   └── auth_providers.dart    ← authStateProvider, authInitProvider
│       ├── cases/
│       │   ├── case_repository.dart   ← FirestoreCaseRepository
│       │   ├── case_providers.dart    ← caseRepositoryProvider, casesProvider
│       │   └── cases_screen.dart      ← lista de casos disponíveis
│       └── game/
│           ├── game_state.dart        ← GameState (Freezed) + GamePhase enum
│           ├── game_notifier.dart     ← GameNotifier (StateNotifier)
│           ├── game_providers.dart    ← gameNotifierProvider + family providers
│           ├── game_screen.dart       ← GameScreen (Flame + overlays)
│           ├── accusation_service.dart ← validação por hash SHA-256
│           ├── flame/
│           │   ├── mystery_game.dart  ← FlameGame root (zoom, pan, câmera)
│           │   └── components/
│           │       ├── crime_scene.dart ← layout da cena do crime
│           │       └── clue_object.dart ← hotspot clicável de pista
│           └── widgets/
│               ├── game_hud.dart          ← HUD superior (título, botões)
│               ├── clue_detail_sheet.dart ← sheet de detalhes da pista
│               ├── evidence_board.dart    ← quadro de evidências
│               ├── suspects_sheet.dart    ← lista de suspeitos
│               ├── interrogation_sheet.dart ← diálogo de interrogatório
│               └── accusation_sheet.dart  ← formulário de acusação
│
├── packages/
│   └── mystery_shared/                ← package Dart puro (domínio)
│       ├── pubspec.yaml
│       └── lib/
│           ├── mystery_shared.dart    ← barrel file
│           └── src/
│               ├── entities/
│               │   ├── mystery_case.dart
│               │   ├── clue.dart
│               │   ├── suspect.dart
│               │   ├── accusation.dart
│               │   └── player_progress.dart
│               ├── repositories/
│               │   ├── case_repository.dart      ← interface abstrata
│               │   └── progress_repository.dart  ← interface abstrata
│               └── use_cases/
│                   ├── unlock_clue.dart
│                   └── submit_accusation.dart
│
├── functions/                         ← Cloud Functions (TypeScript, NÃO deployadas)
│   ├── package.json
│   ├── tsconfig.json
│   └── src/
│       └── index.ts                   ← validateAccusation (requer plano Blaze)
│
├── scripts/
│   ├── seed.mjs                       ← seed de dados no Firestore (Node.js)
│   └── package.json
│
└── docs/
    ├── ARCHITECTURE.md
    ├── API_DESIGN.md
    ├── DATA_MODEL.md
    ├── FOLDER_STRUCTURE.md
    ├── MONETIZATION.md
    ├── ROADMAP.md
    └── TECH_STACK.md
```

---

## Package `mystery_shared`

Package Dart puro (sem Flutter, sem Firebase). Contém apenas:

- **Entidades** — classes de domínio com Freezed (`MysteryCase`, `Clue`, `Suspect`, `Accusation`, `PlayerProgress`)
- **Interfaces de repositório** — contratos abstratos (`CaseRepository`, `ProgressRepository`)
- **Use cases** — lógica de negócio pura (`UnlockClueUseCase`, `SubmitAccusationUseCase`)

Não depende de Firebase, Flame, ou Flutter. Pode ser testado em Dart puro.

---

## App Flutter (`mystery_client`)

O app Flutter está na raiz do monorepo (não em `apps/`). Depende de:

- `mystery_shared` (via path)
- Firebase (Auth + Firestore)
- Flame (game engine)
- Riverpod (estado)
- go_router (navegação)

---

## Cloud Functions (`functions/`)

O código TypeScript está escrito mas **não deployado** — Cloud Functions requerem o plano Blaze (pago) do Firebase. A validação de acusação foi reimplementada no client via hash SHA-256.

Quando o plano Blaze for ativado, a função `validateAccusation` poderá ser deployada para validação server-side mais segura.

---

## Scripts

`scripts/seed.mjs` — popula o Firestore com o Caso 1 completo:
- 1 documento em `cases/caso-01`
- 4 suspeitos em `cases/caso-01/suspects/`
- 8 pistas em `cases/caso-01/clues/`
- 1 hash SHA-256 em `solutions/caso-01`

Executar com: `node scripts/seed.mjs` (requer `service-account.json` na raiz).
