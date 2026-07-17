# Current State — Better Beta Program

Fotografia do estado operacional atualizado em cada checkpoint do programa.

- **Última Atualização**: 2026-07-16
- **Status de Qualificação**: **Build foundation qualified. `Babric Clean` e
  `StationAPI Baseline` PROVEN em MultiMC (confirmação direta do operador).
  Servidor dedicado de desenvolvimento via Gradle/Loom `runServer` PROVEN.
  `Harvester Dev Test` (client) e servidor dedicado em instalação limpa fora do
  Loom permanecem PENDENTES.**

---

## 1. Repositório `minecraft-b1.7.3-harvester`

- **Branch Ativa**: `port/stationapi-v2`
- **HEAD Commit**: `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75` (`docs: preserve
  sanitized runServer runtime evidence`)
- **Working Tree**: Limpa (tudo commitado).
- **Gradle Build**: **Qualificado e revalidado neste HEAD**. `./gradlew.bat clean
  check build` com Temurin 17.0.19 passou em 35s.
- **Tamanho do JAR**: 4.793 bytes.
- **SHA-256 do JAR**: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  (idêntico ao build anterior — reprodutibilidade confirmada neste HEAD).
- **Bundle do Histórico Moderno**: `harvester-full.bundle` (SHA-256:
  `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`; recriado
  neste checkpoint para incluir o commit de evidência acima; `git bundle verify`
  passou, 5 refs, histórico completo).
- **Backups de patches**: Patches de working tree e status gerados em `_legacy\harvester-backups\`.
- **Validação de Runtime**:
  - `b1.7.3 - Babric Clean` (MultiMC): **PROVEN** (confirmação direta do
    operador).
  - `b1.7.3 - StationAPI Baseline` (MultiMC): **PROVEN** (confirmação direta do
    operador).
  - Servidor de desenvolvimento via Gradle/Loom `runServer`: **PROVEN** (ver
    `docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - `b1.7.3 - Harvester Dev Test` (client, MultiMC): **PENDENTE**.
  - Servidor dedicado em instalação limpa fora do Loom: **PENDENTE**.
- **Lógica de Gameplay**: Não iniciada (esqueleto e entrypoints apenas).

---

## 2. Repositório `better-beta-program`

- **Branch Ativa**: `main`
- Estado observado antes deste checkpoint: HEAD `48361f13ebca548c710750456c26ea4e7ba0c666`.
  Para consultar o HEAD atual: `git rev-parse HEAD` (este documento é versionado
  no próprio repositório; não declarar aqui o HEAD definitivo do commit que o
  contém).
- **Working Tree**: Limpa antes deste checkpoint.
- **Status do Remoto**: Ahead of origin/main por 5 commits, antes deste checkpoint.

---

## 3. Bloqueios e Riscos Vigentes

- **Bloqueios**: Nenhum bloqueio de compilação ou infraestrutura.
- **Riscos**:
  - Comportamento de servidor dedicado em instalação limpa fora do Loom ainda não
    testado (distinto do `runServer` de desenvolvimento, já qualificado).
  - Carregamento do Harvester client em MultiMC ainda não testado.
  - Nenhum log de cliente MultiMC sanitizado foi preservado; a ausência completa
    de warnings/erros não fatais nos testes de `Babric Clean`/`StationAPI
    Baseline` permanece `INCONCLUSIVE`.
  - O launcher local e configurações de Java exigem caminhos absolutos definidos manualmente pelo usuário no MultiMC.

---

## 4. Próximo Gate

- **Gate de Runtime**: Validação manual da instância `b1.7.3 - Harvester Dev
  Test` (copiar `StationAPI Baseline`, instalar
  `harvester-b1.7.3-2.0.0-alpha.1.jar`, lançar, inspecionar logs), seguida de
  criação de mundo descartável e qualificação do servidor dedicado em instalação
  limpa fora do Loom.
