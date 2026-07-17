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
- **Revisão source-grounded da ADR 0002 (Revisão 3)**: **concluída**
  (2026-07-17). As 5 afirmações pendentes de revalidação foram confirmadas
  contra os checkouts corretamente pinados, sem contradição — apenas
  refinamentos (relação `tryBreakBlock`/`finishMining`, mecanismo exato de
  ordenação de Mixin, `defaultRequire: 1` já configurado, MixinExtras
  `@Local` confirmado `PROVEN` por log real em cliente e servidor). Ver
  `docs/worklog/2026-07-17-adr-0002-source-grounded-review.md`. Readiness:
  `READY_FOR_APPROVAL` para a arquitetura, `PROVISIONAL UNTIL EXPERIMENT`
  para detalhes de injeção. Nenhum Mixin ou gameplay implementado.
- **Saneamento final do corpus**: **concluído** (2026-07-17) — página wiki
  do Mixin recuperada via mirror bare, `MAPPING_GUIDE.md` corrigido,
  divergências de manifesto fechadas, parecer sobre `fabric-docs`
  registrado. Ver
  `docs/worklog/2026-07-17-adr-0002-source-grounded-review.md`, seção
  "Fase A".

## Próxima Ação Exata

1. **Aprovação humana explícita da ADR 0002** (`Status: Proposed` →
   `Accepted`): a revisão técnica já foi feita — nenhuma pesquisa adicional
   é pré-condição. Questões de paridade `Q0002`–`Q0009` permanecem como
   estão (`Q0002`/`Q0003` já `PROVEN` como fato legado; `Q0007` já
   `NOT_APPLICABLE` quanto a Unbreaking) — resolvê-las ou aceitá-las
   conscientemente continua sendo decisão do proprietário, não pré-condição
   técnica para aprovar a arquitetura da ADR.
2. **Experimentos mínimos independentes** (somente após aprovação da ADR,
   ainda não autorizados): Experimento A (singleplayer: observar e logar
   uma quebra local uma única vez) e Experimento B (multiplayer: observar e
   logar uma quebra processada pelo servidor uma única vez) — nenhum
   implementa cadeia, config, keybinding, ou altera drops/durabilidade.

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
