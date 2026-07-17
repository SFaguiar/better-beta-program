# Current State — Better Beta Program

Fotografia do estado operacional atualizado em cada checkpoint do programa.

- **Última Atualização**: 2026-07-16
- **Status de Qualificação**: **Build foundation qualified. Runtime de cliente
  MultiMC PROVEN nas três instâncias (`Babric Clean`, `StationAPI Baseline`,
  `Harvester Dev Test`) — a evidência de `Harvester Dev Test` inclui log de
  cliente real, hasheado e não versionado. Servidor dedicado de
  desenvolvimento via Gradle/Loom `runServer` PROVEN. Servidor dedicado em
  instalação limpa fora do Loom permanece PENDENTE (não bloqueador). Gameplay
  não iniciado; pesquisa do hook de quebra de bloco (Stage 0) concluída, ADR
  proposta aguardando aprovação humana antes de qualquer implementação.**

---

## 1. Repositório `minecraft-b1.7.3-harvester`

- **Branch Ativa**: `port/stationapi-v2`
- **HEAD Commit**: `1ece390611f85ab6f312313875b86ee4e02a7ed6` (`docs: reconcile
  PARITY_SPEC.md against 23 explicit functional requirements`)
- **Working Tree**: Limpa (tudo commitado).
- **Gradle Build**: **Qualificado**. Última revalidação (`f8190a8`):
  `./gradlew.bat clean check build` com Temurin 17.0.19 passou em 13s. Nenhuma
  mudança de código desde então (os dois commits acima são apenas
  documentação — status do `docs/HOOKS.md` e reconciliação do
  `docs/PARITY_SPEC.md`).
- **Tamanho do JAR**: 4.793 bytes.
- **SHA-256 do JAR**: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  (reprodutibilidade confirmada em múltiplos HEADs).
- **Bundle do Histórico Moderno**: `harvester-full.bundle` (SHA-256:
  `651C4589DC1E40B8B4C5FF4548528EFC6933D7D6569B4D613C73238707E6FD8B`; recriado
  neste checkpoint para incluir o commit de reconciliação do `PARITY_SPEC.md`;
  `git bundle verify` confirmou histórico completo, 5 refs. Hash anterior
  `73FE2AF40A0BC6515912A38C99ECEE95FD23FCF6A1E3A3D75DE3C26109D043F4` fica
  `SUPERSEDED`).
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
  (Stage 0) **concluída** nesta sessão — ver
  `docs/worklog/2026-07-16-block-break-hook-research.md` e
  `docs/decisions/0002-block-break-hook-selection.md` (status: Proposed).
  Nenhuma implementação realizada; `harvester.mixins.json` permanece vazio.

---

## 2. Repositório `better-beta-program`

- **Branch Ativa**: `main`
- Estado observado antes deste checkpoint: HEAD `47d3f02d4da10336bbcd422a730993f432efd97f`.
  Para consultar o HEAD atual: `git rev-parse HEAD` (este documento é versionado
  no próprio repositório; não declarar aqui o HEAD definitivo do commit que o
  contém).
- **Working Tree**: Limpa antes deste checkpoint.
- **Status do Remoto**: Ahead of origin/main por 17 commits, antes deste checkpoint.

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

- **Gate técnico atual**: Aprovação humana da ADR 0002 (hook de quebra de
  bloco) — `better-beta-program/docs/decisions/0002-block-break-hook-selection.md`
  (status: Proposed) — e, em paralelo, resolução ou aceitação consciente das
  8 questões `OPEN` (`Q0002`–`Q0009`) registradas na auditoria de paridade,
  antes ou durante a implementação (não depois). Após isso, o próximo passo
  é o menor experimento possível descrito no worklog de pesquisa do hook
  (observar e logar uma quebra, sem cadeia, config, ou keybinding) — ainda
  não executado.
- **Pendência não bloqueadora em paralelo**: qualificação do servidor dedicado
  em instalação limpa fora do Loom.
