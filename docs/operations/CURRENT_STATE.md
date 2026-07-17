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
- **HEAD Commit**: `f901a746f4271bb91fb5d4ca48d36e7e9cb993f1` (`docs: record
  Harvester Dev Test MultiMC gate as closed`)
- **Working Tree**: Limpa (tudo commitado).
- **Gradle Build**: **Qualificado**. Última revalidação (`36e4f51`):
  `./gradlew.bat clean check build` com Temurin 17.0.19 passou em 35s. Nenhuma
  mudança de código desde então (o commit acima é apenas documentação).
- **Tamanho do JAR**: 4.793 bytes.
- **SHA-256 do JAR**: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  (reprodutibilidade confirmada em múltiplos HEADs).
- **Bundle do Histórico Moderno**: `harvester-full.bundle` (SHA-256:
  `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`; recriado no
  checkpoint anterior; **desatualizado** em relação ao HEAD atual `f901a74` —
  ainda não recriado para incluir o commit de evidência do Harvester Dev Test).
- **Backups de patches**: Patches de working tree e status gerados em `_legacy\harvester-backups\`.
- **Validação de Runtime**:
  - `b1.7.3 - Babric Clean` (MultiMC): **PROVEN** (confirmação direta do
    operador).
  - `b1.7.3 - StationAPI Baseline` (MultiMC): **PROVEN** (confirmação direta do
    operador).
  - `b1.7.3 - Harvester Dev Test` (client, MultiMC): **PROVEN** (confirmação
    direta do operador — common e client entrypoints, ciclo de vida completo do
    mundo, encerramento limpo; ver
    `docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`). Ausência
    completa de warnings: `INCONCLUSIVE` (warnings não bloqueadores foram
    observados).
  - Servidor de desenvolvimento via Gradle/Loom `runServer`: **PROVEN** (ver
    `docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - Servidor dedicado em instalação limpa fora do Loom: **PENDENTE** (não
    bloqueador para a próxima etapa técnica).
- **Lógica de Gameplay**: Não iniciada. Próxima etapa técnica: investigação e
  seleção do hook de quebra de bloco (Stage 0).

---

## 2. Repositório `better-beta-program`

- **Branch Ativa**: `main`
- Estado observado antes deste checkpoint: HEAD `80d1cf6b910d47b42080a9b26671aa503dfe3abb`.
  Para consultar o HEAD atual: `git rev-parse HEAD` (este documento é versionado
  no próprio repositório; não declarar aqui o HEAD definitivo do commit que o
  contém).
- **Working Tree**: Limpa antes deste checkpoint.
- **Status do Remoto**: Ahead of origin/main por 9 commits, antes deste checkpoint.

---

## 3. Bloqueios e Riscos Vigentes

- **Bloqueios**: Nenhum bloqueio de compilação, infraestrutura, ou de
  qualificação de runtime de cliente.
- **Riscos**:
  - Comportamento de servidor dedicado em instalação limpa fora do Loom ainda não
    testado (distinto do `runServer` de desenvolvimento, já qualificado). Não
    bloqueador para a pesquisa do hook, mas deve ser fechado antes de release.
  - Nenhum log de cliente MultiMC sanitizado foi preservado em nenhuma das três
    instâncias testadas; a ausência completa de warnings/erros não fatais
    permanece `INCONCLUSIVE` para `Babric Clean`/`StationAPI Baseline`, e é
    conhecida como parcial (warnings não bloqueadores observados) para
    `Harvester Dev Test`.
  - `harvester-full.bundle` desatualizado em relação ao HEAD atual do Harvester
    (falta o commit de evidência do Dev Test); recriar antes da próxima
    operação de risco no Git do Harvester.
  - O launcher local e configurações de Java exigem caminhos absolutos definidos manualmente pelo usuário no MultiMC.

---

## 4. Próximo Gate

- **Gate técnico atual**: Investigação e seleção do hook de quebra de bloco
  (Stage 0), seguindo a ordem obrigatória do `AGENTS.md`
  (API pública → evento → callback/extensão → access widener → Mixin mínimo).
  Nenhuma implementação de gameplay ainda.
- **Pendência não bloqueadora em paralelo**: qualificação do servidor dedicado
  em instalação limpa fora do Loom.
