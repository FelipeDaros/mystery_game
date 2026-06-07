# Painel de Administração

## Visão Geral

O painel de admin é uma seção protegida dentro do próprio app Flutter, visível apenas para usuários com papel `superuser`. Ele permite revisar casos gerados pela IA, aprovar ou rejeitar cada um, e publicar para os jogadores — sem precisar de ferramentas externas.

```
┌──────────────────────────────────────────────────────────────────┐
│                    FLUXO DO SUPER USER                           │
│                                                                  │
│  IA gera caso → salva em drafts/   →  notificação push          │
│                                           │                      │
│                                    App Admin (você)             │
│                                    /admin/drafts                 │
│                                           │                      │
│                              ┌────────────┼───────────┐         │
│                              ▼            ▼           ▼         │
│                           Preview      Editar      Rejeitar     │
│                              │                        │         │
│                           Aprovar                  (fim)        │
│                              │                                   │
│                         Firestore:                               │
│                         cases/ + solutions/                      │
└──────────────────────────────────────────────────────────────────┘
```

---

## 1. Controle de Acesso — Super User

### Como funciona

Usuários comuns usam Firebase Auth anônimo. O super user usa Google Sign-In com um `uid` específico que tem o Custom Claim `superuser: true` no Firebase Authentication.

O claim é definido uma única vez via Firebase Admin SDK (script CLI):

```bash
node scripts/set_superuser.mjs --uid <firebase-uid>
```

O app verifica o claim em tempo real via `IdTokenResult`:

```dart
// auth_providers.dart
final isSuperUserProvider = FutureProvider<bool>((ref) async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  final token = await user.getIdTokenResult(true); // força refresh
  return token.claims?['superuser'] == true;
});
```

### Regras Firestore para `drafts/`

```js
match /drafts/{draftId} {
  allow read, write: if request.auth.token.superuser == true;
}
```

---

## 2. Estrutura de Telas

```
/admin                    → AdminHomeScreen (lista de rascunhos)
/admin/draft/:draftId     → DraftReviewScreen (detalhes + ações)
/admin/draft/:draftId/edit → DraftEditScreen (edição de campos)
```

Rota protegida — `isSuperUserProvider` é verificado no guard do go_router:

```dart
GoRoute(
  path: '/admin',
  redirect: (context, state) async {
    final isSuperUser = await ref.read(isSuperUserProvider.future);
    return isSuperUser ? null : '/';
  },
  builder: (_, __) => const AdminHomeScreen(),
  routes: [
    GoRoute(
      path: 'draft/:draftId',
      builder: (_, state) => DraftReviewScreen(draftId: state.pathParameters['draftId']!),
    ),
  ],
),
```

---

## 3. Telas do Admin

### `AdminHomeScreen` — `/admin`

Lista de rascunhos agrupados por status, em tempo real via Firestore stream.

**Layout:**

```
┌─────────────────────────────────────────────┐
│  [←]  Painel de Admin          [⚙ config]  │
├─────────────────────────────────────────────┤
│  🟡 AGUARDANDO REVISÃO  (2)                 │
│  ┌─────────────────────────────────────┐    │
│  │ O Último Acorde          MEDIUM     │    │
│  │ Gerado há 2h · 4 suspeitos · 8 pistas│   │
│  │                          [Revisar →]│    │
│  └─────────────────────────────────────┘    │
│  ┌─────────────────────────────────────┐    │
│  │ O Segredo do Farol       HARD       │    │
│  │ Gerado há 5h · 4 suspeitos · 9 pistas│   │
│  │                          [Revisar →]│    │
│  └─────────────────────────────────────┘    │
│                                             │
│  ✅ APROVADOS  (1)                          │
│  ❌ REJEITADOS (3)                          │
│                                             │
│  [+ Gerar novo caso]                        │
└─────────────────────────────────────────────┘
```

**Botão "Gerar novo caso":** abre `GenerateCaseSheet` para configurar parâmetros (dificuldade, cenário, tema) e disparar geração via Cloud Function (Fase 4). Por ora, exibe instrução de como rodar o script CLI.

---

### `DraftReviewScreen` — `/admin/draft/:draftId`

Tela principal de revisão. Divide em abas para não sobrecarregar.

**Abas:**

| Aba | Conteúdo |
|---|---|
| **Resumo** | Título, sinopse, dificuldade, tempo estimado, sinopse |
| **Suspeitos** | Lista com tags (culpado, motivo, oportunidade), depoimento inicial, diálogos expansíveis |
| **Pistas** | Lista com tipo, peso (estrelas), descrição, localização |
| **Solução** | Culpado, motivo, método, explicação completa da narrativa |
| **JSON bruto** | Payload completo para inspeção técnica |

**Ações fixas no rodapé:**

```
┌──────────────────────────────────────────────────────┐
│  [✏ Editar]   [❌ Rejeitar]      [✅ Aprovar e pub.]  │
└──────────────────────────────────────────────────────┘
```

- **Editar** → abre `DraftEditScreen`
- **Rejeitar** → bottom sheet para escrever nota de rejeição
- **Aprovar e publicar** → dialog de confirmação com seleção do ID do caso (ex: `caso-02`), depois escreve em `cases/` e `solutions/`

---

### `DraftEditScreen` — `/admin/draft/:draftId/edit`

Editor de campos do rascunho para correções pontuais antes de publicar.

**Campos editáveis:**

- Título e sinopse do caso
- `initialStatement` de cada suspeito
- Descrição de cada pista
- `motiveLabel` e `methodLabel` da solução
- `explanation` da solução (narrativa de desfecho)

**Campos bloqueados para edição (mudam o hash):**

- `culpritSuspectId`, `motive`, `method` — exibidos como readonly com aviso: *"Alterar a solução invalida o hash. Gere um novo rascunho."*

Salva em `drafts/{draftId}.payload` via `update()` com merge.

---

## 4. Fluxo de Aprovação

```
DraftReviewScreen
  └── [Aprovar e publicar]
        └── ApproveDialog
              ├── Confirma ID do caso (ex: caso-02)
              ├── Confirma que os assets foram preparados
              └── [Confirmar]
                    ├── Escreve cases/caso-02 (+ subcoleções)
                    ├── Escreve solutions/caso-02 { answerHash }
                    ├── Atualiza drafts/{id} { status: "approved" }
                    └── Navega para AdminHomeScreen com toast "Publicado!"
```

**Toda a lógica de publicação fica em `AdminCasePublisher`** — uma classe de serviço que replica o que o script `approve_case.mjs` faz, mas dentro do app:

```dart
class AdminCasePublisher {
  Future<void> publish({
    required String draftId,
    required String caseId,
    required Map<String, dynamic> payload,
  }) async {
    // batch write: cases/{caseId}, suspects, clues, solutions/{caseId}
    // update: drafts/{draftId}.status = 'approved'
  }
}
```

---

## 5. Notificação de Novo Rascunho (Fase 4)

Quando a geração for automatizada (Cloud Scheduler), uma Cloud Function envia notificação push via Firebase Cloud Messaging para o dispositivo do super user:

```
"Novo caso pronto para revisão: O Segredo do Farol (HARD)"
  → toque abre /admin/draft/caso-draft-abc123
```

---

## 6. Implementação por Fases

### Fase 3 — MVP do admin (já possível)
- [ ] Custom Claim `superuser` via script CLI
- [ ] `isSuperUserProvider` no app
- [ ] Guard de rota no go_router
- [ ] `AdminHomeScreen` com stream de `drafts/`
- [ ] `DraftReviewScreen` (abas: resumo, suspeitos, pistas, solução)
- [ ] `ApproveDialog` + `AdminCasePublisher`
- [ ] Bottom sheet de rejeição com nota

### Fase 3 — edição
- [ ] `DraftEditScreen` com campos editáveis
- [ ] Readonly para campos que afetam o hash

### Fase 4 — geração in-app
- [ ] `GenerateCaseSheet` com parâmetros (chama Cloud Function)
- [ ] Notificação push ao super user quando draft fica pronto
- [ ] Toque na notificação abre direto a tela de revisão

---

## 7. Segurança

| Ameaça | Mitigação |
|---|---|
| Usuário comum acessar `/admin` | Guard no go_router verifica Custom Claim antes de renderizar |
| Usuário editar `drafts/` via SDK | Regra Firestore exige `token.superuser == true` |
| Super user publicar solução em texto plano | `AdminCasePublisher` nunca escreve o texto — apenas o `answerHash` |
| Alguém inspecionar `cases/` procurando a solução | `solutions/{caseId}` só contém hash — ilegível sem tentar todas combinações |

---

## 8. Referências

- Script de geração: `scripts/generate_case.mjs`
- Script de aprovação (CLI): `scripts/approve_case.mjs`
- Rascunhos de exemplo: `scripts/drafts/`
- Regras Firestore: `firestore.rules`
- Schema completo do rascunho: `docs/AI_CASE_GENERATION.md`
