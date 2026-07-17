# Current State — Better Beta Program

Fotografia do estado operacional atualizado em cada checkpoint do programa.

- **Última Atualização**: 2026-07-17
- **Status de Qualificação**: **Build foundation qualified. Runtime de cliente
  MultiMC PROVEN nas três instâncias (`Babric Clean`, `StationAPI Baseline`,
  `Harvester Dev Test`) — a evidência de `Harvester Dev Test` inclui log de
  cliente real, hasheado e não versionado. Servidor dedicado de
  desenvolvimento via Gradle/Loom `runServer` PROVEN. Servidor dedicado em
  instalação limpa fora do Loom permanece PENDENTE (não bloqueador). Gameplay
  não iniciado; ADR 0002 (dois adaptadores de Mixin) revisada
  source-grounded contra o corpus técnico corretamente pinado (Revisão 3),
  readiness `READY_FOR_APPROVAL` para a arquitetura, `PROVISIONAL UNTIL
  EXPERIMENT` para detalhes de injeção — aguardando aprovação humana
  explícita antes de qualquer implementação.**

---

## 1. Repositório `minecraft-b1.7.3-harvester`

- **Branch Ativa**: `port/stationapi-v2`
- **HEAD Commit**: `ee127c06c4377114dad54fcb9431a80fb6bf04a1` (`docs: correct
  HOOKS.md to reflect two-adapter hook architecture`)
- **Working Tree**: Limpa (tudo commitado).
- **Gradle Build**: **Qualificado**. Última revalidação (`f8190a8`):
  `./gradlew.bat clean check build` com Temurin 17.0.19 passou em 13s. Nenhuma
  mudança de código desde então (os commits seguintes são apenas
  documentação — status do `docs/HOOKS.md`, reconciliação do
  `docs/PARITY_SPEC.md`, e correção da premissa arquitetural do hook).
- **Tamanho do JAR**: 4.793 bytes.
- **SHA-256 do JAR**: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  (reprodutibilidade confirmada em múltiplos HEADs).
- **Bundle do Histórico Moderno**: `harvester-full.bundle` (SHA-256:
  `36B7A8C64174205536CEA653184990B6DF0610B063B4E76C986182D7C86F5FC5`; recriado
  neste checkpoint para incluir o commit de correção do `docs/HOOKS.md`;
  `git bundle verify` confirmou histórico completo, 5 refs. Hash anterior
  `651C4589DC1E40B8B4C5FF4548528EFC6933D7D6569B4D613C73238707E6FD8B` fica
  `SUPERSEDED`).
- **Correção arquitetural crítica do hook de quebra de bloco**: identificada
  premissa incorreta na pesquisa original — Beta 1.7.3 **não possui servidor
  integrado** em singleplayer (introduzido apenas na Java Edition 1.3.1), logo
  `ServerPlayerInteractionManager.tryBreakBlock` **não cobre singleplayer**.
  Pesquisa revisada confirma, por leitura direta de código-fonte, dois fluxos
  estruturalmente distintos: singleplayer resolvido inteiramente client-side
  em `SingleplayerInteractionManager.breakBlock`, e multiplayer/servidor
  dedicado resolvido server-side em `ServerPlayerInteractionManager.tryBreakBlock`
  (via pacote de rede). ADR 0002 revisada para dois adaptadores de Mixin
  (client-only e server-only) chamando um serviço de domínio comum, com canal
  de rede (`PacketHelper.send`) proposto para o estado da tecla de ativação
  chegar ao servidor. Ver
  `docs/worklog/2026-07-16-block-break-hook-research-revision.md`.
- **Revisão source-grounded da ADR 0002 (Revisão 3, 2026-07-17)**: as 5
  afirmações que dependiam de checkouts errados (`develop`, `dev/1.11`)
  foram revalidadas contra os checkouts corretamente pinados por três
  agentes de pesquisa somente-leitura — nenhuma contradição encontrada.
  Correções pontuais: `finishMining` não é um alvo de Mixin independente
  (é chamado de dentro de `tryBreakBlock`); mecanismo exato de ordenação de
  Mixin citado com precisão (prioridade + ordem de registro do config, sem
  risco de corretude pelo desenho já adotado); `harvester.mixins.json` já
  tem `defaultRequire: 1` e os arrays `client`/`server` separados — nenhuma
  mudança de configuração necessária; MixinExtras `@Local` confirmado
  `PROVEN` inicializando automaticamente em cliente e servidor por
  evidência de log real (não apenas leitura de código), sem necessidade de
  bootstrap manual. Readiness da ADR: `READY_FOR_APPROVAL` para a
  arquitetura de dois adaptadores, `PROVISIONAL UNTIL EXPERIMENT` para
  detalhes de injeção dependentes de bytecode/runtime. Ver
  `docs/worklog/2026-07-17-adr-0002-source-grounded-review.md`.
- **Auditoria de paridade**: `docs/PARITY_SPEC.md` auditado contra 23
  requisitos funcionais explícitos extraídos da documentação e do
  código-fonte legado (usados como fonte de requisitos, nunca como
  prescrição arquitetural). 15 itens já cobertos, 5 parcialmente cobertos, 2
  ausentes, e 1 ambíguo (conflito direto entre o texto do spec e o
  comportamento legado comprovado) — todos reconciliados no spec nesta
  sessão. 8 decisões de design sem precedente legado registradas como `OPEN`
  (`Q0002`–`Q0009` em `OPEN_QUESTIONS.md`). Ver
  `docs/worklog/2026-07-16-parity-spec-gap-audit.md`.
- **Backups de patches**: Patches de working tree e status gerados em `_legacy\harvester-backups\`.
- **Evidência de runtime complementada**: uma busca somente-leitura na
  instância MultiMC local encontrou os logs de cliente reais do
  `Harvester Dev Test` (não localizados anteriormente). O relatório de
  evidência foi atualizado para distinguir fatos comprovados por linha de log
  (`PROVEN`) de fatos apenas visuais reportados pelo operador (`PROVEN —
  confirmação direta do operador`); dois dos quatro warnings originalmente
  reportados (JInput/Windows 11, tentativa legada de acesso a S3) não foram
  encontrados nos logs capturados e ficam `INCONCLUSIVE`.
- **Validação de Runtime**:
  - `b1.7.3 - Babric Clean` (MultiMC): **PROVEN** (confirmação direta do
    operador; sem log de cliente preservado).
  - `b1.7.3 - StationAPI Baseline` (MultiMC): **PROVEN** (confirmação direta do
    operador; sem log de cliente preservado).
  - `b1.7.3 - Harvester Dev Test` (client, MultiMC): **PROVEN**, agora com log
    de cliente real preservado e hasheado (não versionado); ver
    `docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`.
  - Servidor de desenvolvimento via Gradle/Loom `runServer`: **PROVEN** (ver
    `docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - Servidor dedicado em instalação limpa fora do Loom: **PENDENTE** (não
    bloqueador para a próxima etapa técnica).
- **Lógica de Gameplay**: Não iniciada. Pesquisa do hook de quebra de bloco
  (Stage 0) **concluída e corrigida** nesta sessão — ver
  `docs/worklog/2026-07-16-block-break-hook-research.md` (original),
  `docs/worklog/2026-07-16-block-break-hook-research-revision.md` (correção
  da premissa de servidor integrado), e
  `docs/decisions/0002-block-break-hook-selection.md` (Revisão 2, status:
  Proposed — dois adaptadores). Nenhuma implementação realizada;
  `harvester.mixins.json` permanece vazio.
- **Corpus técnico de referência estabelecido** (checkpoint separado, sem
  mudança de código do Harvester): código-fonte, wikis, e mappings fixados
  nas versões exatas do projeto (StationAPI, Fabric Loader oficial, Sponge
  Mixin, MixinExtras, extensão Loom da Babric, mappings Biny) agora
  disponíveis localmente em `_reference/` (fora de qualquer repositório
  Git). Duas correções de checkout encontradas: StationAPI estava em
  `develop` (não na tag pinada `2.0.0-alpha.6.2`); a extensão Loom da Babric
  estava no branch errado (`dev/1.11` em vez de `dev/1.10`, o correspondente
  à versão pinada `1.10.5`). Índice canônico:
  `docs/sources/TECHNICAL_REFERENCE_INDEX.md`. ADR 0002 revisada
  (Revisão 3, 2026-07-17) contra este corpus corretamente pinado — ver
  `docs/research/ADR_0002_SOURCE_READINESS.md` (readiness:
  `READY_FOR_APPROVAL` para a arquitetura, `PROVISIONAL UNTIL EXPERIMENT`
  para detalhes de injeção; permanece `Status: Proposed` até aprovação
  humana explícita).
- **Ledger de conhecimento estabelecido (2026-07-17)**: mecanismo
  permanente de conhecimento técnico validado por evidência em
  `docs/knowledge/` (claims/experiments/discrepancies, templates,
  auditor read-only `tools/audit-knowledge-ledger.ps1`). Nove claims
  iniciais registradas (`CLM-0001`–`CLM-0009`), um experimento
  (`EXP-0001`), duas discrepâncias (`DSC-0001`, `DSC-0002`) — todas
  sustentadas por evidência já coletada nesta sessão. Índice canônico:
  `docs/knowledge/CLAIM_INDEX.md`. O ledger é conhecimento derivado, nunca
  substitui a evidência primária que cita.
- **Saneamento final do corpus (2026-07-17)**: página da wiki do Mixin
  (`Flippin'-Mixins,-how-do-they-work?.md`, não representável em NTFS)
  recuperada via um mirror bare (`_reference/docs/mixin-wiki.mirror.git`,
  criado a partir do checkout local existente, sem nova aquisição de
  rede) — o mirror é agora a referência canônica de integridade; a
  exportação sanitizada da página e sua proveniência ficam fora de
  qualquer repositório Git. `MAPPING_GUIDE.md` corrigido (o commit pinado
  dos mappings Biny usa arquivos Enigma por classe, não um `b1.7.3.tiny`
  único). Duas entradas de manifesto ausentes fechadas
  (`babric/prism-instance` indexado; `researched-mods`, vazio, registrado
  como `RESERVED SCAFFOLDING`, não como fonte). Parecer sobre os seis modos
  de uso de `FabricMC/fabric-docs` registrado em
  `docs/research/FABRIC_DOCS_ACQUISITION_DECISION.md` — sem mudança de
  estado (continua pausado).

---

## 2. Repositório `better-beta-program`

- **Branch Ativa**: `main`
- Estado observado antes deste checkpoint: HEAD `7eb4757f723fe1f67e7b91c3100ac3b32f1e570b`.
  Para consultar o HEAD atual: `git rev-parse HEAD` (este documento é versionado
  no próprio repositório; não declarar aqui o HEAD definitivo do commit que o
  contém).
- **Working Tree**: Limpa antes deste checkpoint.
- **Status do Remoto**: Ahead of origin/main por 25 commits, antes deste checkpoint.

---

## 3. Bloqueios e Riscos Vigentes

- **Bloqueios**: Nenhum bloqueio de compilação, infraestrutura, ou de
  qualificação de runtime de cliente.
- **Riscos**:
  - Comportamento de servidor dedicado em instalação limpa fora do Loom ainda não
    testado (distinto do `runServer` de desenvolvimento, já qualificado). Não
    bloqueador para a pesquisa do hook, mas deve ser fechado antes de release.
  - Nenhum log de cliente MultiMC sanitizado foi preservado para `Babric
    Clean`/`StationAPI Baseline`; a ausência completa de warnings permanece
    `INCONCLUSIVE` para essas duas instâncias. Para `Harvester Dev Test`, o log
    real foi encontrado e dois dos quatro warnings originalmente reportados
    (JInput/Windows 11, tentativa de acesso a S3) não puderam ser confirmados
    nele — ficam `INCONCLUSIVE`, não refutados.
  - **Toda a análise de hook de quebra de bloco (Fase B) usa exclusivamente
    Mixins já presentes na StationAPI (`station-flattening-v0`,
    `station-items-v0`) como sinal de risco de conflito — não há Mixin do
    Harvester ainda; nenhuma implementação foi feita.**
  - O launcher local e configurações de Java exigem caminhos absolutos definidos manualmente pelo usuário no MultiMC.

---

## 4. Próximo Gate

- **Gate técnico atual**: Aprovação humana explícita da ADR 0002
  **Revisão 3** (`Status: Proposed` → `Accepted`). A revisão source-grounded
  contra o corpus técnico consolidado já foi executada
  (`docs/worklog/2026-07-17-adr-0002-source-grounded-review.md`,
  readiness `READY_FOR_APPROVAL` para a arquitetura de dois adaptadores,
  `PROVISIONAL UNTIL EXPERIMENT` para detalhes de injeção) — nenhuma
  revisão adicional é necessária antes da decisão do proprietário. Em
  paralelo, resolução ou aceitação consciente das 8 questões de paridade
  (`Q0002`–`Q0009`; `Q0002`/`Q0003` já `PROVEN` como fato legado, decisão de
  adoção do proprietário pendente; `Q0007` já resolvida quanto a Unbreaking
  como `NOT_APPLICABLE`). Após aprovação da ADR, o próximo passo são
  **dois** experimentos mínimos independentes (Experimento A: singleplayer;
  Experimento B: multiplayer) — ainda não executados nem autorizados.
- **Pendência não bloqueadora em paralelo**: qualificação do servidor dedicado
  em instalação limpa fora do Loom; decisão humana sobre adquirir
  `FabricMC/fabric-docs` (licença CC BY-NC-SA 4.0, pausado — ver
  `docs/research/FABRIC_DOCS_ACQUISITION_DECISION.md`).
