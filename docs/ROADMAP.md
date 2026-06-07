# Roadmap de Desenvolvimento

## Fases

```
Fase 1 — Fundação        [MVP técnico]           ✅ Concluída
Fase 2 — Core do Jogo    [Caso jogável completo]  🔄 Em andamento
Fase 3 — Produto         [Pronto para usuários reais]
Fase 4 — Escala          [Conteúdo, monetização, IA]
```

---

## Fase 1 — Fundação ✅

**Objetivo:** monorepo funcionando, Firebase configurado, estrutura base do código.

### Tarefas

- [x] Configurar monorepo com Melos
- [x] Criar package `mystery_shared` com entidades base
- [x] Criar projeto Flutter (`mystery_client`) com Flame
- [x] Configurar Firebase (projeto, FlutterFire CLI, google-services.json)
- [x] Configurar Firebase Auth (login anônimo para MVP)
- [x] Configurar Cloud Firestore (coleções + regras de segurança base)
- [x] Configurar `shared_preferences` (preferências locais)
- [x] Configurar Riverpod + Freezed
- [x] Configurar tema Flutter (AppColors, AppTextStyles, AppTheme)
- [x] Configurar go_router com rotas base
- [ ] CI/CD básico (GitHub Actions — lint + testes)

**Entregável:** `flutter run` sobe o app com tela inicial. Firebase conectado. ✅

---

## Fase 2 — Core do Jogo 🔄

**Objetivo:** um caso completo e jogável do início ao fim.

### Tarefas

#### Validação e Backend
- [x] Seed de dados no Firestore: 1 caso completo (suspeitos, pistas, solução)
- [x] Regras de segurança Firestore completas
- [x] Validação de acusação por hash SHA-256 (sem Cloud Functions — custo zero)
- [x] Persistência de progresso e eventos no Firestore
- [ ] Cloud Function `requestHint` — chama Claude API (Fase 3, plano Blaze)
- [ ] Cálculo de pontuação e leaderboard

#### Client — Game (Flame)
- [x] `MysteryGame` — FlameGame root com câmera zoom/pan
- [x] `CrimeScene` — cena do escritório com hotspots posicionados
- [x] `ClueObject` — componente clicável, detecta tap, desbloqueia pista
- [x] `EvidenceBoardOverlay` — painel com pistas desbloqueadas
- [x] `DialogueOverlay` — interrogatório com depoimento do suspeito
- [x] `AccusationOverlay` — seleção de culpado + motivo + método

#### Client — Estado e Dados
- [x] `GameStateProvider` com state machine de fases
- [x] `CaseRepository` — lê casos, pistas e suspeitos do Firestore
- [x] `UnlockClue` use case
- [x] `SubmitAccusation` use case (validação por hash)
- [x] `AccusationService` — lê hash do Firestore, compara, salva progresso

#### Client — Presentation
- [x] Tela Home
- [x] Tela de seleção de casos (lê do Firestore)
- [x] `GameScreen` (GameWidget Flame + overlays Flutter em Stack)
- [ ] Tela de vitória e derrota (atualmente é dialog — promover para tela completa)

**Entregável:** é possível iniciar um caso, explorar a cena, coletar pistas, interrogar suspeitos e fazer uma acusação com resultado real. 🔄

---

## Fase 3 — Produto

**Objetivo:** experiência polida, pronta para os primeiros usuários reais.

### Tarefas

#### UX e Visual
- [ ] Assets reais de cena (ilustração do escritório)
- [ ] Assets de suspeitos (avatares)
- [ ] Animações de descoberta de pista (Flame effects)
- [ ] Transições de tela (Flutter animations)
- [ ] Highlight pulsante em objetos ainda não clicados
- [ ] Sons ambiente por cena
- [ ] Feedback visual de acusação correta/errada
- [ ] Loading states e error states em todas as telas

#### Sistema de Dicas (requer plano Blaze)
- [ ] Cloud Function `requestHint` — chama Claude API com estado da partida
- [ ] `HintProvider` no client — chama Cloud Function
- [ ] `HintOverlay` no client
- [ ] Cooldown visual de dicas usadas (máx 3 por caso)

#### Contas e Progresso
- [ ] Firebase Auth com Google Sign-In e Apple Sign-In
- [ ] Migração de progresso anônimo → conta criada
- [ ] Tela de vitória/derrota completa com pontuação
- [ ] Leaderboard por caso

#### Monetização (Fase 3 início)
- [ ] RevenueCat integrado (IAP por caso)
- [ ] Tela de compra de caso bloqueado
- [ ] Verificação de posse de caso via RevenueCat

#### Qualidade
- [ ] Testes unitários dos use cases em `mystery_shared`
- [ ] Testes de widget para overlays críticos
- [ ] Cobertura de testes > 70% em `mystery_shared`
- [ ] CI/CD (GitHub Actions — lint + testes)

**Entregável:** app publicável em TestFlight/Play Internal. 1 caso completo com experiência polida.

---

## Fase 4 — Escala

**Objetivo:** múltiplos casos, monetização completa, crescimento.

### Tarefas

#### Conteúdo
- [ ] CMS interno para criação de casos (Firestore + painel admin)
- [ ] 5+ casos com dificuldades variadas
- [ ] Sistema de geração de casos com IA (Claude)

#### Monetização
- [ ] Bundle "Arquivo" (IAP que libera todos os casos anteriores)
- [ ] Assinatura mensal (quando ≥ 10 casos publicados)
- [ ] Rewarded ad opcional para dica extra no Caso 1

#### Comunidade
- [ ] Ranking semanal global (Firestore aggregation)
- [ ] Ranking entre amigos (Game Center / Google Play Games)
- [ ] Compartilhamento de resultado (card animado)

#### Técnico
- [ ] Firebase App Check (proteção de endpoints)
- [ ] Firebase Crashlytics + Analytics
- [ ] Otimização de performance (lazy loading de assets de cena)
- [ ] Suporte a múltiplos idiomas (l10n)

---

## MVP Mínimo para Validação

Antes de investir nas fases 3 e 4, validar com usuários reais usando apenas:

- 1 caso jogável (sem polimento visual)
- Exploração de cena funcional ✅
- Acusação com veredicto real ✅
- Login anônimo (sem criação de conta) ✅

**Falta para atingir o MVP:** tela de vitória/derrota completa + assets visuais básicos.

Distribuição via TestFlight/APK direto ao final da **Fase 2**.
