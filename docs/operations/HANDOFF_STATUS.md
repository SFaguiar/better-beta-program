# Handoff Status

## Metadata
- Data: 2026-07-16
- Agente: Antigravity
- Workspace: %USERPROFILE%\Software\minecraft_modding
- Objetivo: Criar uma memória operacional persistente, concisa e versionável, resistente a compactações e trocas de agente, sem armazenar chain of thought ou material sensível.

## Estado inicial deste checkpoint
- Repositório do Harvester no HEAD `f901a746f4271bb91fb5d4ca48d36e7e9cb993f1`,
  working tree limpa.
- Repositório `better-beta-program` no HEAD
  `1b27cea805f6718cecf1f1abf28782d33075ba06`, working tree limpa, ahead of
  `origin/main` por 12 commits.
- Bundle moderno do Harvester desatualizado (não incluía o commit de evidência
  do Dev Test).

## Trabalho realizado
1. **Busca somente-leitura de evidência local**: localizados os logs de
   cliente reais da instância `b1.7.3 - Harvester Dev Test` no MultiMC
   (não localizados anteriormente). Confirmadas via log: versões de mod,
   entrypoints comum e cliente, e dois dos quatro warnings originalmente
   reportados (`Shift.BY` Mixin, metadata não SemVer de `unsafeevents`).
   Dois warnings (JInput/Windows 11; tentativa de acesso a S3) não foram
   encontrados nos logs capturados — reclassificados `INCONCLUSIVE`, não
   refutados.
2. **Evidência sanitizada complementada**: atualizado
   `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`
   distinguindo `PROVEN` (log) de `PROVEN — confirmação direta do operador`
   (fato visual). Hashes dos logs brutos registrados; logs brutos não
   versionados.
3. **Build revalidado**: `clean check build` no novo HEAD do Harvester
   (`f8190a8`), hash do JAR idêntico.
4. **Bundle recriado**: `harvester-full.bundle` recriado e verificado,
   incluindo o commit de evidência; hash anterior preservado como
   `SUPERSEDED` no novo worklog.
5. **Memória operacional atualizada**: `CURRENT_STATE.md` e este
   `HANDOFF_STATUS.md` atualizados com HEADs finais e hash final do bundle.
6. **Novo worklog**: criado
   `better-beta-program/docs/worklog/2026-07-16-harvester-dev-test-evidence-completion.md`.
7. **Fase B (pesquisa do hook de quebra de bloco) concluída**: worklog de
   pesquisa e ADR 0002 (status: Proposed) criados; `docs/HOOKS.md` do
   Harvester atualizado para refletir a pesquisa concluída. Nenhum Mixin ou
   código de gameplay foi implementado.
8. **Bundle recriado novamente**: para incluir o commit de atualização do
   `HOOKS.md`, o `harvester-full.bundle` foi recriado e reverificado uma
   segunda vez nesta sessão.
9. **Auditoria de paridade do `PARITY_SPEC.md`**: 23 requisitos funcionais
   explícitos auditados contra a documentação e o código-fonte legado
   (tratados como fonte de requisitos, nunca como prescrição arquitetural).
   Gap report completo em
   `better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md`:
   15 cobertos, 5 parcialmente cobertos, 2 ausentes, 1 ambíguo (conflito
   direto entre o texto do spec e o comportamento legado comprovado por
   código — o limite de cadeia inclui ou não o bloco original). Todos os
   gaps foram reconciliados no `PARITY_SPEC.md` nesta sessão. 8 decisões de
   design sem precedente legado registradas como `OPEN`
   (`Q0002`–`Q0009` em `OPEN_QUESTIONS.md`).
10. **Bundle recriado uma terceira vez**: para incluir o commit de
    reconciliação do `PARITY_SPEC.md`.
11. **Correção arquitetural crítica**: identificada premissa errada na
    pesquisa do hook — Beta 1.7.3 não tem servidor integrado em singleplayer
    (só a partir da Java Edition 1.3.1), então
    `ServerPlayerInteractionManager.tryBreakBlock` não cobre singleplayer.
    Investigação revisada, por leitura direta de código-fonte da StationAPI,
    confirma dois fluxos distintos: singleplayer resolvido inteiramente
    client-side em `SingleplayerInteractionManager.breakBlock`; multiplayer/
    servidor dedicado resolvido server-side em
    `ServerPlayerInteractionManager.tryBreakBlock` via pacote de rede. ADR
    0002 revisada (Revisão 2) para dois adaptadores de Mixin (client-only e
    server-only) chamando um serviço de domínio comum, com canal de rede
    (`PacketHelper.send`) proposto para o estado da tecla de ativação chegar
    ao servidor. `Q0002`/`Q0003` reclassificadas como `PROVEN` (fato legado);
    `Q0007` resolvida quanto a Unbreaking como `NOT_APPLICABLE`. Novo
    worklog:
    `better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md`.
    `docs/HOOKS.md` do Harvester corrigido. Nenhum Mixin ou código de
    gameplay foi implementado.
12. **Bundle recriado uma quarta vez**: para incluir o commit de correção do
    `HOOKS.md`.

## Comandos relevantes
```powershell
$env:JAVA_HOME="C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot"
.\gradlew.bat clean check build
git bundle create harvester-full.bundle --all
git bundle verify harvester-full.bundle
```

## Arquivos criados neste checkpoint
- `better-beta-program\docs\worklog\2026-07-16-harvester-dev-test-evidence-completion.md`
- `better-beta-program\docs\worklog\2026-07-16-block-break-hook-research.md`
- `better-beta-program\docs\decisions\0002-block-break-hook-selection.md`
- `better-beta-program\docs\worklog\2026-07-16-parity-spec-gap-audit.md`
- `better-beta-program\docs\worklog\2026-07-16-block-break-hook-research-revision.md`

## Arquivos modificados neste checkpoint
- `minecraft-b1.7.3-harvester\docs\test-evidence\2026-07-16-harvester-dev-test-multimc.md`
- `minecraft-b1.7.3-harvester\docs\HOOKS.md` (duas correções)
- `minecraft-b1.7.3-harvester\docs\PARITY_SPEC.md`
- `better-beta-program\docs\operations\CURRENT_STATE.md`
- `better-beta-program\docs\operations\HANDOFF_STATUS.md` (este arquivo)
- `better-beta-program\docs\operations\OPEN_QUESTIONS.md` (duas rodadas de edição)
- `better-beta-program\docs\decisions\0002-block-break-hook-selection.md` (Revisão 2)
- `HANDOFF_STATUS.md` (raiz local, fora do Git)
- `_legacy\harvester-backups\harvester-full.bundle` (recriado quatro vezes)

## Arquivos removidos
Nenhum.

## Git

### better-beta-program
- Branch: `main`
- Estado observado antes deste checkpoint:
  HEAD: `1b27cea805f6718cecf1f1abf28782d33075ba06`
  Para consultar o HEAD atual: `git rev-parse HEAD`
  (este documento é versionado no próprio repositório; o commit que o grava
  necessariamente avança o HEAD para além do valor acima — não declarar um HEAD
  definitivo aqui.)
- Working tree antes deste checkpoint: Limpa
- Commits locais deste checkpoint:
  - `45b5ced42957044364ec3f415e5c91f40a5d17e9` (`docs: record Harvester Dev Test evidence completion and bundle recreation`)
  - `da256d1e8ef553de988482c5a85a1249a7fdd198` (`docs: sync versioned handoff with Dev Test evidence completion`)
  - `4cfe58315fa4d8d46e8740199b0b4bfd8178023d` (`docs: research and propose the block-break hook (Stage 0)`)
  - `68e26db1d782b4a10c0d64266581d39ef9b0fec2` (`docs: finalize checkpoint with Harvester HOOKS.md status and bundle`)
  - `47d3f02d4da10336bbcd422a730993f432efd97f` (`docs: audit PARITY_SPEC.md and register 8 open design questions`)
  - `068558c0016f301131a6606ac2fe197c7b910c0c` (`docs: finalize checkpoint with PARITY_SPEC.md audit and final bundle`)
  - `720d7df3d24c700d9bbe35c63b93562d65cebb86` (`docs: correct block-break hook ADR — no integrated server in Beta 1.7.3`)

### minecraft-b1.7.3-harvester
- Branch: `port/stationapi-v2`
- HEAD: `ee127c06c4377114dad54fcb9431a80fb6bf04a1` (repositório externo a este
  documento — não sofre do problema de autorreferência)
- Working tree: Limpa
- Commits locais deste checkpoint:
  - `f8190a80fd438274023a842a294c3b5fb7963482` (`docs: complement Harvester Dev Test evidence with real client logs`)
  - `5e3c6500688f9af163dd8b5205429a000fca4fe3` (`docs: mark block-break hook research complete, ADR proposed`)
  - `1ece390611f85ab6f312313875b86ee4e02a7ed6` (`docs: reconcile PARITY_SPEC.md against 23 explicit functional requirements`)
  - `ee127c06c4377114dad54fcb9431a80fb6bf04a1` (`docs: correct HOOKS.md to reflect two-adapter hook architecture`)
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`

## Build
- Revalidado offline com Java 17 Temurin no commit HEAD `f8190a8`.
- Tempo de compilação: 13s.
- Resultado: Sucesso (`BUILD SUCCESSFUL`).
- SHA-256 do JAR idêntico ao de builds anteriores — reprodutibilidade
  reconfirmada neste HEAD. Nenhuma mudança de código desde então (os commits
  `5e3c650`, `1ece390`, e `ee127c0` são apenas documentação).

## Testes
- **Compilação e Verificação Gate**: Passou via Gradle Wrapper, revalidado no
  HEAD `f8190a8`.
- **Runtime no Jogo / MultiMC**:
  - `b1.7.3 - Babric Clean`: **PROVEN** (confirmação direta do operador — menu
    alcançado, sem falha bloqueadora de loader; sem log de cliente
    preservado).
  - `b1.7.3 - StationAPI Baseline`: **PROVEN** (confirmação direta do operador —
    menu alcançado, sem falha bloqueadora de Mixin/metadata; sem log de
    cliente preservado).
  - `b1.7.3 - Harvester Dev Test` (client): **PROVEN**, agora com log de
    cliente real localizado e hasheado (não versionado) — common/client
    entrypoints, versões de mod, e dois dos quatro warnings confirmados por
    linha de log; dedicated-server entrypoint ausente como esperado; ver
    `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`.
  - Ciclo de vida do mundo (criação, salvamento, reabertura na mesma sessão e
    após reinício) e mensagem exata de exit code: **PROVEN — confirmação
    direta do operador** (fatos visuais, não narrados pelo texto do log;
    corroborados por timestamps do diretório de save).
  - Warnings JInput/Windows 11 e tentativa de acesso a S3: **INCONCLUSIVE**
    (relatados pelo operador, não encontrados nos logs de cliente capturados).
  - Servidor dedicado via Gradle/Loom `runServer`: **PROVEN** (ver
    `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - Servidor dedicado em instalação limpa fora do Loom: **PENDENTE** (não
    bloqueador para a próxima etapa técnica).

## Artefatos e hashes
- Artefato compilado: `harvester-b1.7.3-2.0.0-alpha.1.jar`
  - SHA-256: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67` (4.793 bytes).

## Backups
Arquivos em `%USERPROFILE%\Software\minecraft_modding\_legacy\harvester-backups` e seus hashes SHA-256:
- `harvester-full.bundle`: `36B7A8C64174205536CEA653184990B6DF0610B063B4E76C986182D7C86F5FC5`
  (recriado uma quarta vez nesta sessão para incluir o commit de correção do
  `HOOKS.md`; `git bundle verify` confirmou histórico completo, 5 refs).
  Hashes anteriores —
  `651C4589DC1E40B8B4C5FF4548528EFC6933D7D6569B4D613C73238707E6FD8B`,
  `73FE2AF40A0BC6515912A38C99ECEE95FD23FCF6A1E3A3D75DE3C26109D043F4`,
  `32C9F351196C8373452745CE084E26042B998F74597011196F4F0D66D68A94B9`,
  `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`,
  `43E60382E3CAD369BDFB977ADF4BF57ED669246EB9AA04FA066EF7E0745394C5`, e
  `9E32924F950371C4A96FE97DB8B0A1C6C8B42C6E437B30B47BA344927EE37787` —
  todos `SUPERSEDED`; ver worklogs de correção anteriores.)
- `harvester-precommit-staged.patch`: `E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855` (patch vazio)
- `harvester-precommit-status.txt`: `6947902608552EB8854725ABAC4AD7DCAF3FBADAAFF70966FDAE484162B2EFCB`
- `harvester-precommit-working-tree.patch`: `1A14E405FB1081AA68961A75C492FD43897E468844AD09B0B3125D2BC7384F76`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle`: `36229A16C9B430B954FB5934AA474C4AEBAD43689B268C3B8AD223ACF6E4A05A`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle.sha256`: `2991748BD91745B9CAE70942D5A3E2D4E9AE2D6949703FE8C2BD3E7BDC3EE3B2`
- `README.md`: `1A02CBB06E243EE611DE58AFA19D3CF5E9E3D9FB40905ABA8D7B5F8EF0858152`

## Evidências
- O build do Gradle é offline, reprodutivo e gera o mesmo hash em execuções
  sucessivas, agora reconfirmado em três HEADs distintos.
- Verificação do Git bundle legado foi efetuada e passou com sucesso; o
  bundle moderno foi recriado e reverificado neste checkpoint.
- Logs de cliente reais do MultiMC localizados via busca somente-leitura,
  hasheados localmente, não versionados.

## Conclusões
- **PROVEN**: O build do mod compila com sucesso a partir do HEAD commitado
  `f8190a80fd438274023a842a294c3b5fb7963482` com a working tree limpa,
  produzindo o mesmo JAR (mesmo SHA-256) que builds anteriores.
- **PROVEN**: A integridade do backup do histórico legado (ModLoader `v1.0.0`) está garantida por meio do bundle privado verificado.
- **STRONG_INFERENCE**: A substituição do facade SLF4J pelo Log4j impede warnings de inicialização de log em servidores dedicados e clientes.
- **PROVEN**: mod versions, entrypoints comum e cliente, e dois dos quatro
  warnings do `Harvester Dev Test` confirmados por log real de cliente.
- **PROVEN** (confirmação direta do operador): `Babric Clean` e
  `StationAPI Baseline` chegaram ao menu; ciclo de vida do mundo do
  `Harvester Dev Test` e mensagem exata de exit code (fatos visuais).
- **INCONCLUSIVE**: dois dos quatro warnings do `Harvester Dev Test`
  (JInput/Windows 11; tentativa de acesso a S3) não encontrados no log
  capturado — não refutados; ausência completa de warnings em `Babric
  Clean`/`StationAPI Baseline` permanece sem log para checar.
- **PROVEN**: o servidor de desenvolvimento via Gradle/Loom `runServer` carregou
  StationAPI e os entrypoints comum/servidor do Harvester, atingiu `Done`,
  processou `stop`, salvou chunks e encerrou normalmente.
- **PENDING**: o comportamento do servidor dedicado em instalação limpa fora
  do Loom permanece pendente (não bloqueador); a compatibilidade profunda com
  saves e mods de terceiros também permanece pendente.
- **Não iniciado**: funcionalidades de gameplay do Harvester.
- **PROVEN**: `PARITY_SPEC.md` auditado contra 23 requisitos funcionais
  explícitos; 7 gaps (framing, persistência, posição de drop, non-goals
  permanentes vs temporários, custo do bloco original, ambiguidade do
  limite) reconciliados no spec nesta sessão.
- **REFUTED (parcialmente)**: a frase original do spec "bounds the amount of
  additional work" — o código-fonte legado comprova que o limite inclui o
  bloco original (`broken = 1`); o spec foi corrigido para expor essa
  tensão como decisão de design em aberto (`Q0002`), não silenciosamente
  resolvida em nenhuma direção.
- **REFUTED**: a premissa da pesquisa original de que
  `ServerPlayerInteractionManager.tryBreakBlock` cobre singleplayer e
  multiplayer/servidor dedicado com o mesmo ponto — Beta 1.7.3 não tem
  servidor integrado (só a partir da 1.3.1).
- **PROVEN** (leitura direta de código-fonte da StationAPI, não inferência):
  `SingleplayerInteractionManager.breakBlock` é o ponto de convergência real
  para singleplayer; `ServerPlayerInteractionManager.tryBreakBlock` cobre
  exclusivamente multiplayer/servidor dedicado. Nenhum candidato único cobre
  os dois; dois adaptadores de Mixin são necessários.
- **PROVEN**: `Q0002` (limite inclui bloco original) e `Q0003` (espécies de
  tronco encadeiam juntas) confirmadas como comportamento legado real por
  leitura de código. `Q0007` (Unbreaking) resolvida como `NOT_APPLICABLE`.

## Riscos
- Risco de conflito de Mixins não detectado em tempo de compilação — ver
  matriz de candidatos revisada para riscos concretos identificados contra
  Mixins já existentes na StationAPI em ambos os métodos-alvo (`breakBlock`
  e `tryBreakBlock` já têm `@Inject(RETURN)` da StationAPI).
- Risco de discrepância de log e dependências em servidor dedicado fora do
  Loom (ainda não testado).
- 8 decisões de design (`Q0002`–`Q0009`) permanecem `OPEN` (3 delas já com o
  fato legado `PROVEN` ou `NOT_APPLICABLE`, mas a decisão de adoção para o
  2.x ainda pendente de confirmação humana) — implementar o hook sem
  resolvê-las (ou aceitá-las conscientemente) reintroduziria exatamente o
  tipo de ambiguidade que esta auditoria buscou eliminar.
- O canal de rede proposto para o estado da tecla de ativação
  (`PacketHelper.send`) é arquitetura, não implementação — parâmetros de
  validação/rate-limit ainda não definidos (`Q0008`).

## Ações humanas pendentes
- Autenticação de credenciais via `gh auth login`.
- Qualificação do servidor dedicado em instalação limpa fora do Loom (não
  bloqueador para a próxima etapa técnica).
- **Aprovação humana da ADR 0002 Revisão 2 (dois adaptadores) antes de
  qualquer implementação de hook.**
- Resolução ou aceitação consciente das questões `Q0002`–`Q0009` em
  `OPEN_QUESTIONS.md`, antes ou durante a implementação do hook.

## Próxima ação exata
A Fase A (preservação do checkpoint), a Fase B (investigação do hook de
quebra de bloco, Stage 0, incluindo a correção da premissa de servidor
integrado), e a auditoria de paridade do `PARITY_SPEC.md` estão concluídas
nesta sessão. Ver
`docs/worklog/2026-07-16-block-break-hook-research-revision.md` para o
fluxo corrigido e a matriz de candidatos revisada,
`docs/decisions/0002-block-break-hook-selection.md` (Revisão 2, status:
Proposed) para a recomendação de dois adaptadores, e
`docs/worklog/2026-07-16-parity-spec-gap-audit.md` para o gap report
completo dos 23 requisitos. **Nenhuma implementação de Mixin ou gameplay foi
realizada; `harvester.mixins.json` permanece vazio.** A próxima ação depende
de: (1) aprovação humana da ADR 0002 Revisão 2, e (2) resolução ou aceitação
consciente das 8 questões `OPEN` (`Q0002`–`Q0009`). Só então o passo
seguinte são **dois** experimentos mínimos independentes (Experimento A:
singleplayer; Experimento B: multiplayer), ainda não executados.

## Proibições para o próximo agente
- **PROIBIDO** fazer push para repositórios remotos.
- **PROIBIDO** criar ou publicar releases oficiais.
- **PROIBIDO** implementar o hook de quebra de bloco ou qualquer mecânica de
  gameplay sem aprovação humana explícita da ADR 0002 Revisão 2.
- **PROIBIDO** utilizar Prism Launcher.
