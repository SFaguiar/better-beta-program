# Next Actions — Better Beta Program

Fila operacional imediata para o próximo agente ou execução.

---

## Ações Concluídas (confirmação direta do operador — 2026-07-16)

- **`b1.7.3 - Babric Clean`**: **PROVEN**. O jogo inicializou e chegou à tela
  principal sem falha bloqueadora de loader observada. Nenhum log de cliente
  sanitizado foi preservado; a ausência completa de warnings permanece
  `INCONCLUSIVE`.
- **`b1.7.3 - StationAPI Baseline`**: **PROVEN**. A StationAPI inicializou e
  chegou à tela principal sem falha bloqueadora de Mixin/metadata observada.
  Mesma ressalva de log não preservado acima.
- **`b1.7.3 - Harvester Dev Test`**: **PROVEN**. Common entrypoint (`Harvester
  StationAPI foundation loaded; gameplay features are not enabled.`) e client
  entrypoint (`Harvester client entrypoint loaded.`) executados; dedicated-server
  entrypoint não apareceu no cliente, como esperado. Mundo descartável criado,
  salvo, reaberto na mesma sessão e reaberto após reinício completo do
  Minecraft — todos **PROVEN**. Encerramento limpo com exit code 0 — **PROVEN**.
  Warnings não bloqueadores foram observados (Mixin `Shift.BY`, metadata não
  SemVer de `unsafeevents`, JInput/Windows 11, tentativa legada de acesso a
  `s3.amazonaws.com/MinecraftResources/`) — a ausência completa de warnings
  permanece `INCONCLUSIVE`. Ver
  `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`.

Isso fecha a validação manual das três instâncias MultiMC definidas em
`MULTIMC_MANUAL_SETUP.md`, somada ao servidor de desenvolvimento via
Gradle/Loom `runServer` (já `PROVEN`). Gameplay do Harvester **não iniciado**.

- **Investigação e seleção do hook de quebra de bloco (Stage 0)**: **concluída
  e revisada**. Pesquisa original identificou (corretamente) que a
  StationAPI não expõe evento/API pública suficiente; uma premissa
  arquitetural incorreta (servidor integrado em singleplayer) foi
  identificada e corrigida — ver
  `docs/worklog/2026-07-16-block-break-hook-research-revision.md`. ADR 0002
  Revisão 2 propõe dois adaptadores de Mixin (singleplayer client-only,
  multiplayer/servidor dedicado server-only). Status: `Proposed`, nenhuma
  implementação realizada.
- **Auditoria de paridade do `PARITY_SPEC.md`**: **concluída**. 23 requisitos
  auditados, 7 gaps reconciliados, 8 questões de design registradas como
  `OPEN` (`Q0002`–`Q0009`). Ver `docs/worklog/2026-07-16-parity-spec-gap-audit.md`.
- **Corpus técnico de referência**: **estabelecido**. Ver
  `docs/sources/TECHNICAL_REFERENCE_INDEX.md`.

## Próxima Ação Exata

1. **Revisar a ADR 0002 usando o corpus técnico consolidado**:
   - **Pré-condição**: corpus técnico disponível (ver
     `docs/sources/TECHNICAL_REFERENCE_INDEX.md`) e relatório de readiness
     (`docs/research/ADR_0002_SOURCE_READINESS.md`, atualmente
     `PARTIALLY_READY`).
   - **Ação**: reler as afirmações da ADR 0002 contra as fontes agora
     corretamente pinadas (StationAPI na tag `2.0.0-alpha.6.2`, não em
     `develop`; extensão Loom da Babric em `dev/1.10`, não em `dev/1.11`),
     reconstruindo separadamente os fluxos singleplayer e multiplayer com
     citação direta ao código-fonte pinado antes de qualquer Mixin.
   - **Critério de Conclusão**: ADR 0002 revisada e aprovada por decisão
     humana explícita; questões `Q0002`–`Q0009` resolvidas ou
     conscientemente aceitas.
2. **Menores experimentos independentes** (somente após aprovação da ADR):
   Experimento A (singleplayer: observar e logar uma quebra local uma única
   vez) e Experimento B (multiplayer: observar e logar uma quebra processada
   pelo servidor uma única vez) — nenhum implementa cadeia, config,
   keybinding, ou altera drops/durabilidade.

---

## Pendências não bloqueadoras

- **Qualificação do Servidor Dedicado em Runtime (instalação limpa fora do
  Loom)**: ainda **PENDENTE**. Distinto do `runServer` de desenvolvimento
  (já `PROVEN`). Não bloqueia a revisão da ADR, mas deve ser fechada antes
  de qualquer release.
- **Decisão humana sobre `FabricMC/fabric-docs`**: aquisição pausada por
  licença CC BY-NC-SA 4.0 — ver
  `docs/worklog/2026-07-16-technical-reference-corpus.md`.

---

## Proibições para esta Etapa

- **NÃO** fazer pushes remotos para os repositórios do GitHub.
- **NÃO** criar ou publicar releases.
- **NÃO** implementar mecânicas de gameplay do Harvester (flood-fill, tree-felling, durability, tiers, etc.) — a etapa atual é apenas pesquisa e seleção do hook, não implementação.
- **NÃO** utilizar Prism Launcher.
- **NÃO** alterar as tags ou reescrever históricos Git.
