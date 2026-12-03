# Graph Report - sabra-zman  (2026-12-03)

## Corpus Check
- 44 files · ~203,660 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 262 nodes · 559 edges · 20 communities (18 shown, 2 thin omitted)
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 24 edges (avg confidence: 0.54)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1a91ea39`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- [[_COMMUNITY_app.js|app.js]]
- [[_COMMUNITY_copy.js|copy.js]]
- [[_COMMUNITY_renderUpsell|renderUpsell]]
- [[_COMMUNITY_logic.js|logic.js]]
- [[_COMMUNITY_order-endpoint.js|order-endpoint.js]]
- [[_COMMUNITY_package.json|package.json]]
- [[_COMMUNITY_Intégration — Livrable 6|Intégration — Livrable 6]]
- [[_COMMUNITY_events.js|events.js]]
- [[_COMMUNITY_1. Résumé de la recherche|1. Résumé de la recherche]]
- [[_COMMUNITY_Copie finale (FR) — Livrable 4|Copie finale (FR) — Livrable 4]]
- [[_COMMUNITY_06 · Capture des commandes (Google Sheets), suivi de confirmation, Meta Pixel  CAPI, WhatsApp|06 · Capture des commandes (Google Sheets), suivi de confirmation, Meta Pixel / CAPI, WhatsApp]]
- [[_COMMUNITY_index.ts|index.ts]]
- [[_COMMUNITY_index.ts|index.ts]]
- [[_COMMUNITY_QA  lancement (Livrable 7) et plan de tests CRO (Livrable 8)|QA / lancement (Livrable 7) et plan de tests CRO (Livrable 8)]]
- [[_COMMUNITY_supabase.js|supabase.js]]
- [[_COMMUNITY_tsconfig.json|tsconfig.json]]
- [[_COMMUNITY_AGENTS|AGENTS.md]]
- [[_COMMUNITY_Z'man · Maison Sabra — Landing page COD (Astro)|Z'man · Maison Sabra — Landing page COD (Astro)]]

## God Nodes (most connected - your core abstractions)
1. `money()` - 19 edges
2. `init()` - 15 edges
3. `waHref()` - 14 edges
4. `onSubmit()` - 13 edges
5. `route()` - 13 edges
6. `renderUpsell()` - 13 edges
7. `faqItems()` - 11 edges
8. `setModel()` - 11 edges
9. `curOffer()` - 11 edges
10. `initForm()` - 11 edges

## Surprising Connections (you probably didn't know these)
- `handleUpsell()` --calls--> `fail()`  [INFERRED]
  server/order-endpoint.js → src/scripts/app.js
- `ensurePromos()` --references--> `OFFERS`  [EXTRACTED]
  src/scripts/app.js → server/order-endpoint.js
- `loadPixel()` --indirect_call--> `t()`  [INFERRED]
  src/lib/events.js → tests/logic.test.js
- `computeOrder()` --indirect_call--> `p()`  [INFERRED]
  src/lib/logic.js → src/data/products.js
- `renderHero()` --calls--> `money()`  [EXTRACTED]
  src/scripts/app.js → src/lib/copy.js

## Import Cycles
- None detected.

## Communities (20 total, 2 thin omitted)

### Community 0 - "app.js"
Cohesion: 0.10
Nodes (56): OFFERS, esc(), analytics, alertBox(), applyStatic(), bagIds(), bagPrices(), capture() (+48 more)

### Community 1 - "copy.js"
Cohesion: 0.17
Nodes (33): ../../components/Closing.astro, ../../components/Colors.astro, ../../components/Details.astro, ../../components/Faq.astro, ../../components/Finish.astro, ../../components/Hero.astro, ../../components/Moments.astro, ../../components/OrderForm.astro (+25 more)

### Community 2 - "renderUpsell"
Cohesion: 0.14
Nodes (30): acceptUpsell(), clearTimers(), declineUpsell(), expireUpsell(), finalError(), finalize(), finalTotals(), go() (+22 more)

### Community 3 - "logic.js"
Cohesion: 0.17
Nodes (10): loadPixel(), clampQty(), computeTotal(), formatPhoneDisplay(), isValidMoroccanPhone(), MSG, normalizePhone(), toE164() (+2 more)

### Community 4 - "order-endpoint.js"
Cohesion: 0.15
Nodes (10): crypto, handleUpsell(), hits, http, orders, PRODUCTS, saveUpsell(), seen (+2 more)

### Community 5 - "package.json"
Cohesion: 0.15
Nodes (12): dependencies, astro, engines, node, name, scripts, astro, build (+4 more)

### Community 6 - "Intégration — Livrable 6"
Cohesion: 0.17
Nodes (11): 0. État actuel : DÉMONSTRATION, 1. Brancher les commandes, 2. Données produit, 3. Livraison — à trancher AVANT publication, 4. Confirmation de commande, 5. Analytics / Meta, 5. Upsell post-commande (2e sac −25 %, 5 minutes) et page de remerciement, 6. Images (+3 more)

### Community 7 - "events.js"
Cohesion: 0.35
Nodes (10): fbcValue(), hashUser(), log(), phoneDigits(), plain(), readCookie(), sendServer(), sha256() (+2 more)

### Community 8 - "1. Résumé de la recherche"
Cohesion: 0.20
Nodes (9): 1. Résumé de la recherche, 2. Stratégie de conversion, 3. Architecture de la page, Avis clients, Informations manquantes / à trancher, Photographies, Produits vérifiés (pages produit officielles maisonsabra.ma), Z'man · Maison Sabra — Recherche, stratégie, architecture (+1 more)

### Community 9 - "Copie finale (FR) — Livrable 4"
Cohesion: 0.20
Nodes (9): Accroches par coloris, Copie finale (FR) — Livrable 4, FAQ (réponses dans `js/app.js › renderFaq`), Formulaire, Hero, Offre exclusive (upsell) — affichée après validation du formulaire avec l'offre 1, Page de remerciement, Sections (+1 more)

### Community 10 - "06 · Capture des commandes (Google Sheets), suivi de confirmation, Meta Pixel / CAPI, WhatsApp"
Cohesion: 0.22
Nodes (8): 06 · Capture des commandes (Google Sheets), suivi de confirmation, Meta Pixel / CAPI, WhatsApp, [BLOQUÉ] — éléments à fournir par le propriétaire, Ce qui est livré (prêt, testé avec un faux Sheet), Décision : Google Sheets, pas de CRM sur mesure, E-mail admin à chaque nouvelle commande (Resend), Meta Conversions API (Supabase Edge Function), Meta Pixel `1996064601208190`, Mise en place (propriétaire)

### Community 11 - "index.ts"
Cohesion: 0.29
Nodes (6): cors(), CUSTOM_KEYS, EVENTS, json(), origins, USER_HASHED

### Community 12 - "index.ts"
Cohesion: 0.36
Nodes (5): button(), esc(), json(), loadItems(), productNames()

### Community 13 - "QA / lancement (Livrable 7) et plan de tests CRO (Livrable 8)"
Cohesion: 0.29
Nodes (6): A. Ce qui a été testé, Ajouts : upsell, remerciement, confiance (vérifiés par script Playwright à 390 px), B. Non testé / limites, C. Checklist avant d'accepter de vraies commandes, D. Plan d'expériences CRO, QA / lancement (Livrable 7) et plan de tests CRO (Livrable 8)

### Community 14 - "supabase.js"
Cohesion: 0.67
Nodes (5): checkPromo(), placeOrder(), rpc(), slugOf(), toItems()

### Community 15 - "tsconfig.json"
Cohesion: 0.50
Nodes (3): exclude, extends, include

## Knowledge Gaps
- **75 isolated node(s):** `name`, `type`, `version`, `node`, `dev` (+70 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `fail()` connect `app.js` to `copy.js`, `order-endpoint.js`?**
  _High betweenness centrality (0.044) - this node is a cross-community bridge._
- **Why does `handleUpsell()` connect `order-endpoint.js` to `app.js`?**
  _High betweenness centrality (0.040) - this node is a cross-community bridge._
- **Why does `ensurePromos()` connect `app.js` to `supabase.js`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **Are the 12 inferred relationships involving `init()` (e.g. with `applyStatic()` and `initColorCards()`) actually correct?**
  _`init()` has 12 INFERRED edges - model-reasoned connections that need verification._
- **Are the 2 inferred relationships involving `onSubmit()` (e.g. with `initForm()` and `fail()`) actually correct?**
  _`onSubmit()` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `name`, `type`, `version` to the rest of the system?**
  _75 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `app.js` be split into smaller, more focused modules?**
  _Cohesion score 0.09649122807017543 - nodes in this community are weakly interconnected._