# 2026-07-21 — Checkpoint: multiplayer opcional, tranche 2 (`harvester:active`, rate limit, lifecycle, observer)

Status: **auditoria, validação, e documentação de uma tranche já
implementada** (código escrito em sessão anterior, na árvore de trabalho
não commitada de `minecraft-b1.7.3-harvester`). Esta tarefa não escreveu
gameplay novo além de uma correção textual de um comentário Javadoc;
executou o checkpoint completo e auditável descrito no prompt do
proprietário: pré-voo, auditoria técnica integral do diff, validação
(build/testes/checks), commit da implementação, e este registro de
governança.

## Pré-voo

```text
minecraft-b1.7.3-harvester: branch port/stationapi-v2, HEAD (antes)
3e45ff3a6f2c7ffb0ec6601b27a014860020b063, working tree com alterações
não staged da tranche 2 (11 arquivos modificados, 19 novos).
better-beta-program: branch main, HEAD 658e8f9656e5cfdc0693a2283dc0b2fa90ba92d7,
working tree limpa, 43 commits locais à frente do remoto (conhecidos,
sem autorização de push).
```

JDK efetivo confirmado via `./gradlew.bat --version`: Launcher/Daemon JVM
`17.0.19 (Eclipse Adoptium 17.0.19+10)` — o JDK 17 pinado, apesar de
`JAVA_HOME` do shell por padrão apontar para um JDK 21 instalado
separadamente; `JAVA_HOME` foi exportado explicitamente para o JDK 17
pinado antes de qualquer comando Gradle. Gradle wrapper `8.12.1`.
Nenhum processo Java/Minecraft residual; portas `25565`–`25567` livres.
Defaults runtime confirmados por leitura de código:
`HarvesterConfig.DEFAULT_MULTIPLAYER_ALLOWED = false`,
`DEFAULT_DIAGNOSTIC_LOGGING = false`.

## Auditoria técnica

Todo o diff (11 arquivos modificados, 19 novos, `docs/ARCHITECTURE.md`
incluído) foi lido integralmente por esta agente, não apenas o relatório
da sessão anterior. Confirmado item a item contra o roteiro do
proprietário: protocolo (`harvester:active` estrito, um único booleano),
cliente (estados, borda de tecla, ausência de heartbeat), opt-in
(caminho, normalização, isolamento por endpoint, sem GUI/hot reload),
servidor (registro por identidade, `IdentityHashMap`, sem UUID/GC),
lifecycle (quatro hooks mais shutdown), rate limiter (janela deslizante
de 4/s, idempotência, força `active=false`), observador (puramente
observacional, log condicionado a `diagnosticLogging`), e side safety
(nenhum import cruzado client/server, pacote `multiplayer` puro sem
import de Minecraft/StationAPI/Fabric/Mixin).

**Um achado real**: o Javadoc de `ServerPlayerEntityDisconnectMixin`
(no diff, não em código pré-existente) afirmava que
`HarvesterMultiplayerServerRegistry` tinha "`WeakHashMap` backing"
cobrindo o caso de respawn via eviction de GC. Isso é incorreto em dois
pontos: a classe real (`HarvesterIdentityRegistry`) sempre foi um
`IdentityHashMap` puro, sem qualquer `WeakHashMap`; e o caso de respawn
já é coberto explicitamente por um hook dedicado
(`PlayerManagerLifecycleMixin#harvester$onRespawn`), não por eviction
implícita. `ARCHITECTURE.md` já descrevia `IdentityHashMap`
corretamente — apenas o comentário Java estava desatualizado de uma
iteração de design anterior descartada. Corrigido nesta tarefa, antes do
commit da implementação (ver diff do commit da implementação para o
texto exato).

## Validação

- `./gradlew.bat clean test classes --console=plain`, JDK 17 pinado:
  `BUILD SUCCESSFUL`; 194 testes, 0 falhas, 0 erros (agregado
  diretamente de `build/test-results/**/*.xml`, não apenas do resumo do
  console).
- `git diff --check` (arquivos modificados) e uma segunda passada com os
  19 arquivos novos marcados `intent-to-add` (`git add -N`) e revertidos
  em seguida: ambos limpos, sem erro de espaço em branco.
- `scripts/check-prohibited-files.ps1`: "Prohibited-content check passed
  for 127 candidate files."
- `build.gradle.kts`: sem diff. Nenhum artefato de runtime (`run/`,
  `build/`, logs, saves, crash reports, JARs, classes, arquivos de
  opt-in locais) presente no `git status`.

## Commit da implementação

Staging seletivo, arquivo por arquivo (sem `git add .`/`-A`) dos 30
arquivos da tranche 2 (11 modificados, 19 novos, incluindo
`docs/ARCHITECTURE.md`). `git diff --cached --check` limpo.

```text
commit fb26b2b28cf4c15336187f2e51f4aaaef468224b
feat: add multiplayer activation state
38 files changed, 2473 insertions(+), 53 deletions(-)
```

Working tree do Harvester confirmada limpa após o commit. Nenhum push.

## Governança

Criados nesta tarefa:

- ADR 0004 (`docs/decisions/0004-multiplayer-activation-protocol.md`,
  `Accepted`) — consolida o protocolo de ativação da tranche 2: opt-in
  local + permissão do servidor, servidor autoritativo, payload estrito
  de um booleano, rate limit fixo de 4/s, lifecycle determinístico sem
  GC, e validação do hook observador como um gate distinto e anterior a
  qualquer uso ativo (ADR 0002, que permanece `Proposed`).
- `EXP-0011` (`RETROSPECTIVE_EVIDENCE_REVIEW`) — revisão retrospectiva
  desta tarefa sobre T1–T6 e os 194 testes, já documentados por
  `ARCHITECTURE.md` pela sessão de implementação anterior; nenhum
  `runClient`/`runServer` foi lançado por esta tarefa.
- `CLM-0028` (`PROVEN_WITHIN_SCOPE`, lógica pura e cinco eventos de
  runtime) e `CLM-0029` (`STRONG_INFERENCE`, isolando a troca de
  dimensão especificamente — claim separada para manter um único status
  epistemológico por claim, evitando repetir o erro conhecido já
  presente em `CLM-0022`).
- `CLAIM_INDEX.md`, `CURRENT_STATE.md`, `NEXT_ACTIONS.md` atualizados —
  ver diff do commit de governança para o texto exato. Nenhuma claim
  antiga foi reescrita ou teve seu status alterado silenciosamente.

## Auditor de governança

`tools/audit-knowledge-ledger.ps1 -Detailed` executado antes de
qualquer edição desta tarefa: 6 erros pré-existentes, todos em
`EXP-0006.md`/`EXP-0007.md` (seção "Resultado esperado" ausente,
declaração de revisão retrospectiva ausente) e em `CLAIM_INDEX.md`
(status duplicado para `CLM-0022`) — nenhum relacionado a esta tarefa.
Reexecutado após as edições desta tarefa: os mesmos 6 erros, e nenhum
novo — `EXP-0011.md` e `CLM-0028.md` passam integralmente na estrutura
exigida.

## Commit da governança

Staging seletivo dos arquivos novos e modificados por esta tarefa
apenas (ADR 0004, `EXP-0011.md`, `CLM-0028.md`, `CLAIM_INDEX.md`,
`CURRENT_STATE.md`, `NEXT_ACTIONS.md`, este worklog). Ver hash no commit
correspondente.

## Próxima ação

Não iniciada nesta tarefa, por instrução explícita: execução
server-authoritative da cadeia de quebra multiplayer. Requer nova
aprovação de escopo e uma decisão separada sobre a ADR 0002 antes de
transformar o hook observacional em ativo.
