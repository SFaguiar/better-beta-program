# Handoff Status

## Metadata
- Data: 2026-07-16
- Agente: Claude Code
- Workspace: %USERPROFILE%\Software\minecraft_modding
- Objetivo: Estabelecer um corpus técnico de referência local, versionado
  (por índice, não pelo conteúdo) e auditável para Minecraft Beta 1.7.3,
  Babric, StationAPI, Fabric Loader, Mixin, Loom/Ploceus, Gradle e MultiMC —
  reduzindo inferência/alucinação técnica. Tarefa de pesquisa, aquisição,
  catalogação, documentação e governança. Nenhum gameplay, Mixin, ou mudança
  de comportamento do Harvester foi implementada. A ADR 0002 não foi
  revisada — apenas marcada explicitamente como ainda `Proposed` e agora
  também bloqueada por revisão adicional das fontes.

## Estado inicial deste checkpoint
- Repositório do Harvester no HEAD `ee127c06c4377114dad54fcb9431a80fb6bf04a1`,
  working tree limpa.
- Repositório `better-beta-program` no HEAD
  `20566c7ff975da49c093b7948f4fa79e9c301f0a`, working tree limpa, ahead of
  `origin/main` por 20 commits.
- `_reference/` continha 6 checkouts pré-existentes (StationAPI em
  `develop`, exemplo StationAPI, e 4 checkouts da Babric), catalogados em
  `docs/research/REFERENCE_REGISTER.md`, mas sem cobertura para Mixin,
  MixinExtras, Fabric Loader oficial, wikis, ou documentação Fabric/Gradle/
  MultiMC.

## Trabalho realizado

1. **Auditoria de `_reference` existente**: cada checkout inspecionado
   diretamente (remote, branch, HEAD, data, dirty state) — `REFERENCE_REGISTER.md`
   confirmado atualizado contra o disco.
2. **Dois achados críticos de checkout incorreto**:
   - `_reference/stationapi` estava em `develop` (`12ce2d463`), **divergente**
     (não ancestral nem descendente) da tag pinada pelo projeto
     `2.0.0-alpha.6.2` (`2fa8169dc`).
   - `_reference/babric/babric-loom-plugin` estava em `dev/1.11`, mas a
     versão pinada (`1.10.5`) corresponde ao branch `dev/1.10` (confirmado
     lendo `baseVersion` no `build.gradle` de cada branch).
   - Nenhum checkout existente foi resetado ou movido — novos worktrees
     adicionados em caminhos separados (`_reference/platform/`) apontando
     para os refs corretos.
3. **Correção de premissa da tarefa**: o Fabric Loader real
   (`net.fabricmc:fabric-loader:0.18.4`) é o **oficial** da FabricMC, não o
   fork `babric/fabric-loader` presumido inicialmente — confirmado pela
   dependência Gradle e por tag existente no repositório oficial, ausente no
   fork.
4. **`biny-mappings`**: commit pinado (`b1.7.3+e1fe071`) confirmado
   ancestral do HEAD do checkout de desenvolvimento (mesma linha, sem
   divergência) — ainda assim, um worktree pinado foi adicionado para
   citação autoritativa exata.
5. **Aquisições realizadas** (9 novas: 3 via `git worktree add`, 6 via
   `git clone`, todas em licenças permissivas, sem autenticação, sem risco
   de sobrescrita): StationAPI (tag pinada), extensão Loom da Babric (branch
   pinado), Biny mappings (commit pinado), Sponge Mixin (`releases/0.8.7`),
   Fabric Loader oficial (`0.18.4`), MixinExtras (`0.5.0`), wikis da
   StationAPI/Mixin/MultiMC.
6. **Pausado por licença**: `FabricMC/fabric-docs` — licença **CC BY-NC-SA
   4.0** (confirmada lendo o arquivo `LICENSE` real, não apenas a API do
   GitHub) — gatilho explícito de interrupção da tarefa. Não clonado;
   aguardando decisão humana.
7. **Decisão de escopo**: `gradle/gradle` não clonado (monorepo
   desproporcional só para documentação de uso) — referenciado por URL
   versionada (`docs.gradle.org/8.12.1/...`).
8. **Limitação de plataforma documentada**: uma página da wiki do Mixin
   (`Flippin'-Mixins,-how-do-they-work?.md`) não pôde ser materializada no
   Windows/NTFS (caractere `?` inválido em nome de arquivo) — as demais 18
   páginas foram checadas com sucesso.
9. **Documentos canônicos criados**: `TECHNICAL_REFERENCE_INDEX.md`,
   `REFERENCE_MANIFEST.md`, `MAPPING_GUIDE.md`,
   `TECHNICAL_RESEARCH_PROTOCOL.md`, `REFERENCE_SNAPSHOT_POLICY.md`
   (`better-beta-program/docs/sources/`); `_reference/README.md`.
10. **Script de auditoria somente leitura** criado e testado:
    `better-beta-program/tools/audit-reference-corpus.ps1` (dois bugs de
    encoding/tratamento de erro corrigidos durante o teste; roda limpo em
    modo padrão e `-Detailed`).
11. **`ADR_0002_SOURCE_READINESS.md`** criado: readiness `PARTIALLY_READY` —
    fontes de código/mapping disponíveis e corretamente pinadas; bytecode
    real dos métodos-alvo ainda não gerado (fora de escopo desta tarefa).
    ADR 0002 recebeu apenas uma nota explícita de bloqueio, permanecendo
    `Status: Proposed`.
12. **`CLAUDE.md` e `AGENTS.md`** (raiz) atualizados com a seção "Pesquisa
    técnica", apontando para o índice canônico. Nenhuma regra existente foi
    duplicada.
13. **Memória persistente atualizada**: `PROJECT_MEMORY.md` (canônico e
    raiz local, mantidos semanticamente idênticos), `CURRENT_STATE.md`,
    `NEXT_ACTIONS.md` — regra anti-autorreferência aplicada ao HEAD do
    próprio `better-beta-program`.

## Comandos relevantes
```powershell
git worktree add --detach <novo-caminho> <tag-ou-commit>
git clone --branch <tag> --depth 1 <remote> <novo-caminho>
powershell -File better-beta-program/tools/audit-reference-corpus.ps1 [-Detailed]
```

## Arquivos criados neste checkpoint
- `better-beta-program\docs\sources\TECHNICAL_REFERENCE_INDEX.md`
- `better-beta-program\docs\sources\REFERENCE_MANIFEST.md`
- `better-beta-program\docs\sources\MAPPING_GUIDE.md`
- `better-beta-program\docs\sources\TECHNICAL_RESEARCH_PROTOCOL.md`
- `better-beta-program\docs\sources\REFERENCE_SNAPSHOT_POLICY.md`
- `better-beta-program\docs\worklog\2026-07-16-technical-reference-corpus.md`
- `better-beta-program\docs\research\ADR_0002_SOURCE_READINESS.md`
- `better-beta-program\tools\audit-reference-corpus.ps1`
- `_reference\README.md` (fora de qualquer repositório Git)
- 9 novos checkouts Git independentes sob `_reference\` (worktrees e
  clones — ver `TECHNICAL_REFERENCE_INDEX.md`), nenhum deles parte de
  `better-beta-program` ou `minecraft-b1.7.3-harvester`.

## Arquivos modificados neste checkpoint
- `CLAUDE.md` (raiz) — nova seção "Pesquisa técnica".
- `AGENTS.md` (raiz) — nova subseção "Pesquisa técnica" em "Arquitetura de
  mods".
- `PROJECT_MEMORY.md` (raiz e canônico) — estado do Harvester e índice de
  documentação atualizados.
- `better-beta-program\docs\operations\CURRENT_STATE.md`
- `better-beta-program\docs\operations\NEXT_ACTIONS.md`
- `better-beta-program\docs\operations\HANDOFF_STATUS.md` (este arquivo)
- `better-beta-program\docs\research\REFERENCE_REGISTER.md` (nota apontando
  para o novo índice canônico, sem duplicar conteúdo)
- `better-beta-program\docs\decisions\0002-block-break-hook-selection.md`
  (apenas nota de bloqueio; status continua `Proposed`)
- `HANDOFF_STATUS.md` (raiz local, fora do Git)

## Arquivos removidos
Nenhum.

## Git

### better-beta-program
- Branch: `main`
- Estado observado antes deste checkpoint:
  HEAD: `20566c7ff975da49c093b7948f4fa79e9c301f0a`
  Para consultar o HEAD atual: `git rev-parse HEAD`
  (este documento é versionado no próprio repositório; o commit que o grava
  necessariamente avança o HEAD para além do valor acima — não declarar um
  HEAD definitivo aqui.)
- Working tree antes deste checkpoint: Limpa
- Commits locais deste checkpoint:
  - `5b8680ed58eb02044b643a575231d84535fa1ed6` (`docs: establish technical reference corpus`)
  - `f2efaf6f26a843586a6df7a291c8a1c92279baa6` (`docs: add source research protocol, mapping guide, and snapshot policy`)
  - `6e399e1fd99cb69e13e065e34019b697ee441576` (`tools: add reference corpus audit script`)
  - `bfde7039234d24214c2791dd1c2848c8a3ac71a6` (`docs: record technical reference acquisition and ADR 0002 blocking note`)

### minecraft-b1.7.3-harvester
- Branch: `port/stationapi-v2`
- HEAD: `ee127c06c4377114dad54fcb9431a80fb6bf04a1` (repositório externo a
  este documento — não sofre do problema de autorreferência; **inalterado**
  nesta tarefa — nenhum commit foi feito no Harvester).
- Working tree: Limpa.
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`

## Build
Nenhum build foi executado nesta tarefa (não há mudança de código do
Harvester). Último build revalidado permanece o do checkpoint anterior, HEAD
`f8190a8`, hash do JAR `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`.

## Testes
Nenhum teste de runtime foi executado nesta tarefa. O script de auditoria
(`audit-reference-corpus.ps1`) foi executado como teste funcional de si
mesmo (modo padrão e `-Detailed`), confirmando saída correta contra os
commits registrados em `TECHNICAL_REFERENCE_INDEX.md`.

## Artefatos e hashes
Nenhum artefato do Harvester foi recompilado nesta tarefa. Ver checkpoint
anterior para o hash do JAR vigente.

## Backups
Nenhuma mudança nesta tarefa — `harvester-full.bundle` permanece no estado
do checkpoint anterior (HEAD do Harvester inalterado).

## Evidências
- Cada item do corpus técnico tem commit exato, licença, e classificação de
  aplicabilidade registrados em `TECHNICAL_REFERENCE_INDEX.md`, verificados
  diretamente via `git rev-parse`, `git merge-base --is-ancestor`, leitura
  de arquivos `LICENSE`, e (para o Loom extension) leitura do `build.gradle`
  de branches candidatas — não presumidos.
- Licença do `fabric-docs` confirmada como CC BY-NC-SA 4.0 lendo o arquivo
  `LICENSE` bruto do repositório, não apenas a classificação (incompleta)
  da API do GitHub.

## Conclusões
- **PROVEN**: `_reference/stationapi` (checkout pré-existente) estava em
  `develop`, divergente da tag pinada `2.0.0-alpha.6.2` — confirmado via
  `git merge-base --is-ancestor` nos dois sentidos.
- **PROVEN**: `_reference/babric/babric-loom-plugin` estava no branch
  `dev/1.11`; a versão pinada (`1.10.5`) corresponde a `dev/1.10` —
  confirmado lendo `baseVersion` no `build.gradle` de cada branch.
- **PROVEN**: o Fabric Loader real do projeto é o oficial da FabricMC
  (`net.fabricmc:fabric-loader:0.18.4`), não o fork `babric/fabric-loader`.
- **PROVEN**: o commit pinado do Biny mappings (`e1fe071`) é ancestral do
  HEAD de desenvolvimento do checkout existente — sem divergência.
- **PROVEN**: licença do `FabricMC/fabric-docs` é CC BY-NC-SA 4.0.
- **Não iniciado**: qualquer implementação de gameplay, Mixin, ou revisão
  da ADR 0002 em si (apenas a nota de bloqueio foi adicionada).

## Riscos
- `FabricMC/fabric-docs` permanece indisponível localmente até decisão
  humana sobre a licença CC BY-NC-SA 4.0.
- Checkouts `CONCEITUAL APENAS`/"development tracking" (branches móveis sem
  tag) exigem reconfirmação de commit antes de cada nova citação — não há
  garantia de que permanecerão no mesmo commit entre sessões.
- `_reference/local-generated/` permanece vazio — bytecode/fontes mapeadas
  reais ainda não gerados, mantendo a ADR 0002 em `PARTIALLY_READY`, não
  `READY`.

## Ações humanas pendentes
- Decisão sobre adquirir `FabricMC/fabric-docs` apesar da licença CC
  BY-NC-SA 4.0 (uso estritamente local, não redistribuído).
- Revisão da ADR 0002 usando o corpus técnico consolidado (tarefa futura
  separada, não autorizada nesta sessão).
- Autenticação de credenciais via `gh auth login` (pendência anterior,
  ainda válida).
- Qualificação do servidor dedicado em instalação limpa fora do Loom
  (pendência anterior, não bloqueadora).

## Próxima ação exata
Revisar a ADR 0002 usando o corpus técnico consolidado
(`docs/sources/TECHNICAL_REFERENCE_INDEX.md`), reconstruindo separadamente
os fluxos singleplayer e multiplayer com citação direta às fontes agora
corretamente pinadas (não a `develop` ou branches divergentes), antes de
qualquer Mixin. **Esta revisão não foi executada nesta tarefa** — requer
aprovação humana explícita separada. A ADR 0002 permanece `Status: Proposed`.

## Proibições para o próximo agente
- **PROIBIDO** fazer push para repositórios remotos.
- **PROIBIDO** criar ou publicar releases oficiais.
- **PROIBIDO** implementar gameplay ou qualquer Mixin do Harvester.
- **PROIBIDO** revisar, aprovar, ou implementar a ADR 0002 sem aprovação
  humana explícita separada desta tarefa.
- **PROIBIDO** clonar `FabricMC/fabric-docs` sem decisão humana explícita
  sobre a licença CC BY-NC-SA 4.0.
- **PROIBIDO** utilizar Prism Launcher.
