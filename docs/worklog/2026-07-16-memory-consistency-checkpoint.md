# 2026-07-16 — Checkpoint de consistência de memória e revalidação de runtime

## Objetivo

Auditar a memória persistente do programa contra o estado real dos dois
repositórios Git, corrigir as divergências encontradas, incorporar a confirmação
do operador sobre os testes de MultiMC (`Babric Clean`, `StationAPI Baseline`),
preservar evidência sanitizada de um teste de servidor dedicado de
desenvolvimento (`runServer`), e revalidar o build/bundle do Harvester no HEAD
resultante. Este worklog **não substitui**
`2026-07-16-foundation-qualification.md` — os valores históricos registrados lá
permanecem como estavam; este documento marca explicitamente o que ficou
`SUPERSEDED` e por quê.

---

## Estado inicial deste checkpoint

- `better-beta-program`: HEAD `48361f13ebca548c710750456c26ea4e7ba0c666`,
  working tree limpa, ahead of `origin/main` por 5 commits.
- `minecraft-b1.7.3-harvester`: HEAD `7889f61b3a83bfb19c2882f4a12b050f8ead4611`,
  working tree limpa.
- Raiz do workspace: confirmada como **não sendo um repositório Git**.

---

## Divergências encontradas entre memória e estado real

1. `HANDOFF_STATUS.md` (raiz e `docs/operations`) declarava HEAD do
   `better-beta-program` = `5a579e1...` ("será atualizado no commit final") e
   "ahead by 2 commits"; o HEAD real era `48361f1...`, ahead por 5 commits. O
   próprio commit `48361f1` nunca havia sido registrado no handoff.
2. `CURRENT_STATE.md` declarava HEAD do Harvester = `9fa3fd3d...` (real:
   `7889f61...`) e HEAD do `better-beta-program` = `46632f8...` (real:
   `48361f1...`).
3. O hash do `harvester-full.bundle` divergia entre documentos:
   - `HANDOFF_STATUS.md`: `9E32924F950371C4A96FE97DB8B0A1C6C8B42C6E437B30B47BA344927EE37787`
   - `CURRENT_STATE.md` e o worklog de fundação:
     `43E60382E3CAD369BDFB977ADF4BF57ED669246EB9AA04FA066EF7E0745394C5`
   - O hash real em disco (antes deste checkpoint) era
     `9e32924f950371c4a96fe97db8b0a1c6c8b42c6e437b30b47ba344927ee37787` — batia
     com `HANDOFF_STATUS.md`, não com `CURRENT_STATE.md`/worklog. O bundle havia
     sido recriado depois da escrita desses dois últimos, sem a auditoria de
     hashes obrigatória (`MEMORY_POLICY.md` seção 4).
4. `docs/test-evidence/2026-07-16-foundation.md` (Harvester) afirmava testes de
   MultiMC (`Babric Clean`, `StationAPI Baseline`) e de servidor dedicado
   bem-sucedidos, sem que `PLATFORM_QUALIFICATION.md`, `CURRENT_STATE.md`,
   `NEXT_ACTIONS.md`, `HANDOFF_STATUS.md` ou o `CLAUDE.md` raiz reconhecessem
   isso — todos tratavam o gate de runtime inteiro como pendente.

## Confirmação do operador (2026-07-16)

O operador confirmou diretamente que os testes de MultiMC client (`Babric
Clean`, `StationAPI Baseline`, ambos atingindo o menu) realmente ocorreram.
Classificação granular adotada (por afirmação, não um veredito único):

- **`PROVEN`** (confirmação direta do operador): `Babric Clean` chegou ao menu
  sem falha bloqueadora observada.
- **`PROVEN`** (confirmação direta do operador): `StationAPI Baseline` chegou ao
  menu sem falha bloqueadora observada.
- **`INCONCLUSIVE`**: ausência completa de warnings/erros não fatais nesses dois
  testes — nenhum log de cliente sanitizado foi preservado.
- **`PROVEN`**: servidor de desenvolvimento via Gradle/Loom `runServer` (ver
  evidência sanitizada abaixo).
- **`INCONCLUSIVE`**: servidor dedicado em instalação limpa fora do Loom.

## Evidência sanitizada preservada

`minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`,
commitado em `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75`. Contém: origem dos logs
brutos locais (`run/server.log`, `run/logs/latest.log`, `run/logs/debug.log`,
todos ignorados pelo Git), a tarefa executada (`runServer`), ambiente (Java,
loader, StationAPI), os três HEADs distintos envolvidos (execução do
`runServer`, commit do relatório, build de revalidação — sem confundi-los),
trechos mínimos decisivos, hashes SHA-256 dos logs brutos, redactions aplicadas,
e limitações explícitas. Os logs brutos completos **não foram versionados**.

### Atribuição de HEAD à execução do `runServer`

O HEAD exato durante a execução que gerou os logs (19:09–19:16 de 2026-07-16)
foi classificado como **`INCONCLUSIVE`**: o `git reflog` do Harvester mostra que
`HEAD` apontava para `c32bfd3` durante toda a janela (sem movimento de ref entre
18:31:59 e 19:51:14), mas isso não prova que o conteúdo da working tree àquele
momento era idêntico ao commit `c32bfd3` — mudanças não commitadas, depois
incorporadas aos commits `b4c9698`/`319c21c`/`465218d`, podem já estar
presentes. Nenhuma inferência baseada apenas em timestamp foi usada para fechar
essa lacuna.

## Build revalidado

- HEAD testado: `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75` (posterior ao commit
  de evidência acima).
- Comando: `./gradlew.bat clean check build`, `JAVA_HOME` apontando para
  Temurin 17.0.19.
- Resultado: `BUILD SUCCESSFUL` em 35s.
- SHA-256 do JAR: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  — **idêntico** ao hash já documentado, confirmando reprodutibilidade também
  neste HEAD.

## Bundle recriado

- `harvester-full.bundle` recriado (`git bundle create --all`) para incluir o
  commit de evidência, e verificado (`git bundle verify`): 5 refs, histórico
  completo.
- Hash anterior `43E60382E3CAD369BDFB977ADF4BF57ED669246EB9AA04FA066EF7E0745394C5`:
  **`SUPERSEDED`** — correspondia ao bundle no momento em que o worklog de
  fundação foi escrito; preservado aqui apenas como registro histórico.
- Hash intermediário `9E32924F950371C4A96FE97DB8B0A1C6C8B42C6E437B30B47BA344927EE37787`:
  **`SUPERSEDED`** — correspondia ao bundle já recriado uma vez antes deste
  checkpoint (registrado em `HANDOFF_STATUS.md`), mas desatualizado pela nova
  recriação abaixo.
- Hash final vigente:
  **`DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`**.

## Documentos corrigidos neste checkpoint

- `better-beta-program/docs/operations/NEXT_ACTIONS.md`
- `better-beta-program/docs/operations/HANDOFF_STATUS.md`
- `better-beta-program/docs/operations/CURRENT_STATE.md`
- `better-beta-program/docs/research/PLATFORM_QUALIFICATION.md`
- `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md` (novo)

## Regra anti-autorreferência aplicada

Nenhum documento versionado dentro de `better-beta-program` declara como
definitivo o próprio HEAD do `better-beta-program` ou a contagem de commits à
frente do remoto — esses valores são registrados como "estado observado antes
deste checkpoint", com instrução para consultar `git rev-parse HEAD`. O HEAD
final do Harvester (repositório externo) é registrado normalmente, pois não
sofre do mesmo problema.

## Conclusões

- **PROVEN**: o build do Harvester é reprodutível byte-a-byte no HEAD
  `36e4f51` (mesmo hash do JAR observado em HEADs anteriores).
- **PROVEN**: `Babric Clean` e `StationAPI Baseline` chegaram ao menu em
  MultiMC (confirmação direta do operador).
- **PROVEN**: o servidor de desenvolvimento via Gradle/Loom `runServer` carrega
  StationAPI e os entrypoints comum/servidor do Harvester, atinge `Done`,
  processa `stop`, salva e encerra limpo.
- **INCONCLUSIVE**: o HEAD/conteúdo exato da execução do `runServer` que gerou
  os logs preservados.
- **INCONCLUSIVE**: ausência de warnings/erros não fatais nos testes de
  MultiMC client, por falta de log sanitizado.
- **INCONCLUSIVE**: comportamento de servidor dedicado em instalação limpa fora
  do Loom; carregamento do Harvester client em MultiMC; criação de mundo com o
  artefato instalado.

## Próxima ação exata

Validação manual da instância `b1.7.3 - Harvester Dev Test`: copiar
`b1.7.3 - StationAPI Baseline`, adicionar `harvester-b1.7.3-2.0.0-alpha.1.jar`
em Loader mods, lançar, e inspecionar logs esperando common entrypoint e client
entrypoint (dedicated-server entrypoint não é esperado neste contexto).
