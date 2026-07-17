# 2026-07-16 — Corpus técnico de referência: dry-run e aquisição

Status: **pesquisa, aquisição e documentação apenas.** Nenhum gameplay, Mixin, ou
mudança de comportamento do Harvester foi implementada. A ADR 0002 não foi
alterada nesta tarefa além de reafirmar seu status `Proposed`.

## Estado inicial

- `better-beta-program`: HEAD `20566c7ff975da49c093b7948f4fa79e9c301f0a`, working
  tree limpa.
- `minecraft-b1.7.3-harvester`: HEAD `ee127c06c4377114dad54fcb9431a80fb6bf04a1`,
  working tree limpa.
- Raiz do workspace: não é um repositório Git (confirmado em auditorias
  anteriores). `_reference/` fica na raiz, fora de qualquer um dos dois
  repositórios — cada subdiretório sob `_reference/` que é um clone Git é seu
  próprio repositório independente, não rastreado por `better-beta-program` nem
  por `minecraft-b1.7.3-harvester`.

## Leitura obrigatória confirmada (ordem de precedência aplicada)

Lidos nesta sessão ou em sessões anteriores desta mesma conversa, sem depender
apenas de resumos: `CLAUDE.md` (raiz), `AGENTS.md` (raiz e do Harvester),
`PROJECT_MEMORY.md` (raiz e canônico), `HANDOFF_STATUS.md` (raiz e versionado),
`docs/SOURCE_HIERARCHY.md`, `docs/LEGAL_AND_LICENSE_POLICY.md`,
`docs/ETHICS_AND_SCOPE.md`, `docs/SECURITY_POLICY.md`,
`docs/ENGINEERING_STANDARDS.md`, `docs/MODDING_STANDARDS.md`,
`better-beta-program/docs/operations/*` (`CURRENT_STATE.md`, `NEXT_ACTIONS.md`,
`OPEN_QUESTIONS.md`, `MEMORY_POLICY.md`, `ENVIRONMENT_SETUP.md`),
`better-beta-program/docs/research/HARVESTER_AUDIT.md`,
`better-beta-program/docs/research/REFERENCE_REGISTER.md`,
`better-beta-program/docs/research/PLATFORM_QUALIFICATION.md`,
`better-beta-program/docs/sources/INPUT_REGISTER.md`,
`better-beta-program/docs/decisions/0001-*.md` e `0002-*.md`,
`minecraft-b1.7.3-harvester/docs/PARITY_SPEC.md`,
`minecraft-b1.7.3-harvester/docs/LEGACY_CONTAINMENT.md`, e as evidências de
teste em `docs/test-evidence/`.

Ordem de precedência aplicada (conforme `MEMORY_POLICY.md` seção 1): leis/
políticas de plataforma → ética → jurídico/licenciamento → segurança →
`AGENTS.md` global → `AGENTS.md` do repositório → ADRs → memória persistente →
instruções da tarefa atual. Nenhuma instrução desta tarefa conflita com as
políticas superiores.

## Passo 2.1 — Auditoria do `_reference` existente (antes de qualquer clone)

Cada item abaixo foi inspecionado diretamente (`git remote`, `git rev-parse
HEAD`, `git log -1 --format=%cI`, `git status --porcelain`) — não copiado de
`REFERENCE_REGISTER.md` sem verificação.

| Caminho | Remote | Branch | HEAD | Data do commit | Dirty | Licença | Finalidade atual |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `_reference/stationapi` | `ModificationStation/StationAPI.git` | `develop` | `12ce2d463d7653968208001afa5e6e5401e020fc` | 2026-06-29 | Limpo | MIT | Referência de código da StationAPI |
| `_reference/stationapi-example-mod` | `calmilamsy/stationapi-example-mod.git` | `master` | `45ea22e0a0b2af04a3d06eaa9536b13704de3ea8` | 2026-06-04 | Limpo | CC0-1.0 | Exemplo recomendado |
| `_reference/babric/prism-instance` | `babric/prism-instance.git` | `b1.7.3` (tag `c6d4243` no HEAD) | `c6d4243476f2bb94f87405a79eacb362827235bd` | 2026-06-17 | Limpo | Nenhuma (sem arquivo LICENSE) | Config MultiMC/Babric |
| `_reference/babric/babric-loom-plugin` | `babric/babric-loom-plugin.git` | `dev/1.11` | `7dba08040ab18114e9da974cf1ac29223965ae8f` | 2025-10-30 | Limpo | Nenhuma (sem arquivo LICENSE) | Plugin Gradle Loom da Babric |
| `_reference/babric/intermediary` | `babric/intermediary.git` | `master` | `31c6df19820fa8566bea88a807bb777b32f92e05e` | 2023-01-25 | Limpo | CC0-1.0 | Mappings intermediary |
| `_reference/babric/biny-mappings` | `calmilamsy/biny-mappings.git` | `b1.7.3` | `bdae1bc94e90ad2cac94b4f11b01b2cad8e7a554` | 2026-02-16 | Limpo | CC0-1.0 | Mappings nomeadas (Biny) |

`REFERENCE_REGISTER.md` estava **correto e atualizado** contra o estado real do
disco — nenhuma divergência de commit encontrada nesse nível. As divergências
encontradas (abaixo) são de **adequação à versão pinada pelo projeto**, não de
desatualização do registro.

## Achados críticos (evidência de código, não presunção)

### 1. `_reference/stationapi` está em `develop`, não na versão pinada

O projeto usa `stationapi_version=2.0.0-alpha.6.2`
(`minecraft-b1.7.3-harvester/gradle.properties`). Esta tag existe no
repositório (`git tag` confirma `2.0.0-alpha.6.2`), apontando para o commit
`2fa8169dcdf80c8530a4730c2f84ea47de32a92e` (2026-05-31). O checkout atual em
`develop` (`12ce2d463`) **não é ancestral nem descendente** dessa tag
(`git merge-base --is-ancestor` retornou falso nos dois sentidos — histórias
divergentes). **O checkout existente não corresponde à versão exata que o
projeto usa.**

Ação: não resetar o checkout existente (ainda útil como referência de
`develop`/próximas mudanças). Adicionar um novo worktree/clone fixado
exatamente na tag `2.0.0-alpha.6.2`.

### 2. `_reference/babric/babric-loom-plugin` está no branch errado

O projeto usa `id("babric-loom-extension") version "1.10.5"`. Os branches do
repositório são nomeados por linha de versão do plugin (`dev/1.6` … `dev/1.16`),
não por versão de Minecraft. Inspeção do `build.gradle` de cada branch:
`origin/dev/1.10` declara `baseVersion = "1.10"` — corresponde à versão pinada
`1.10.5`. O checkout atual está em `origin/dev/1.11` (`baseVersion` diferente).
**O checkout existente está na branch errada para a versão pinada.**

Ação: não resetar o checkout existente. Adicionar um novo worktree/clone em
`origin/dev/1.10` (commit `5b5eaee3264c1e906f1306867287e5f701e77a8c`,
2025-09-27).

### 3. O Fabric Loader real não é o fork `babric/fabric-loader`

A tarefa presumia `babric/fabric-loader` como fonte do Loader. A dependência
real declarada é:
```kotlin
modImplementation("net.fabricmc:fabric-loader:${property("loader_version")}")
```
com `loader_version=0.18.4` — grupo Maven `net.fabricmc`, o **Fabric Loader
oficial da FabricMC**, não um fork da Babric. Confirmado: a tag `0.18.4` existe
no repositório oficial `FabricMC/fabric-loader`
(commit `088e1fe3487f64ae3b36eb0b3499def3167b944b`). O fork
`babric/fabric-loader` existe e é público, mas suas tags mais recentes
(`0.15.6-babric.2`, e anteriores `0.13.3-babric.*`) **não incluem** uma versão
`0.18.4` — é uma linhagem diferente, provavelmente superada para este
toolchain pelo uso do Loader oficial combinado com a extensão Loom da Babric e
os mappings Biny.

Ação: adquirir o Fabric Loader **oficial** (`FabricMC/fabric-loader` @
`0.18.4`) como referência primária. **Não adquirir** o fork `babric/fabric-loader`
nesta rodada — não é uma dependência real deste toolchain; registrar a
descoberta para não repetir a presunção no futuro, sem gastar aquisição em um
código não utilizado.

### 4. `biny-mappings`: commit pinado existe, mas não é o HEAD do checkout

`mappings_version=b1.7.3+e1fe071` — commit `e1fe071e36a7be170bc5d8351b33d9cda43d52b0`
(2025-07-19, "Update BlockItem.mapping (#64)") **é ancestral** do HEAD atual do
checkout (`bdae1bc9`, 2026-02-16) — mesma linha, HEAD é posterior. O checkout
existente é seguro de usar, mas citações precisas devem referenciar o commit
exato pinado, não a ponta do branch (que pode incluir mudanças de mapping
posteriores à versão que o projeto realmente usa).

Ação: manter o checkout existente; adicionar um worktree adicional fixado
exatamente em `e1fe071` para citação autoritativa, sem mexer no checkout de
desenvolvimento.

### 5. Licença do `FabricMC/fabric-docs` exige pausa (CC BY-NC-SA 4.0)

O arquivo `LICENSE` do repositório `FabricMC/fabric-docs` é **Creative Commons
Attribution-NonCommercial-ShareAlike 4.0** — não puramente permissiva (cláusula
`NonCommercial` e `ShareAlike`). A API do GitHub reporta a licença como
`NOASSERTION`/"Other", o que por si só já é um dos gatilhos explícitos de
pausa ("licença... desconhecida") desta tarefa.

**Interrompido conforme a regra da seção 2.2** — não clonado automaticamente.
Uso proposto seria estritamente local, não redistribuído (mesmo padrão dos
demais itens em `_reference`, que fica fora de qualquer repositório Git
público do projeto), o que provavelmente é compatível com os termos, mas a
cláusula `NonCommercial`/`ShareAlike` em conjunto com conteúdo técnico
destinado a informar um projeto que pretende publicar código sob 0BSD merece
confirmação humana explícita antes de versionar qualquer cópia local, mesmo
não distribuída.

## Plano de aquisição (dry-run)

| # | Item | Já presente? | Destino proposto | Remote | Ref exato | Licença | Tamanho aprox. | Rede? | Auth? | Risco | Decisão |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | StationAPI (versão pinada) | Parcial (checkout errado em `develop`) | `_reference/platform/stationapi-release` (novo worktree) | `ModificationStation/StationAPI.git` | tag `2.0.0-alpha.6.2` (`2fa8169d`) | MIT | ~mesma ordem do checkout existente (repo já clonado localmente) | Não (worktree local) | Não | Baixo | **Prosseguir automaticamente** |
| 2 | Babric Loom extension (versão pinada) | Parcial (checkout errado em `dev/1.11`) | `_reference/platform/babric-loom-plugin-1.10` (novo worktree) | `babric/babric-loom-plugin.git` | branch `dev/1.10` (`5b5eaee3`) | Nenhuma (sem LICENSE) | Local (worktree) | Não | Não | Baixo | **Prosseguir automaticamente** |
| 3 | StationAPI wiki | Ausente | `_reference/docs/stationapi-wiki` | `ModificationStation/StationAPI.wiki.git` | `master` (HEAD no momento da aquisição) | Não declarada (wiki) | Pequeno | Sim | Não | Baixo | **Prosseguir automaticamente** |
| 4 | SpongePowered Mixin (fonte) | Ausente | `_reference/platform/mixin` | `SpongePowered/Mixin.git` | tag `releases/0.8.7` (`4053421aa1`) | MIT | ~7,7 MB | Sim | Não | Baixo | **Prosseguir automaticamente** |
| 5 | SpongePowered Mixin wiki | Ausente | `_reference/docs/mixin-wiki` | `SpongePowered/Mixin.wiki.git` | `master` (HEAD no momento) | Não declarada (wiki) | Pequeno | Sim | Não | Baixo | **Prosseguir automaticamente** |
| 6 | Fabric Loader (oficial, versão pinada) | Ausente (fork errado presumido pela tarefa) | `_reference/platform/fabric-loader` | `FabricMC/fabric-loader.git` | tag `0.18.4` (`088e1fe3`) | Apache-2.0 | ~2,2 MB | Sim | Não | Baixo | **Prosseguir automaticamente** (corrige a presunção da tarefa) |
| 7 | `babric/fabric-loader` (fork alternativo) | Ausente | — | `babric/fabric-loader.git` | — | Apache-2.0 | ~desconhecido | — | — | — | **Não adquirir** — não é dependência real deste toolchain; registrado apenas como nota |
| 8 | MixinExtras | Ausente | `_reference/platform/mixinextras` | `LlamaLad7/MixinExtras.git` | tag `0.5.0` (`73e5b74a`) | MIT | ~0,9 MB | Sim | Não | Baixo | **Prosseguir automaticamente** (dependência transitiva real, StationAPI a usa) |
| 9 | Fabric docs (oficial) | Ausente | `_reference/docs/fabric-docs` | `FabricMC/fabric-docs.git` | `main` (fixar HEAD no momento da aquisição) | **CC BY-NC-SA 4.0** | ~93 MB | Sim | Não | **Licença exige confirmação** | **Pausado — aguardando decisão humana** |
| 10 | Gradle 8.12.1 (documentação) | Ausente | — (não clonar o monorepo `gradle/gradle`) | — | tag `v8.12.1` existe (`0b1ee1ff81`) no monorepo, mas é desproporcional para "apenas documentação" | Apache-2.0 (código); docs majoritariamente CC-BY-4.0 | `gradle/gradle` é um monorepo de build completo, ordem de centenas de MB | Sim | Não | Desproporcional | **Decisão de escopo**: registrar apenas URLs versionadas de `docs.gradle.org/8.12.1/...` como referência web (seção 2.4), não clonar o motor de build inteiro |
| 11 | MultiMC wiki | Ausente | `_reference/docs/multimc-wiki` | `MultiMC/MultiMC5.wiki.git` | `master` (HEAD no momento) | Não declarada (wiki) | Pequeno | Sim | Não | Baixo | **Prosseguir automaticamente** |
| 12 | `biny-mappings` (commit pinado exato) | Parcial (commit existe, mas não é HEAD) | `_reference/mappings/biny-mappings-pinned` (novo worktree) | `calmilamsy/biny-mappings.git` | commit `e1fe071e36a7be170bc5d8351b33d9cda43d52b0` | CC0-1.0 | Local (worktree) | Não | Não | Baixo | **Prosseguir automaticamente** |
| 13 | Fontes mapeadas locais do Minecraft / bytecode / relatórios de dependência | N/A (gerado, não clonado) | `_reference/local-generated/{minecraft-sources,bytecode,dependency-reports,javadocs}` | N/A | N/A | N/A (nunca redistribuído) | Variável | Não | Não | Baixo | **Criar estrutura de diretórios e script de auditoria; não gerar conteúdo nesta tarefa** (evita I/O pesado de build sem necessidade comprovada — ver seção "Fontes mapeadas locais" abaixo) |

Nenhum item do plano exige credenciais, acesso administrativo, download
proprietário, ou apresenta risco de sobrescrita de checkout existente (todos
os "parciais" recebem um **novo** worktree/caminho, nunca um reset do
existente). Apenas o item 9 (licença NC-SA) permanece pausado aguardando
decisão humana explícita, conforme a regra da seção 2.2.

## Fontes mapeadas locais do Minecraft (seção 4.1)

Não foi executado nenhum build ou geração de fontes mapeadas nesta tarefa — a
tarefa é de pesquisa/catalogação, e gerar fontes mapeadas do Minecraft exigiria
rodar tasks do Loom (`genSources` ou equivalente), uma operação de build, não
de aquisição de referência. Em vez disso, esta tarefa cria a estrutura de
diretórios (`_reference/local-generated/`) e um script de auditoria somente
leitura que **localiza e imprime caminhos** de fontes já geradas por builds
anteriores do Gradle/Loom (em caches do Gradle, se presentes), sem copiar
conteúdo nem executar novo build. Ver `TECHNICAL_RESEARCH_PROTOCOL.md` para o
fluxo completo de quando gerar essas fontes.

---

## Resultado da aquisição

### Itens adquiridos (automaticamente, sem conflito conforme o dry-run)

| Item | Método | Caminho local | Commit final |
| --- | --- | --- | --- |
| StationAPI (tag pinada) | `git worktree add` a partir do checkout existente | `_reference/platform/stationapi-release` | `2fa8169dcdf80c8530a4730c2f84ea47de32a92e` |
| Babric Loom extension (branch pinado) | `git worktree add` a partir do checkout existente | `_reference/platform/babric-loom-plugin-1.10` | `5b5eaee3264c1e906f1306867287e5f701e77a8c` |
| Biny mappings (commit pinado) | `git worktree add` a partir do checkout existente | `_reference/mappings/biny-mappings-pinned` | `e1fe071e36a7be170bc5d8351b33d9cda43d52b0` |
| SpongePowered Mixin | `git clone --branch releases/0.8.7 --depth 1` | `_reference/platform/mixin` | `4053421aa10aaac6127d969028a29c94fe3054f6` |
| Fabric Loader (oficial) | `git clone --branch 0.18.4 --depth 1` | `_reference/platform/fabric-loader` | `088e1fe3487f64ae3b36eb0b3499def3167b944b` |
| MixinExtras | `git clone --branch 0.5.0 --depth 1` | `_reference/platform/mixinextras` | `73e5b74a55e7de77b084c5a4230eac0c5937c547` |
| StationAPI wiki | `git clone` | `_reference/docs/stationapi-wiki` | `9a12bfc7cb0e4e1d0de68d228061c0f713567bf0` |
| Mixin wiki | `git clone` | `_reference/docs/mixin-wiki` | `b2a73a7afcdc979edb0c9df2adcdf16c6232c0c5` |
| MultiMC wiki | `git clone` | `_reference/docs/multimc-wiki` | `9d9d3814dcdaf2ad0d3d648263068b3f873363a4` |

Nenhum checkout pré-existente foi resetado, movido, ou sobrescrito. Nenhuma
credencial ou autenticação foi necessária — todos os repositórios são
públicos. Nenhum arquivo proprietário, JAR do Minecraft, ou cache do Gradle
foi versionado.

### Limitação de plataforma encontrada

O clone do `Mixin.wiki` incluiu uma página cujo nome de arquivo
(`Flippin'-Mixins,-how-do-they-work?.md`) contém o caractere `?`, inválido em
nomes de arquivo no Windows/NTFS. Essa página específica não pôde ser
materializada em disco — permanece como uma exclusão (`D`) no índice do Git
desse checkout. As demais 18 páginas da wiki foram checadas com sucesso. Não
há solução no nível do sistema de arquivos Windows para isso; documentado em
`TECHNICAL_REFERENCE_INDEX.md` com o link direto da página para consulta via
navegador, se necessário.

### Itens não adquiridos (com motivo, ver também a tabela do dry-run)

- `babric/fabric-loader` (fork): não é a dependência real deste toolchain.
- `babric/babric-example-mod`: histórico, superado pelo exemplo da
  StationAPI.
- `FabricMC/fabric-docs`: **pausado** — licença CC BY-NC-SA 4.0, aguardando
  decisão humana explícita.
- `gradle/gradle`: decisão de escopo — referenciado por URL versionada
  (`docs.gradle.org/8.12.1/...`), não clonado (monorepo desproporcional para
  a necessidade real).

### Riscos e gaps restantes

- A pausa em `FabricMC/fabric-docs` significa que a documentação oficial do
  Fabric (mesmo com o alerta de não-extrapolação já registrado) não está
  disponível localmente até essa decisão ser tomada.
- Nenhum item classificado `CONCEITUAL APENAS`/"development tracking" foi
  fixado em uma tag formal (`babric-loom-plugin` em `dev/1.10` e `dev/1.11`,
  `intermediary`, `biny-mappings` em desenvolvimento) — apenas commits
  específicos foram registrados. Se esses projetos não publicarem tags no
  futuro, cada nova citação exigirá reconfirmar o commit contra o
  `gradle.properties`/`build.gradle.kts` do momento.
- `_reference/local-generated/` permanece vazio — nenhuma fonte mapeada do
  Minecraft foi gerada nesta tarefa (fora de escopo: geração de fontes é uma
  operação de build, não de aquisição de referência).
- O script de auditoria não compara automaticamente contra
  `TECHNICAL_REFERENCE_INDEX.md`/`REFERENCE_MANIFEST.md` — a comparação é
  manual por enquanto (registrado como limitação conhecida no próprio
  script).

### Script de auditoria testado

`better-beta-program/tools/audit-reference-corpus.ps1` foi executado em
dry-run (modo padrão e `-Detailed`) contra o estado real de `_reference/`
após a aquisição — saída conferida manualmente contra os commits registrados
acima, sem divergência. Dois bugs de encoding/tratamento de erro encontrados
durante o teste foram corrigidos no próprio script antes de ser considerado
pronto (caracteres não-ASCII causavam erro de parsing no PowerShell 5.1;
`git rev-parse @{u}` em HEAD destacado lançava um erro não tratado sob
`$ErrorActionPreference = 'Stop'`).

### Estado final

- `_reference/`: 15 checkouts Git independentes (6 pré-existentes, 9 novos
  nesta tarefa — 3 via `git worktree add`, 6 via `git clone`). Todos limpos
  (`git status --porcelain` vazio), exceto a exclusão permanente já
  documentada em `mixin-wiki`.
- Nenhum dos dois repositórios do programa (`better-beta-program`,
  `minecraft-b1.7.3-harvester`) contém qualquer cópia do conteúdo de
  `_reference/` — apenas os documentos de índice referenciam os caminhos.

### Próxima ação exata

Ver `better-beta-program/docs/research/ADR_0002_SOURCE_READINESS.md` para o
relatório de prontidão da ADR 0002 usando este corpus. A revisão da ADR 0002
em si **não é executada nesta tarefa** — fica para uma tarefa futura
explicitamente aprovada.
