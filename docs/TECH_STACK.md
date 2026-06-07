# Tech Stack

## Visão Geral

| Camada | Tecnologia | Versão |
|---|---|---|
| Client UI | Flutter | 3.x |
| Game Engine | Flame | 1.23+ |
| Estado | Riverpod | 2.x |
| Imutabilidade | Freezed | 2.x |
| Auth | Firebase Auth | 5.x |
| Banco remoto | Cloud Firestore | 5.x |
| Cache local | Firestore offline + shared_preferences | built-in / 2.x |
| Backend lógico | Cloud Functions (Node.js/TS) | 2.x |
| Monorepo | Melos | 7.x |
| IA (hints) | Claude API (Anthropic) | claude-sonnet-4-6 |

---

## Client — Flutter + Flame

### Flutter
Framework de UI cross-platform da Google. Compila para iOS, Android e Web a partir de um único codebase Dart.

**Por que Flutter e não React Native?**
- O jogo exige renderização customizada (cenas interativas, zoom/pan, objetos clicáveis) — Flutter usa seu próprio motor gráfico (Impeller/Skia), o que dá controle total sobre pixels
- React Native depende de componentes nativos — inadequado para UI de jogo
- Flame existe nativamente no ecossistema Flutter

### Flame
Engine de jogos 2D construída sobre Flutter. Oferece sistema de componentes, câmera, colisões, animações e ciclo de jogo.

**Usos no projeto:**
- Renderização das cenas do crime
- Componentes interativos (objetos clicáveis com `TapCallbacks`)
- Câmera com zoom e pan (`CameraComponent`)
- Efeitos visuais (highlight de pistas)

### Riverpod 2
Gerenciamento de estado reativo e injeção de dependência. Escolhido sobre Bloc/GetX pela composabilidade e suporte a async nativo.

### Freezed
Geração de código para classes imutáveis com `copyWith`, `==`, pattern matching. Usado em todas as entidades e estados do jogo.

---

## Backend — Firebase

### Por que Firebase e não Serverpod?

| Critério | Serverpod | Firebase |
|---|---|---|
| Custo infra | ~$20–50/mês (VPS obrigatório) | Grátis até escala (Spark plan) |
| Deploy | VPS + Docker + Postgres + Redis | Zero infra |
| Auth | Manual | Pronto (email, Google, Apple, anonymous) |
| Offline | Manual (Drift) | Firestore offline nativo |
| Realtime | WebSocket manual | Firestore listeners nativos |

### Firebase Auth
Autenticação completa com suporte a:
- Email/senha
- Login anônimo (para progresso sem conta)
- Google Sign-In e Apple Sign-In (Fase 3)

### Cloud Firestore
Banco NoSQL com sincronização em tempo real e **persistência offline nativa**.

O Firestore mantém uma cópia local dos documentos acessados — o jogador pode jogar offline e os eventos sincronizam quando a conexão volta. Isso elimina a necessidade de um banco local separado (Drift/SQLite).

**Coleções principais:**
```
cases/                  # casos (leitura pública)
  {caseId}/
    clues/              # pistas do caso
    suspects/           # suspeitos
solutions/              # solução — apenas regras de segurança bloqueiam leitura
players/
  {playerId}/
    progress/           # progresso por caso
    events/             # event sourcing
leaderboards/
  {caseId}/
    scores/             # pontuações por caso
```

**Regras de segurança:**
- `solutions/` — somente Cloud Function pode ler (nunca o client diretamente)
- `players/{playerId}/**` — leitura/escrita apenas pelo próprio jogador
- `cases/`, `clues/`, `suspects/` — leitura pública, escrita apenas por admin

### Cloud Functions (Node.js/TypeScript)
Lógica server-side que não pode ficar no client:

| Function | Trigger | Responsabilidade |
|---|---|---|
| `validateAccusation` | HTTPS callable | Compara acusação com `solutions/`, retorna veredicto, salva evento |
| `requestHint` | HTTPS callable | Chama Claude API com estado da partida, retorna dica, debita tentativa |
| `computeScore` | Firestore trigger | Calcula pontuação final ao completar caso, atualiza leaderboard |

**A chave da Claude API fica apenas nas Cloud Functions** — nunca exposta no client.

### shared_preferences
Cache leve de configurações locais e dados que não precisam de sincronização (ex: preferências de áudio, último caso aberto). Sem geração de código — simples e direto.

---

## Compartilhamento de Código — mystery_shared

Package Dart puro (sem Flutter, sem Firebase) que contém:
- Entidades do domínio (`MysteryCase`, `Clue`, `Suspect`, `Accusation`, `PlayerProgress`)
- Use cases (`UnlockClue`, `SubmitAccusation`)
- Interfaces de repositório
- Regras de validação e cálculo de pontuação

Importado por `mystery_client`. As regras de negócio ficam aqui, desacopladas da infraestrutura.

---

## Monorepo — Melos

Ferramenta de gerenciamento de monorepos Dart/Flutter.

```yaml
# melos run test — roda testes em todos os packages
# melos run build — roda build_runner em todos
# melos bootstrap — instala dependências de todos
```

---

## IA — Claude API (Hints)

Sistema de dicas adaptativas gerado via Claude. A IA recebe o estado atual da partida (pistas coletadas, suspeitos interrogados, fase atual) e sugere a próxima ação mais relevante.

**Modelo:** `claude-sonnet-4-6`
**Uso:** máximo 3 chamadas por caso (uma por dica)
**Chamada feita pela Cloud Function `requestHint`** — a chave da API nunca fica no client

```typescript
// Cloud Function — requestHint
const response = await anthropic.messages.create({
  model: 'claude-sonnet-4-6',
  max_tokens: 200,
  system: HINT_SYSTEM_PROMPT,
  messages: [{ role: 'user', content: buildHintPrompt(gameState) }],
});
```

---

## Dependências do pubspec por package

### mystery_shared
```yaml
dependencies:
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0
dev_dependencies:
  build_runner: ^2.4.15
  freezed: ^2.5.7
  json_serializable: ^6.9.2
```

### mystery_client
```yaml
dependencies:
  flutter:
    sdk: flutter
  mystery_shared:
    path: packages/mystery_shared
  flame: ^1.23.0
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0
  go_router: ^15.1.2
  firebase_core: ^3.13.0
  firebase_auth: ^5.5.2
  cloud_firestore: ^5.6.5
  cloud_functions: ^5.3.5
  hive_flutter: ^1.1.0
dev_dependencies:
  build_runner: ^2.4.15
  freezed: ^2.5.7
  riverpod_generator: ^2.6.1
  json_serializable: ^6.9.2
  hive_generator: ^2.0.1
```
