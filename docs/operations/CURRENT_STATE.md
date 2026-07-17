# Current State — Better Beta Program

Fotografia do estado operacional atualizado em cada checkpoint do programa.

- **Última Atualização**: 2026-07-16
- **Status de Qualificação**: **Build foundation qualified. Runtime de cliente
  MultiMC PROVEN nas três instâncias (`Babric Clean`, `StationAPI Baseline`,
  `Harvester Dev Test`) por confirmação direta do operador. Servidor dedicado
  de desenvolvimento via Gradle/Loom `runServer` PROVEN. Servidor dedicado em
  instalação limpa fora do Loom permanece PENDENTE (não bloqueador). Gameplay
  não iniciado; próxima etapa técnica é a investigação do hook de quebra de
  bloco (Stage 0).**

---

## 1. Repositório `minecraft-b1.7.3-harvester`

- **Branch Ativa**: `port/stationapi-v2`
- **HEAD Commit**: `f8190a80fd438274023a842a294c3b5fb7963482` (`docs: complement
  Harvester Dev Test evidence with real client logs`)
- **Working Tree**: Limpa (tudo commitado).
- **Gradle Build**: **Qualificado e revalidado neste HEAD**. `./gradlew.bat
  clean check build` com Temurin 17.0.19 passou em 13s.
- **Tamanho do JAR**: 4.793 bytes.
- **SHA-256 do JAR**: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  (reprodutibilidade confirmada em múltiplos HEADs, incluindo este).
- **Bundle do Histórico Moderno**: `harvester-full.bundle` (SHA-256:
  `32C9F351196C8373452745CE084E26042B998F74597011196F4F0D66D68A94B9`; recriado
  neste checkpoint para incluir o commit de evidência com logs reais do
  Harvester Dev Test; `git bundle verify` confirmou histórico completo, 5
  refs. Hash anterior
  `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1` fica
  `SUPERSEDED` — ver worklog deste checkpoint).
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
  (Stage 0) em andamento nesta sessão — ver worklog e recomendação
  arquitetural correspondentes; nenhuma implementação realizada.

---

## 2. Repositório `better-beta-program`

- **Branch Ativa**: `main`
- Estado observado antes deste checkpoint: HEAD `1b27cea805f6718cecf1f1abf28782d33075ba06`.
  Para consultar o HEAD atual: `git rev-parse HEAD` (este documento é versionado
  no próprio repositório; não declarar aqui o HEAD definitivo do commit que o
  contém).
- **Working Tree**: Limpa antes deste checkpoint.
- **Status do Remoto**: Ahead of origin/main por 12 commits, antes deste checkpoint.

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

- **Gate técnico atual**: Investigação do hook de quebra de bloco (Stage 0)
  concluída nesta sessão — ver
  `better-beta-program/docs/worklog/2026-07-16-block-break-hook-research.md`
  e a recomendação arquitetural correspondente. Aguardando aprovação humana
  antes de qualquer implementação (Mixin ou não).
- **Pendência não bloqueadora em paralelo**: qualificação do servidor dedicado
  em instalação limpa fora do Loom.
