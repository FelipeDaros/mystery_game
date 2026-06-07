# Geração Automática de Casos com IA

## Visão Geral

O sistema permite que a IA (Claude) gere casos de mistério completos de forma autônoma. O criador não precisa escrever narrativas, suspeitos ou pistas — apenas **revisa e aprova** o que foi gerado antes de publicar para os jogadores.

```
┌─────────────────────────────────────────────────────────────────┐
│                         PIPELINE                                │
│                                                                 │
│  [1] Trigger    →   [2] Geração IA   →   [3] Revisão humana    │
│  (via script)       (Claude API)         (painel admin)        │
│                           │                      │             │
│                     draft/caso-XX          Aprovar / Rejeitar  │
│                    (Firestore rascunho)           │             │
│                                           [4] Publicação       │
│                                           cases/caso-XX        │
│                                           (Firestore prod)     │
└─────────────────────────────────────────────────────────────────┘
```

---

## 1. Trigger — Iniciar uma Geração

Um script Node.js (`scripts/generate_case.mjs`) chama a Claude API com o prompt de geração.

Parâmetros configuráveis:

```bash
node scripts/generate_case.mjs \
  --difficulty easy \
  --setting "mansão vitoriana" \
  --theme "herança disputada" \
  --suspects 4 \
  --clues 8
```

Se nenhum parâmetro for passado, a IA decide tudo sozinha dentro das restrições do schema.

---

## 2. O que a IA Gera

A IA retorna um **JSON estruturado** com o caso completo. O prompt usa o schema como contrato:

```
Você é um roteirista de jogos de mistério interativos.
Gere um caso de investigação completo seguindo EXATAMENTE o schema JSON abaixo.
Regras narrativas:
- Exatamente 1 culpado entre os suspeitos
- Todos os outros suspeitos têm álibi verificável
- As pistas devem ser suficientes para resolver o caso sem adivinhação
- O motivo e o método devem estar cobertos por pelo menos 2 pistas cada
- A solução deve ser derivável das pistas — nunca arbitrária
- Diálogos em português brasileiro, tom sério e imersivo
- Nenhum suspeito é obviamente culpado — todos têm motivo plausível
```

### Schema JSON gerado pela IA

```json
{
  "case": {
    "title": "string",
    "synopsis": "string (2-3 frases)",
    "difficulty": "easy | medium | hard",
    "estimatedMinutes": "number (30-90)",
    "setting": "string (local da cena do crime)",
    "coverDescription": "string (descrição para geração de imagem)"
  },
  "suspects": [
    {
      "id": "suspeito-01",
      "name": "string",
      "role": "string (relação com a vítima)",
      "hasOpportunity": "boolean",
      "hasMotive": "boolean",
      "initialStatement": "string (depoimento inicial)",
      "dialogueKeys": ["string"],
      "dialogues": {
        "chave": "string (depoimento completo sobre o tema)"
      },
      "isCulprit": "boolean"
    }
  ],
  "clues": [
    {
      "id": "pista-01",
      "title": "string",
      "description": "string (o que a pista revela)",
      "type": "physical | testimonial | documentary",
      "weight": "1 | 2 | 3",
      "locationId": "string | null",
      "imageDescription": "string (descrição para geração de imagem)"
    }
  ],
  "solution": {
    "culpritSuspectId": "string",
    "motive": "string (slug: ex. herança, ciúme, vingança)",
    "method": "string (slug: ex. veneno, faca, queda)",
    "motiveLabel": "string (texto legível para o jogador)",
    "methodLabel": "string (texto legível para o jogador)",
    "explanation": "string (narrativa da solução — exibida após o caso ser resolvido)"
  },
  "metadata": {
    "generatedAt": "ISO timestamp",
    "model": "claude-opus-4-8",
    "promptVersion": "1.0"
  }
}
```

---

## 3. Armazenamento do Rascunho

O caso gerado é salvo em Firestore na coleção `drafts/`, separada de `cases/` (que é o que os jogadores veem):

```
drafts/{draftId}
  status:       "pending_review" | "approved" | "rejected"
  generatedAt:  Timestamp
  approvedAt:   Timestamp | null
  rejectedAt:   Timestamp | null
  rejectionNote: string | null
  model:        "claude-opus-4-8"
  promptVersion: "1.0"
  payload:      { ...todo o JSON gerado acima }
```

Regras Firestore para `drafts/`:
```
allow read, write: if request.auth.token.admin == true;
```
Somente o admin (você) pode ver e editar rascunhos.

---

## 4. Painel de Revisão (Admin)

Uma tela web simples (`admin/`) ou um script CLI permite revisar cada rascunho.

### Fluxo de revisão

```
Admin abre drafts/{draftId}
  ├── Lê narrativa, suspeitos, pistas
  ├── Simula o jogo mentalmente (ou usa modo "debug" no app)
  └── Decide:
       ├── ✅ Aprovar → publica em cases/
       ├── ✏️  Editar → modifica campos diretamente no Firestore antes de aprovar
       └── ❌ Rejeitar → adiciona nota de rejeição (a IA pode regenerar)
```

### Script de aprovação (MVP — via CLI)

```bash
node scripts/approve_case.mjs --draft-id caso-draft-abc123 --publish-as caso-02
```

O script:
1. Lê `drafts/{draftId}.payload`
2. Computa o hash SHA-256 da solução
3. Escreve em `cases/{caseId}` (suspeitos e pistas como subcoleções)
4. Escreve em `solutions/{caseId}` com `answerHash`
5. Atualiza `drafts/{draftId}.status = "approved"`

---

## 5. Geração de Assets (futuro)

Junto com o texto, o script pode chamar a API de geração de imagem (ex. Replicate/Flux) usando os campos `coverDescription` e `imageDescription` de cada pista para gerar os assets visuais do caso automaticamente.

```
scripts/generate_case.mjs
  └── chama Claude API → JSON do caso
        └── chama Flux API → imagens para cada clue + cover
              └── faz upload para Firebase Storage
                    └── salva URLs no rascunho
```

---

## 6. Controle de Qualidade Automático

Antes de salvar o rascunho, o script valida o JSON gerado:

| Validação | Regra |
|---|---|
| Exatamente 1 culpado | `suspects.filter(s => s.isCulprit).length === 1` |
| Culpado tem oportunidade | `culprit.hasOpportunity === true` |
| Pistas suficientes | `clues.filter(c => c.weight >= 2).length >= 3` |
| Solução referencia suspeito válido | `solution.culpritSuspectId` existe em `suspects` |
| Diálogos completos | Cada `dialogueKey` tem entrada em `dialogues` |

Se alguma validação falhar, o script descarta e tenta uma nova geração automaticamente (máx. 3 tentativas antes de alertar).

---

## 7. Implementação por Fases

### Fase 3 — MVP de geração (manual + IA)
- [ ] Script `generate_case.mjs` com chamada à Claude API
- [ ] Validação automática do JSON
- [ ] Salvamento em `drafts/` no Firestore
- [ ] Script `approve_case.mjs` para publicar via CLI

### Fase 4 — Painel admin web
- [ ] Tela web (Flutter Web ou Next.js simples) para revisar rascunhos
- [ ] Modo "preview" no app (carrega caso em draft sem publicar)
- [ ] Histórico de gerações com filtros por status

### Fase 5 — Pipeline totalmente autônomo
- [ ] Agendamento semanal (Cloud Scheduler → Cloud Function)
- [ ] Notificação push ou email para o admin quando um novo draft estiver pronto
- [ ] Regeneração automática em caso de rejeição com nota
- [ ] A/B testing de variações de casos antes de publicar

---

## 8. Exemplo de Prompt Completo

```
Você é um roteirista especializado em jogos de mistério interativos para mobile.

CONTEXTO DO JOGO:
- Jogadores recebem 3 tentativas para identificar o culpado
- Devem escolher: culpado, motivo e método
- Exploram uma cena em 2D, coletam pistas e interrogam suspeitos

PARÂMETROS DESTA GERAÇÃO:
- Dificuldade: medium
- Cenário: escritório corporativo moderno
- Tema livre

REGRAS OBRIGATÓRIAS:
1. Exatamente 4 suspeitos, 1 culpado
2. Entre 7 e 9 pistas (3+ com weight=3)
3. O culpado deve ter tanto motivo quanto oportunidade
4. Pelo menos 1 pista física, 1 testemunhal e 1 documental
5. Cada suspeito tem álibi parcial — ninguém é inocente óbvio
6. A solução deve ser logicamente derivável das pistas (sem sorte)
7. Responda APENAS com o JSON, sem texto antes ou depois

Gere o caso agora seguindo o schema fornecido.
```

---

## 9. Custos Estimados por Caso

| Item | Custo estimado |
|---|---|
| Geração do texto (Claude Opus) | ~$0.15–0.30 por caso |
| Geração de imagens (Flux, se ativado) | ~$0.50–1.00 por caso (8 pistas + cover) |
| **Total por caso** | **~$0.65–1.30** |

Com casos vendidos a R$9,90 (≈ $2), o custo de geração é inferior a 10% da receita por caso.
