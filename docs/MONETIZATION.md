# Monetização

## Modelo Adotado: IAP por Caso + Bundle + Assinatura Tardia

O modelo de cobrança é **híbrido e progressivo**: começa simples (IAP por caso), evolui para bundle de catálogo, e só introduz assinatura quando houver volume de conteúdo suficiente para justificá-la.

---

## Funil de Conversão

```
[Caso 1 — Gratuito]
        ↓  jogador resolve, gosta
[Caso 2 — IAP individual]
        ↓  jogador compra mais 1 ou 2
[Bundle "Arquivo"]
        ↓  catálogo acumulado ≥ 10 casos
[Assinatura — Fase 4+]
```

---

## Estrutura de Preços (referência inicial)

| Produto | Tipo | Preço (BRL) | Condição |
|---|---|---|---|
| Caso 1 | Gratuito | — | Sempre disponível |
| Caso individual (2–N) | IAP | R$ 2,99 | Compra única por caso |
| Bundle "Arquivo" | IAP | R$ 49,99 | Todos os casos lançados com desconto |
| Assinatura mensal | Subscription | R$ 22,90/mês | Lançar apenas na Fase 4, com ≥ 10 casos |

> Preços sujeitos a validação com usuários reais. Referenciar preços de apps similares na App Store BR / Google Play BR antes de publicar.

---

## IAP por Caso

### Regras
- Cada caso é uma compra única e permanente — o jogador paga uma vez e possui para sempre
- Caso 1 é sempre gratuito e serve como aquisição
- Novos casos são lançados individualmente e entram automaticamente no Bundle "Arquivo" com desconto proporcional

### Experiência de compra
- Tela de seleção de casos exibe casos bloqueados com preview (título, capa, dificuldade, tempo estimado)
- Tap no caso bloqueado abre sheet de compra com sinopse curta e botão de compra
- Após compra: caso desbloqueado imediatamente, sem reiniciar o app

---

## Bundle "Arquivo"

- Produto único que concede acesso a **todos os casos já lançados** (exceto futuros)
- Desconto em relação à compra individual de todos os casos
- Útil para jogadores que chegam tarde e encontram catálogo extenso
- Implementar a partir do **3º caso lançado**

---

## Sistema de Ranking

O ranking existe para criar **pressão de replay** e **engajamento social** — elementos que justificam o modelo de assinatura futuro.

### Métricas de pontuação por caso

| Critério | Pontos | Observação |
|---|---|---|
| Solução correta | 1.000 | Base |
| Tentativas de acusação | −200 por erro | Máximo 3 tentativas |
| Dicas usadas | −150 por dica | Máximo 3 dicas |
| Tempo de conclusão | Até +500 | Bônus decrescente por tempo |
| Desbloqueio de pistas | +50 por pista extra | Incentiva exploração completa |

**Pontuação máxima por caso:** ~2.000 pts (solução correta, sem dicas, sem erros, tempo rápido, 100% das pistas)

### Tipos de ranking

| Ranking | Escopo | Atualização |
|---|---|---|
| Global por caso | Todos os jogadores que compraram o caso | Tempo real |
| Semanal global | Soma de pontos da semana em todos os casos | Reset toda segunda-feira |
| Entre amigos | Lista de amigos com Game Center / Google Play Games | Tempo real |

### Regras do ranking
- Apenas a **melhor pontuação** de cada jogador por caso é contabilizada
- Ranking só é exibido após o jogador **concluir** o caso (não spoila resultado)
- Empate desempatado por tempo de conclusão

### UI do ranking
- Acessível pela tela de resultados pós-caso e pela tela de seleção de casos
- Exibe: posição do jogador, top 10 global, amigos próximos na lista
- Badge "Top 10%" e "Top 1%" para motivar replay

---

## Assinatura (Fase 4+)

### Pré-requisito para lançar
- Catálogo com **≥ 10 casos publicados**
- Pelo menos **2 novos casos por mês** de cadência garantida
- Dados de retenção e LTV dos IAPs validados

### O que a assinatura inclui
- Acesso a todos os casos presentes e futuros enquanto ativa
- Badge exclusivo de assinante no ranking
- Acesso antecipado a novos casos (48h antes do lançamento geral)
- Dicas extras (até 5 por caso, vs. 3 no modelo IAP)

### O que a assinatura NÃO inclui
- Casos já comprados individualmente não são afetados — o jogador mantém o acesso mesmo cancelando
- Não remove anúncios (não há anúncios no modelo atual)

### Conversão IAP → Assinatura
- Jogadores que já compraram casos individualmente recebem desconto proporcional no primeiro mês
- Bundle "Arquivo" e assinatura são mutuamente exclusivos: quem tem o bundle não precisa assinar para acessar o catálogo antigo

---

## Anúncios

**Não adotar anúncios intersticiais ou banners.** Prejudicam a imersão do gênero mistério.

Única exceção permitida: **rewarded ad opcional** para ganhar 1 dica extra (além das 3 pagas/inclusas), disponível 1x por caso para usuários do Caso 1 gratuito.

---

## Roadmap de Monetização

```
Fase 2 — Core do Jogo
  └── Infraestrutura de IAP (RevenueCat)
  └── Caso 1 gratuito liberado

Fase 3 — Produto
  └── Caso 2 pago (IAP individual)
  └── Sistema de ranking (global por caso)
  └── Tela de resultados com pontuação

Fase 4 — Escala
  └── Bundle "Arquivo" (a partir do 3º caso)
  └── Ranking semanal + entre amigos
  └── Avaliação de assinatura (quando ≥ 10 casos)
  └── Rewarded ad para dica extra (Caso 1)
```
