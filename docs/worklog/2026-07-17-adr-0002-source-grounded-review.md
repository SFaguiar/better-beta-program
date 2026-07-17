# 2026-07-17 — ADR 0002: revisão source-grounded contra os checkouts pinados

Status: **pesquisa, verificação e documentação apenas.** Nenhum Mixin,
gameplay, ou mudança de código do Harvester foi implementada. ADR 0002
permanece `Status: Proposed (Revision 3)` — a aprovação (`Accepted`)
continua exclusiva do proprietário.

## Objetivo

Reler tecnicamente a ADR 0002 (dois adaptadores de Mixin para quebra de
bloco) contra as fontes agora corretamente pinadas em `_reference/`,
depois de a auditoria da tarefa anterior (corpus técnico de referência) ter
encontrado que parte da pesquisa original havia lido evidência em
checkouts errados: `_reference/stationapi` estava em `develop` (divergente
da tag pinada `2.0.0-alpha.6.2`) e a extensão Loom da Babric estava no
branch `dev/1.11` (a versão pinada corresponde a `dev/1.10`).

## Verificação inicial (antes de qualquer edição)

```text
better-beta-program: HEAD 7eb4757f723fe1f67e7b91c3100ac3b32f1e570b, branch main, working tree limpa
minecraft-b1.7.3-harvester: HEAD ee127c06c4377114dad54fcb9431a80fb6bf04a1, branch port/stationapi-v2, working tree limpa
```

`audit-reference-corpus.ps1 -Detailed` executado antes de qualquer mudança:
15 checkouts, todos os 9 `APLICÁVEL DIRETAMENTE` corretamente pinados,
nenhum JAR/cache/credencial. Três achados adicionais motivaram a Fase A
desta tarefa (não estavam no handoff anterior): `docs/mixin-wiki` "dirty"
com a exclusão esperada da página não representável em NTFS (agora
recuperável — ver abaixo); `REFERENCE_MANIFEST.md` listando dois checkouts
(`babric/prism-instance`, `researched-mods`) sem entrada correspondente em
`TECHNICAL_REFERENCE_INDEX.md`; e um bug real de documentação em
`MAPPING_GUIDE.md` (citava um arquivo `b1.7.3.tiny` que não existe no
commit pinado dos mappings Biny — o formato real ali é Enigma por classe).

## Fase A — saneamento do corpus

1. **Mirror bare do Mixin wiki**: criado via `git clone --mirror` a partir
   do checkout local já existente (`_reference/docs/mixin-wiki`, sem nova
   aquisição de rede), em `_reference/docs/mixin-wiki.mirror.git`. Um
   repositório bare não tem working tree, então a restrição de nome de
   arquivo do NTFS não se aplica a ele — por isso ele é agora a
   **referência canônica de integridade**, enquanto o checkout de trabalho
   normal permanece uma cópia de conveniência, limitada pelo sistema de
   arquivos. Confirmado: `HEAD` do mirror = `b2a73a7afcdc979edb0c9df2adcdf16c6232c0c5`
   (idêntico ao checkout de trabalho); o blob da página problemática
   (`4b966a7bc1e6b66970167c8ec171f8191a91497a`) está presente e íntegro
   (425 linhas).
2. **Página recuperada**: exportada do mirror bare via `git cat-file -p`
   para `_reference/docs/mixin-wiki-recovered-pages/Flippin-Mixins-how-do-they-work.md`
   (nome NTFS-seguro), com SHA-256
   `73b99ea011a37019064e34da836166df70d53ff222c42ef7aca939ceaa416f1c`
   (idêntico ao computado diretamente do blob antes da exportação — sem
   corrupção). Arquivo de proveniência completo ao lado
   (`.PROVENANCE.md`). **Nenhum dos dois arquivos é versionado em
   nenhum dos dois repositórios do programa** — ambos são arquivos soltos
   em `_reference/`, fora de qualquer repositório Git; a documentação
   versionada (`TECHNICAL_REFERENCE_INDEX.md`) registra a proveniência e o
   procedimento de reconstrução, não o conteúdo bruto.
3. **`audit-reference-corpus.ps1` atualizado**: agora detecta
   separadamente repositórios bare (diretórios `*.git` sem working tree),
   reporta sua identidade (remote, HEAD, data), e — quando um mirror bare
   está emparelhado com um checkout de trabalho dirty do mesmo nome base —
   anota isso explicitamente no resumo final, em vez de deixar o "dirty"
   parecer um problema não investigado. Testado com sucesso após a mudança
   (saída confere: 15 checkouts, 1 mirror bare detectado e emparelhado
   corretamente com `docs\mixin-wiki`).
4. **`MAPPING_GUIDE.md` corrigido**: a afirmação de que
   `_reference/mappings/biny-mappings-pinned/mappings/b1.7.3.tiny` existe
   estava errada — confirmado por `find` direto que esse checkout só tem
   arquivos Enigma `.mapping` por classe sob subdiretórios de pacote
   (`argo/`, `net/`, `paulscode/`); o arquivo Tiny v2 único só existe no
   checkout de **desenvolvimento** (`_reference/babric/biny-mappings`,
   HEAD posterior ao commit pinado). Guia reescrito para descrever o
   formato real do commit pinado, com um novo "worked example" sobre
   métodos herdados de superclasse (`breakBlock` declarado em
   `InteractionManager`, não em `SingleplayerInteractionManager`).
5. **`TECHNICAL_REFERENCE_INDEX.md`**: seção "SpongePowered Mixin wiki"
   reestruturada em três artefatos distintos (mirror bare / working
   checkout / página recuperada), cada um com seu papel explícito. Nova
   entrada para `babric/prism-instance` (pacote de instância formato
   MultiMC do próprio projeto Babric — não é uso de Prism Launcher, apesar
   do nome do repositório upstream). `researched-mods` **não** foi
   adicionado ao índice canônico por permanecer vazio (confirmado por
   busca direta) — registrado apenas em `REFERENCE_MANIFEST.md`/
   `_reference/README.md` como `RESERVED SCAFFOLDING`, para não sugerir uma
   fonte que não existe.
6. **`FABRIC_DOCS_ACQUISITION_DECISION.md`** criado: seis modos de uso
   classificados (consulta por URL = `ALLOWED_BY_PROJECT_POLICY`; clone
   local/snapshot parcial = `REQUIRES_EXPLICIT_OWNER_DECISION`; incorporar
   nos repositórios versionados/redistribuir =
   `DISALLOWED_BY_PROJECT_POLICY`; material derivado original =
   `INCONCLUSIVE`). Nenhuma mudança de estado para `FabricMC/fabric-docs`
   em si — continua pausado, aguardando decisão do proprietário.
7. **Fabric Loader**: reconfirmado por evidência direta de build
   (`gradle.properties`, `build.gradle.kts`) que a dependência real é
   `net.fabricmc:fabric-loader:0.18.4` (oficial), não um fork da Babric —
   já corretamente registrado no índice, sem mudança de conteúdo
   necessária.

## Fase B — pesquisa técnica (três agentes somente-leitura, contra os checkouts pinados)

### Agente 1 — Mixins da StationAPI

Confirmado diretamente em `_reference/platform/stationapi-release` (tag
`2.0.0-alpha.6.2`, commit `2fa8169dcdf80c8530a4730c2f84ea47de32a92e`):

- `SingleplayerInteractionManager.breakBlock(IIII)Z` (herdado de
  `InteractionManager`) tem exatamente um `@Inject(@At("RETURN"))` da
  StationAPI (`stationapi_clearCache`, `station-flattening-v0`), além de
  `@Redirect` em `canHarvest`/`afterBreak`. Nenhuma prioridade explícita
  declarada (default 1000).
- `ServerPlayerInteractionManager.tryBreakBlock(III)Z` tem o mesmo padrão
  (`stationapi_clearCache`, `canHarvest`/`afterBreak` redirecionados, mais
  um redirect no `NEW` de `BlockUpdateS2CPacket` e um `@ModifyConstant` de
  bitshift de metadata).
- **Correção**: `finishMining(III)Z` não é um alvo de Mixin independente —
  só aparece como `target` de um `@At(INVOKE, shift=BEFORE)` dentro da
  própria injeção de cache de `tryBreakBlock`. `tryBreakBlock` já chama
  `finishMining` internamente.
- `MultiplayerInteractionManager` confirmado (por ausência de Mixin) a só
  redirecionar `Block.getHardness` — nunca resolve a quebra localmente.
- `PacketHelper.send(Packet)` reconfirmado com a citação exata contra a
  versão pinada.
- Três eventos públicos da StationAPI não mapeados antes
  (`IsPlayerUsingEffectiveToolEvent`, `PlayerStrengthOnBlockEvent`,
  `PlayerEvent.Reach`) cobrem cálculo de dureza/velocidade/alcance — não a
  decisão de quebra/`afterBreak` em si.
- Achado incidental: `MAPPING_GUIDE.md` citava um arquivo de mappings que
  não existe no commit pinado (ver Fase A, item 4).

### Agente 2 — Semântica Sponge Mixin 0.8.7 / MixinExtras 0.5.0

Confirmado diretamente em `_reference/platform/mixin` (tag
`releases/0.8.7`) e `_reference/platform/mixinextras` (tag `0.5.0`):

- Ordem entre injectors no mesmo `@At("RETURN")`: prioridade (menor
  primeiro, default 1000), empate quebrado por ordem de registro do mixin
  config (`MixinInfo.compareTo`) — não é "sem dependência de ordem" em
  abstrato, mas o design do Harvester (só lê `cir.getReturnValue()`, nunca
  chama `setReturnValue()`/`cancel()`, nunca lê campo privado da
  StationAPI) o torna seguro independentemente da ordem real.
- `require`/`expect`: default global do Sponge Mixin é soft-fail
  (`defaultRequireValue=0`), mas `harvester.mixins.json` **já declara**
  `"injectors": { "defaultRequire": 1 }` — falhas de injeção do Harvester
  já são altas (`InjectionError`) por configuração existente, confirmado
  por leitura direta do arquivo.
- `@Redirect` duplo na mesma call site: o de menor prioridade é
  silenciosamente ignorado (log `warn`), não erro — reforça a rejeição já
  existente de `@Redirect` em `Block.afterBreak` (StationAPI já o
  redireciona).
- MixinExtras `@Local` existe e funciona como documentado, mas por si só
  (a partir da leitura de código) exigiria `MixinExtrasBootstrap.init()`
  cedo — **este ponto foi corrigido por evidência de runtime real** (ver
  abaixo): confirmado `PROVEN` que isso já acontece automaticamente, sem
  necessidade de bootstrap manual.
- `@Overwrite`: confirmado sem exigência de correspondência byte-a-byte,
  apenas correspondência exata de nome+descriptor — não muda a proibição
  de política já existente.

### Correção de runtime: MixinExtras inicializa automaticamente em ambos os lados

Busca direta em logs reais já existentes localmente (não versionados,
produzidos por sessões de teste manuais anteriores deste mesmo projeto)
confirma, com a linha idêntica em cliente e servidor:

```text
[main/INFO] (FabricLoader/MixinExtras|Service) Initializing MixinExtras via com.llamalad7.mixinextras.service.MixinExtrasServiceImpl(version=0.5.0).
```

- **Cliente**: `%USERPROFILE%\Software\MultiMC\instances\b1.7.3 - Harvester Dev Test\.minecraft\logs\latest.log`,
  linha 59 (execução real do MultiMC).
- **Servidor**: três logs de daemon Gradle distintos
  (`_downloads\gradle-home\daemon\8.12.1\daemon-{34020,20376,33668}.out.log`),
  cada um confirmado como execução de `runServer` real ("Starting
  minecraft server version Beta 1.7.3", "Harvester dedicated-server
  entrypoint loaded.").

`PROVEN` em ambos os lados, por evidência de execução real, não apenas
leitura de código-fonte ou documentação do MixinExtras. **Nenhuma proposta
de `IMixinConfigPlugin`/`MixinExtrasBootstrap.init()` manual é feita** —
não há falha reproduzida que demonstre necessidade, e o mecanismo já
funciona automaticamente (o logger `FabricLoader/MixinExtras|Service`
confirma que é o próprio Fabric Loader oficial, `net.fabricmc:fabric-loader:0.18.4`,
quem inicializa o serviço — não um jar de fork da Babric).

### Agente 3 — Fabric Loader 0.18.4 / extensão Loom da Babric (`dev/1.10`)

Confirmado diretamente em `_reference/platform/fabric-loader` (tag
`0.18.4`) e `_reference/platform/babric-loom-plugin-1.10` (branch
`dev/1.10`, pinado):

- `EnvType` tem exatamente dois valores (`CLIENT`, `SERVER`) — nenhum
  terceiro conceito de servidor integrado. O dispatch de entrypoints é
  estruturalmente exclusivo por processo (`Hooks.startClient` nunca invoca
  o entrypoint `"server"`, e vice-versa).
- Seleção de Mixin config por lado é feita **antes** de o Mixin processar
  qualquer coisa (`fabric.mod.json` → `"environment"` por config,
  `V1ModMetadata.getMixinConfigs(EnvType)`) — um config `server`-only nunca
  é registrado num processo cliente. Confirma exatamente o mecanismo que
  `harvester.mixins.json` já usa (arrays `"client": []`/`"server": []`,
  vazios).
- Única lacuna: os tasks Gradle reais (`runClient`/`runServer`) vivem no
  binário `net.fabricmc:fabric-loom` (dependência do plugin da Babric), não
  como fonte no checkout pinado da extensão — `INCONCLUSIVE` só para essa
  citação de linha específica, não afeta a conclusão de separação de lado.
- Confirmado, de passagem: `dev/1.11` de fato declara `baseVersion =
  "1.11"` (diferente do `"1.10"` pinado).

## Conclusões

- **`REFUTED`** (reafirmado, não uma nova conclusão): a premissa de que
  `ServerPlayerInteractionManager.tryBreakBlock` cobre singleplayer e
  multiplayer/servidor dedicado com o mesmo ponto de injeção — permanece
  `REFUTED`, agora com evidência re-confirmada contra os checkouts
  corretamente pinados, não apenas contra `develop`/`dev/1.11`.
- **`PROVEN`**: as 5 afirmações da ADR listadas em
  `ADR_0002_SOURCE_READINESS.md` como pendentes de revalidação foram todas
  reconfirmadas, sem contradição.
- **`PROVEN`**: `finishMining` não é um alvo de Mixin independente — é
  subordinado a `tryBreakBlock` (correção, não invalidação, da matriz
  anterior).
- **`PROVEN`**: MixinExtras `@Local` inicializa automaticamente em ambos os
  lados, por evidência de log real — não é mais `INCONCLUSIVE`.
- **`PROVEN`**: `harvester.mixins.json` já tem `defaultRequire: 1` e os
  arrays `client`/`server` separados — nenhuma mudança de configuração
  necessária para o desenho de dois adaptadores.
- **Nenhuma implementação de Mixin ou gameplay foi realizada.**

## Riscos e lacunas restantes

- Bytecode/fontes mapeadas reais dos dois métodos-alvo continuam não
  gerados (`_reference/local-generated/` vazio) — pré-condição já atribuída
  pela própria ADR aos experimentos mínimos, não a esta revisão textual.
- A separação exata de tasks Gradle `runClient`/`runServer` não pôde ser
  citada linha a linha (vive no binário do Loom, não no checkout da
  extensão da Babric) — não afeta a conclusão de separação de lado, já
  `PROVEN` pelo Fabric Loader/Mixin.
- `FabricMC/fabric-docs` continua pausado — não bloqueia esta ADR.

## Decisões de paridade fechadas nesta tarefa

Ver `better-beta-program/docs/operations/OPEN_QUESTIONS.md`: Q0002 e Q0003
reclassificadas para deixar claro que o **fato** legado é `PROVEN` (limite
inclui o bloco original; espécies de tronco diferentes encadeiam juntas),
mantendo em aberto apenas a decisão de design de adoção/divergência, que
continua do proprietário. Q0007 (parte Unbreaking) já estava
`NOT_APPLICABLE`. Nenhuma outra questão foi tocada.

## Próxima ação exata

Aprovação humana explícita da ADR 0002 (`Status: Proposed` → `Accepted`).
Só então a execução de um dos dois experimentos mínimos independentes
(singleplayer ou multiplayer) — nenhum foi executado nesta tarefa.
