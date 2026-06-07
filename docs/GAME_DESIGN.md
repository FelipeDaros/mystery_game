# Game Design Document

## Conceito

Jogo de puzzle e exploração onde o jogador assume o papel de detetive. Cada caso apresenta uma cena do crime, suspeitos, pistas espalhadas pelo ambiente e um culpado determinístico a ser descoberto.

---

## Tipos de Mecânica

| Mecânica | Descrição |
|---|---|
| **Exploração de cena** | Vasculhar ambientes clicando em objetos interativos |
| **Dedução lógica** | Cruzar pistas para eliminar hipóteses no board de evidências |
| **Interrogatório** | Conversar com suspeitos para obter depoimentos e detectar contradições |
| **Reconstrução de timeline** | Montar a linha do tempo dos eventos do crime |
| **Acusação final** | Indicar culpado + motivo + método com base nas evidências coletadas |

---

## Core Loop

```
┌─────────────────────────────────────────────────────┐
│                                                     │
│  Explorar Cena → Desbloquear Pista → Atualizar      │
│  Evidence Board → Interrogar Suspeito → Deliberar   │
│  → Acusar → Veredicto                               │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### Detalhe de cada etapa

1. **Explorar cena:** jogador navega pelo ambiente (zoom/pan). Objetos interativos brilham sutilmente quando o cursor passa.
2. **Desbloquear pista:** ao tocar um objeto, uma animação revela a pista. Ela é adicionada ao Evidence Board.
3. **Interrogar suspeito:** jogador escolhe perguntas de um menu. Respostas revelam alibi, motivo ou contradições com outras pistas.
4. **Deliberar:** jogador pode organizar pistas no board, conectar evidências e criar hipóteses.
5. **Acusar:** jogador seleciona culpado + motivo + método. O sistema valida contra a solução no servidor.
6. **Veredicto:** pontuação calculada com base em pistas coletadas, tempo e acertos de interrogatório.

---

## Regras de Negócio

### Caso (MysteryCase)
- Tem exatamente **um culpado** determinístico (não muda entre partidas)
- Tem entre **8 e 20 pistas** distribuídas na cena
- Tem entre **3 e 6 suspeitos**, cada um com alibi e motivo
- A **solução nunca é enviada ao cliente** — validação ocorre no servidor
- Casos têm dificuldade: `easy | medium | hard`

### Pista (Clue)
- Pode ser: `physical` (objeto), `testimonial` (depoimento), `documentary` (documento)
- Tem um **peso de 1 a 3** que impacta a pontuação da acusação
- Algumas pistas são **falsas** (apontam para suspeito inocente) — aumentam dificuldade
- Uma pista pode depender de outra para ser desbloqueada (`prerequisiteClueId`)

### Suspeito (Suspect)
- Tem **motivo** (razão para cometer o crime) e **alibi** (razão para não ter cometido)
- Alibi pode ser **contraditado** por pistas físicas ou outros depoimentos
- Tem flag `hasOpportunity` — se falso, pode ser descartado sem interrogatório completo

### Acusação (Accusation)
- Requer: **culpado + motivo + método**
- Penalidade por acusação errada: **cooldown de 5 minutos** antes de tentar novamente
- Máximo de **3 tentativas** por caso
- Após 3 erros: caso encerrado com derrota, solução revelada

### Pontuação
```
score = (soma dos pesos das pistas coletadas)
      × (multiplicador de tempo)
      × (multiplicador de tentativas)
      - (penalidades por acusação errada × 50)

multiplicador de tempo:
  < 10min  → 1.5x
  10-30min → 1.0x
  > 30min  → 0.7x

multiplicador de tentativas:
  1ª tentativa → 1.0x
  2ª tentativa → 0.6x
  3ª tentativa → 0.3x
```

---

## Fases do Caso (State Machine)

```
IDLE → EXPLORING ⇄ INTERROGATING → DELIBERATING → ACCUSING → RESOLVED
```

| Fase | Descrição | Transições válidas |
|---|---|---|
| `idle` | Caso carregado, ainda não iniciado | → exploring |
| `exploring` | Jogador navega pela cena | → interrogating, → deliberating |
| `interrogating` | Diálogo com um suspeito ativo | → exploring |
| `deliberating` | Organizando evidências no board | → exploring, → accusing |
| `accusing` | Modal de acusação aberto | → resolved |
| `resolved` | Caso finalizado (vitória ou derrota) | — |

---

## Progressão e Conteúdo

### Dificuldade
| Nível | Suspeitos | Pistas | Pistas falsas | Interrogatórios necessários |
|---|---|---|---|---|
| Easy | 3 | 8 | 0 | 1 |
| Medium | 4 | 12 | 2 | 2 |
| Hard | 6 | 20 | 4 | 3+ |

### Desbloqueio de casos
- Casos são desbloqueados por progressão (completar o anterior) ou compra avulsa
- Primeiro caso sempre gratuito e disponível offline

### Offline
- Caso completo baixado antes de iniciar (assets + dados, sem solução)
- Progresso salvo localmente por evento
- Sincronizado com o servidor quando online

---

## Sistema de Dicas (Hint System)

- Jogador tem **3 dicas por caso**
- Dica sugere a próxima pista mais relevante ainda não coletada
- Dicas geradas dinamicamente via Claude API com base no estado atual do jogador
- Usar dica reduz pontuação máxima em 10%

---

## Personas de Jogador

| Persona | Comportamento | Prioridade de design |
|---|---|---|
| **Detetive metódico** | Coleta todas as pistas antes de acusar | Evidence board rico |
| **Jogador impulsivo** | Acusa cedo, aprende com os erros | Feedback claro de penalidade |
| **Explorador** | Foca nos ambientes e na narrativa | Cenas detalhadas, lore rico |
