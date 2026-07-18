# Technical reference index

Canonical index of every technical reference source available locally under
`_reference/` (outside both Git repositories — see `_reference/README.md`) plus
sources deliberately **not** cloned. Read this before inferring behavior of
Minecraft Beta 1.7.3, Babric, StationAPI, Fabric Loader, Loom/Ploceus,
mappings, or Mixin.

## Regra operacional

Documentação descobre.
Código da versão exata confirma.
Bytecode confirma injection points.
Experimento mínimo prova o comportamento.

---

## StationAPI (pinned release)

- Tipo: código-fonte (release exata)
- Projeto: `ModificationStation/StationAPI`
- Versão alvo: `2.0.0-alpha.6.2` (`minecraft-b1.7.3-harvester/gradle.properties`)
- Remote: `https://github.com/ModificationStation/StationAPI.git`
- Ref: tag `2.0.0-alpha.6.2`
- Commit: `2fa8169dcdf80c8530a4730c2f84ea47de32a92e` (2026-05-31)
- Caminho local: `_reference/platform/stationapi-release` (worktree; ver
  `_reference/stationapi` para o checkout de desenvolvimento, ver abaixo)
- Licença: MIT
- Aplicabilidade: **APLICÁVEL DIRETAMENTE**
- Autoridade para: eventos públicos, registries, Mixins internos, módulos
  (`station-flattening-v0`, `station-items-v0`, `station-networking-v0`,
  etc.), `fabric.mod.json`, estrutura de módulos.
- Não usar para: presumir comportamento de `develop` (branch não relacionada
  por histórico a esta tag — ver `stationapi (development tracking)` abaixo).
- Estado: Ativo
- Como atualizar: se a versão pinada mudar, adicionar novo worktree em
  `_reference/platform/` na nova tag; não mover este.
- Como verificar: `cd _reference/platform/stationapi-release && git rev-parse HEAD`
  deve ser `2fa8169dcdf80c8530a4730c2f84ea47de32a92e`.
- Observações: esta é a fonte primária para qualquer afirmação sobre a
  StationAPI usada pelo Harvester 2.x.

## StationAPI (development tracking — não é a versão pinada)

- Tipo: código-fonte (branch de desenvolvimento)
- Projeto: `ModificationStation/StationAPI`
- Versão alvo: nenhuma (acompanha `develop`)
- Remote: `https://github.com/ModificationStation/StationAPI.git`
- Ref: `develop`
- Commit: `12ce2d463d7653968208001afa5e6e5401e020fc` (2026-06-29)
- Caminho local: `_reference/stationapi`
- Licença: MIT
- Aplicabilidade: **CONCEITUAL APENAS** — útil para acompanhar mudanças
  futuras, **não** para citar comportamento da versão pinada.
- Autoridade para: nada relativo ao Harvester 2.x atual sem revalidação
  contra a tag `2.0.0-alpha.6.2`.
- Não usar para: qualquer citação de comportamento atual do projeto.
- Estado: Ativo (pré-existente, mantido sem alteração)
- Como atualizar: `git -C _reference/stationapi pull` (não afeta o worktree
  pinado acima, que é independente).
- Como verificar: confirmado por `git merge-base --is-ancestor` que este
  commit **não é** ancestral nem descendente da tag `2.0.0-alpha.6.2` —
  histórias divergentes, confirmadas em
  `docs/worklog/2026-07-16-technical-reference-corpus.md`.
- Observações: **achado crítico desta auditoria** — antes desta tarefa, este
  era o único checkout de StationAPI disponível, e não corresponde à versão
  usada pelo projeto.

## StationAPI wiki

- Tipo: wiki
- Projeto: `ModificationStation/StationAPI`
- Versão alvo: N/A (wiki não versiona por release)
- Remote: `https://github.com/ModificationStation/StationAPI.wiki.git`
- Ref: `master`
- Commit: `9a12bfc7cb0e4e1d0de68d228061c0f713567bf0` (2025-07-10)
- Caminho local: `_reference/docs/stationapi-wiki`
- Licença: não declarada explicitamente (wiki do GitHub); tratar como
  referência de leitura apenas, não redistribuir conteúdo.
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO**
- Autoridade para: descoberta de intenção e arquitetura da API.
- Não usar para: confirmar comportamento sem checar o código da tag
  `2.0.0-alpha.6.2`.
- Estado: Ativo
- Como atualizar: `git -C _reference/docs/stationapi-wiki pull`.
- Como verificar: `git log -1` no caminho local.
- Observações: regra do projeto — "a wiki descobre; o código da versão exata
  confirma; um teste mínimo prova."

## StationAPI example mod

- Tipo: exemplo de projeto (template)
- Projeto: `calmilamsy/stationapi-example-mod`
- Versão alvo: N/A (exemplo recomendado pela comunidade StationAPI)
- Remote: `https://github.com/calmilamsy/stationapi-example-mod.git`
- Ref: `master`
- Commit: `45ea22e0a0b2af04a3d06eaa9536b13704de3ea8` (2026-06-04)
- Caminho local: `_reference/stationapi-example-mod`
- Licença: CC0-1.0
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO**
- Autoridade para: estrutura client/server, `fabric.mod.json`, tasks Gradle,
  setup de build.
- Não usar para: especificação de comportamento — é um exemplo, não a
  especificação da API.
- Estado: Ativo (pré-existente)
- Como atualizar: `git -C _reference/stationapi-example-mod pull`.
- Como verificar: `git log -1`.
- Observações: nenhuma.

## Babric example mod (arquivado)

- Tipo: exemplo de projeto (histórico)
- Projeto: `babric/babric-example-mod`
- Versão alvo: N/A
- Remote: `https://github.com/babric/babric-example-mod` (não clonado —
  ver observações)
- Ref: N/A
- Commit: N/A
- Caminho local: não adquirido
- Licença: a confirmar se adquirido futuramente
- Aplicabilidade: **HISTÓRICO**
- Autoridade para: nada — o próprio projeto Babric recomenda o
  `stationapi-example-mod` em seu lugar.
- Não usar para: template principal de novos mods.
- Estado: Não adquirido nesta rodada (baixo valor: já superado pelo exemplo
  da StationAPI, que está presente e é o template ativo).
- Como atualizar: N/A.
- Como verificar: N/A.
- Observações: registrado apenas para não ser confundido como referência
  ativa caso seja mencionado em pesquisas futuras.

## Fabric Loader (oficial — versão pinada)

- Tipo: código-fonte (release exata)
- Projeto: `FabricMC/fabric-loader`
- Versão alvo: `0.18.4` (`minecraft-b1.7.3-harvester/gradle.properties`,
  dependência `net.fabricmc:fabric-loader`)
- Remote: `https://github.com/FabricMC/fabric-loader.git`
- Ref: tag `0.18.4`
- Commit: `088e1fe3487f64ae3b36eb0b3499def3167b944b` (2025-12-24)
- Caminho local: `_reference/platform/fabric-loader`
- Licença: Apache-2.0
- Aplicabilidade: **APLICÁVEL DIRETAMENTE**
- Autoridade para: entrypoints, `fabric.mod.json`, discovery de mods,
  resolução de dependências, integração com Mixin, distinção client/server.
- Não usar para: presumir que documentação moderna do Fabric (voltada a
  Minecraft atual) se aplica sem validação — ver entrada "Fabric docs" abaixo.
- Estado: Ativo
- Como atualizar: adicionar novo clone/worktree em nova tag; não mover este.
- Como verificar: `git rev-parse HEAD` no caminho local.
- Observações: **correção de premissa desta tarefa** — a tarefa original
  presumia um fork `babric/fabric-loader` como fonte deste Loader. A
  dependência real do projeto (`net.fabricmc:fabric-loader`) resolve para o
  Fabric Loader **oficial** da FabricMC, não para o fork da Babric. Ver a
  entrada "Fabric Loader da Babric (fork alternativo, não usado)" abaixo.

## Fabric Loader da Babric (fork alternativo, não usado)

- Tipo: código-fonte (fork)
- Projeto: `babric/fabric-loader`
- Versão alvo: nenhuma — não é uma dependência deste projeto
- Remote: `https://github.com/babric/fabric-loader.git`
- Ref: N/A
- Commit: N/A
- Caminho local: **não adquirido**
- Licença: Apache-2.0 (confirmada via GitHub API, não clonado)
- Aplicabilidade: **INCOMPATÍVEL COM A VERSÃO ALVO** (deste toolchain
  específico)
- Autoridade para: nada neste projeto.
- Não usar para: resolver `loader_version=0.18.4` — este fork não publica
  essa versão (suas tags mais recentes são `0.15.6-babric.2` e variações
  `*-babric.N`, uma linhagem de versões diferente das do Fabric Loader
  oficial).
- Estado: Identificado, não adquirido (ver dry-run —
  `docs/worklog/2026-07-16-technical-reference-corpus.md`).
- Como atualizar: N/A.
- Como verificar: `git ls-remote --tags https://github.com/babric/fabric-loader.git`
  não lista `0.18.4`.
- Observações: registrado para que pesquisas futuras não repitam a presunção
  de que este fork é a fonte do Loader usado pelo Harvester.

## Babric Loom extension (versão pinada)

- Tipo: código-fonte (branch de versão)
- Projeto: `babric/babric-loom-plugin`
- Versão alvo: `1.10.5` (`id("babric-loom-extension") version "1.10.5"` em
  `build.gradle.kts`)
- Remote: `https://github.com/babric/babric-loom-plugin.git`
- Ref: `origin/dev/1.10`
- Commit: `5b5eaee3264c1e906f1306867287e5f701e77a8c` (2025-09-27)
- Caminho local: `_reference/platform/babric-loom-plugin-1.10` (worktree)
- Licença: nenhum arquivo `LICENSE` encontrado no repositório
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** (confirmar sempre contra o
  `build.gradle`/`gradle.properties` real do projeto antes de qualquer
  afirmação sobre comportamento do plugin, já que não há tag formal)
- Autoridade para: integração Loom/Ploceus específica da Babric, resolução de
  mappings/intermediary no processo de build.
- Não usar para: nada do branch `dev/1.11` (ver entrada abaixo) sem revisar
  se a versão pinada mudou.
- Estado: Ativo
- Como atualizar: se `1.10.5` mudar, verificar qual branch `dev/X.Y` declara
  `baseVersion` correspondente antes de trocar a referência.
- Como verificar: `git show origin/dev/1.10:build.gradle | grep baseVersion`
  deve mostrar `"1.10"`.
- Observações: **achado crítico** — o branch nomeia por linha de versão do
  próprio plugin (`dev/1.6`…`dev/1.16`), não por versão de Minecraft. Sem
  tags formais, a correspondência exata foi confirmada lendo o
  `build.gradle` de cada branch candidato.

## Babric Loom extension (development tracking — branch errado para a versão pinada)

- Tipo: código-fonte (branch de desenvolvimento)
- Projeto: `babric/babric-loom-plugin`
- Versão alvo: nenhuma (não corresponde a `1.10.5`)
- Remote: `https://github.com/babric/babric-loom-plugin.git`
- Ref: `dev/1.11`
- Commit: `7dba08040ab18114e9da974cf1ac29223965ae8f` (2025-10-30)
- Caminho local: `_reference/babric/babric-loom-plugin`
- Licença: nenhum arquivo `LICENSE`
- Aplicabilidade: **CONCEITUAL APENAS** para a versão pinada; válido para
  acompanhar a linha `1.11.x` do plugin, se isso vier a ser adotado no
  futuro.
- Autoridade para: nada relativo à versão `1.10.5` atualmente usada.
- Não usar para: qualquer citação de comportamento do plugin como usado
  hoje pelo Harvester.
- Estado: Ativo (pré-existente, mantido sem alteração)
- Como atualizar: `git -C _reference/babric/babric-loom-plugin pull`.
- Como verificar: ver worklog da aquisição para a evidência completa.
- Observações: este era o único checkout disponível antes desta auditoria.

## Babric prism-instance (MultiMC-format instance config)

- Tipo: pacote de configuração de instância (formato MultiMC)
- Projeto: `babric/prism-instance`
- Versão alvo: N/A (não é uma dependência de build; é uma referência de
  configuração de instância)
- Remote: `https://github.com/babric/prism-instance.git`
- Ref: tag `b1.7.3`
- Commit: `c6d4243476f2bb94f87405a79eacb362827235bd` (2026-06-17)
- Caminho local: `_reference/babric/prism-instance` (pré-existente)
- Licença: nenhum arquivo `LICENSE` encontrado no repositório
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** — útil como referência de
  configuração de instância MultiMC/Babric (`instance.cfg`, `mmc-pack.json`,
  `pack.sh`, `fabric.png`, `README.md`); não é especificação de
  comportamento de jogo.
- Autoridade para: exemplo de pacote de componentes/versões de uma
  instância Babric compatível com MultiMC.
- Não usar para: nada que implique que o projeto já usa o Prism Launcher
  atualmente — MultiMC permanece o ambiente oficial atual (ver
  `docs/decisions/0003-module-autonomy-and-optional-companion.md`), e
  Prism é apenas uma possível alternativa opcional futura, não proibida
  arquiteturalmente, mas também não em uso. O nome do repositório vem do
  fato de que "instance pack" é um formato também usado pelo Prism
  Launcher, mas o formato (`mmc-pack.json`) é o mesmo formato MultiMC que
  este projeto já usa; a presença deste checkout não implica adoção
  atual do Prism Launcher.
- Estado: Ativo (pré-existente antes desta tarefa; apenas indexado aqui —
  ver `REFERENCE_MANIFEST.md`, que já o listava sem esta entrada detalhada
  correspondente, divergência corrigida nesta tarefa).
- Como atualizar: `git -C _reference/babric/prism-instance pull`.
- Como verificar: `git -C _reference/babric/prism-instance rev-parse HEAD`
  deve ser `c6d4243476f2bb94f87405a79eacb362827235bd`.
- Observações: nenhuma.

## Intermediary (Babric)

- Tipo: mappings
- Projeto: `babric/intermediary`
- Versão alvo: usada pelo Fabric Loader/Loom para o namespace intermediário
- Remote: `https://github.com/babric/intermediary.git`
- Ref: `master`
- Commit: `31c6df19820fa8566bea88a807bb777b32f92e05e` (2023-01-25)
- Caminho local: `_reference/babric/intermediary`
- Licença: CC0-1.0
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO**
- Autoridade para: nomes intermediários usados por baixo dos nomes Biny.
- Não usar para: nomes finais legíveis — ver "Biny mappings" abaixo.
- Estado: Ativo (pré-existente)
- Como atualizar: `git -C _reference/babric/intermediary pull`.
- Como verificar: `git log -1`.
- Observações: nenhuma tag encontrada; repositório é pequeno e de baixa
  frequência de mudança — risco de desatualização considerado baixo.

## Biny mappings (development tracking)

- Tipo: mappings
- Projeto: `calmilamsy/biny-mappings`
- Versão alvo: acompanha o branch `b1.7.3` (contém a versão pinada como
  ancestral — ver entrada "pinned" abaixo)
- Remote: `https://github.com/calmilamsy/biny-mappings.git`
- Ref: `b1.7.3`
- Commit: `bdae1bc94e90ad2cac94b4f11b01b2cad8e7a554` (2026-02-16)
- Caminho local: `_reference/babric/biny-mappings`
- Licença: CC0-1.0
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** — para nomes atuais, confirmar
  se mudaram desde a versão pinada.
- Autoridade para: acompanhamento de mudanças futuras de mapping.
- Não usar para: citação exata da versão pinada sem checar contra a entrada
  "pinned" abaixo.
- Estado: Ativo (pré-existente)
- Como atualizar: `git -C _reference/babric/biny-mappings pull`.
- Como verificar: `git log -1`.
- Observações: nenhuma.

## Biny mappings (commit pinado — `b1.7.3+e1fe071`)

- Tipo: mappings
- Projeto: `calmilamsy/biny-mappings`
- Versão alvo: `b1.7.3+e1fe071`
  (`minecraft-b1.7.3-harvester/gradle.properties`, `mappings_version`)
- Remote: `https://github.com/calmilamsy/biny-mappings.git`
- Ref: commit direto (sem branch/tag nomeada)
- Commit: `e1fe071e36a7be170bc5d8351b33d9cda43d52b0` (2025-07-19, "Update
  BlockItem.mapping (#64)")
- Caminho local: `_reference/mappings/biny-mappings-pinned` (worktree)
- Licença: CC0-1.0
- Aplicabilidade: **APLICÁVEL DIRETAMENTE**
- Autoridade para: nomes mapeados exatos usados pela build atual do
  Harvester — esta é a fonte a citar para qualquer nome de classe/método
  mapeado.
- Não usar para: nada além da versão exata — mudanças posteriores no branch
  `b1.7.3` (ver entrada acima) não fazem parte desta versão pinada.
- Estado: Ativo
- Como atualizar: se `mappings_version` mudar, adicionar novo worktree no
  novo commit; não mover este.
- Como verificar: `git rev-parse HEAD` deve ser
  `e1fe071e36a7be170bc5d8351b33d9cda43d52b0`.
- Observações: confirmado, via `git merge-base --is-ancestor`, que este
  commit é ancestral do HEAD do checkout de desenvolvimento — mesma linha,
  sem divergência (diferente do caso da StationAPI).

## SpongePowered Mixin (versão pinada)

- Tipo: código-fonte (release exata)
- Projeto: `SpongePowered/Mixin`
- Versão alvo: `0.17.0+mixin.0.8.7` (resolvida transitivamente pelo Fabric
  Loader; compatível com Mixin `0.8.7`)
- Remote: `https://github.com/SpongePowered/Mixin.git`
- Ref: tag `releases/0.8.7`
- Commit: `4053421aa10aaac6127d969028a29c94fe3054f6` (2024-07-06)
- Caminho local: `_reference/platform/mixin`
- Licença: MIT
- Aplicabilidade: **APLICÁVEL DIRETAMENTE**
- Autoridade para: `@Inject`, `@Redirect`, `@ModifyVariable`, `@ModifyArg`,
  `@ModifyConstant`, injection points, callback injectors, `require`/`expect`,
  captura de variável local, cancelamento, `@Overwrite`.
- Não usar para: nada sem também conferir o bytecode do método alvo antes de
  escrever um Mixin (regra do projeto, ver `AGENTS.md`).
- Estado: Ativo
- Como atualizar: adicionar novo clone em nova tag; não sobrescrever este.
- Como verificar: `git rev-parse HEAD`.
- Observações: nenhuma.

## SpongePowered Mixin wiki

Três artefatos existem para esta fonte, cada um com um papel distinto. **O
mirror bare é a referência canônica de integridade** — consulte-o sempre
que uma afirmação depender de o conteúdo completo da wiki (incluindo a
página não representável em NTFS) estar íntegro; o working checkout é
apenas uma cópia de conveniência para leitura/busca, e a exportação
`recovered-pages` é uma cópia sanitizada e com proveniência registrada da
única página que o working checkout nunca consegue materializar.

### Mirror bare (referência canônica de integridade)

- Tipo: wiki (mirror bare — sem working tree)
- Projeto: `SpongePowered/Mixin`
- Remote: `https://github.com/SpongePowered/Mixin.wiki.git`
- Ref: `refs/heads/master` (mirror completo dos refs remotos no momento da
  criação)
- Commit: `b2a73a7afcdc979edb0c9df2adcdf16c6232c0c5` (2023-05-31)
- Caminho local: `_reference/docs/mixin-wiki.mirror.git`
- Licença: não declarada explicitamente; leitura apenas, não redistribuir
  (mesma classificação do working checkout).
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** — é a fonte a citar quando a
  integridade do objeto (não a legibilidade em disco) importa.
- Autoridade para: confirmar que o conteúdo completo da wiki (as 19
  páginas, incluindo a que não pode ser materializada no Windows) existe e
  é recuperável, sem depender do sistema de arquivos.
- Estado: Ativo. Criado nesta tarefa via `git clone --mirror` **a partir do
  checkout local já existente** (`_reference/docs/mixin-wiki`) — nenhuma
  nova aquisição de rede foi feita; o `remote` foi em seguida apontado para
  a URL real de upstream para citação correta. Um repositório bare não tem
  working tree, então a restrição de nome de arquivo do NTFS simplesmente
  não se aplica a ele — por isso serve como referência de integridade mesmo
  para o conteúdo que o checkout normal não consegue expor em disco.
- Como atualizar: `git --git-dir=_reference/docs/mixin-wiki.mirror.git fetch origin` (rede necessária; não feito nesta tarefa).
- Como verificar: `git --git-dir=_reference/docs/mixin-wiki.mirror.git rev-parse HEAD`
  deve ser `b2a73a7afcdc979edb0c9df2adcdf16c6232c0c5`;
  `git --git-dir=_reference/docs/mixin-wiki.mirror.git cat-file -p 4b966a7bc1e6b66970167c8ec171f8191a91497a`
  deve imprimir 425 linhas (a página completa).
- Observações: `better-beta-program/tools/audit-reference-corpus.ps1` já
  detecta este mirror separadamente e o reporta como referência de
  integridade emparelhada ao checkout de trabalho.

### Working checkout (cópia de conveniência para consulta — limitada pelo NTFS)

- Tipo: wiki (checkout normal, com working tree)
- Remote: `https://github.com/SpongePowered/Mixin.wiki.git`
- Ref: `master`
- Commit: `b2a73a7afcdc979edb0c9df2adcdf16c6232c0c5` (2023-05-31)
- Caminho local: `_reference/docs/mixin-wiki`
- Licença: não declarada explicitamente; leitura apenas, não redistribuir.
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** para as 18 páginas presentes
  em disco; **não é** a referência de integridade (ver mirror acima) — se
  este checkout e o mirror algum dia divergirem, o mirror vence.
- Autoridade para: leitura rápida/grep das 18 páginas materializadas.
- Não usar para: concluir que a wiki "não tem" a página ausente — ela
  existe (ver mirror e `recovered-pages` abaixo); apenas não pôde ser
  colocada em disco neste checkout.
- Estado: Ativo, **com uma limitação de plataforma permanente e esperada**:
  a página `Flippin'-Mixins,-how-do-they-work?.md` não pôde ser
  materializada no checkout Windows porque o caractere `?` é inválido em
  nomes de arquivo no NTFS — `git status` mostra essa página como excluída
  (`D`) permanentemente; isso é o estado correto e documentado, não uma
  alteração não autorizada. As demais 18 páginas foram checadas com
  sucesso.
- Como atualizar: `git -C _reference/docs/mixin-wiki pull`.
- Como verificar: `git log -1`.

### Página recuperada (exportação sanitizada — não versionada em nenhum repositório Git)

- Tipo: exportação sanitizada de uma única página, para leitura de
  conveniência.
- Caminho local: `_reference/docs/mixin-wiki-recovered-pages/Flippin-Mixins-how-do-they-work.md`,
  com proveniência completa em
  `Flippin-Mixins-how-do-they-work.PROVENANCE.md` no mesmo diretório (nome
  original, commit, blob, SHA-256, URL, licença, procedimento de
  reconstrução).
- Fonte: extraída do mirror bare acima via
  `git --git-dir=_reference/docs/mixin-wiki.mirror.git cat-file -p 4b966a7bc1e6b66970167c8ec171f8191a91497a`
  — blob idêntico ao do checkout/mirror, SHA-256
  `73b99ea011a37019064e34da836166df70d53ff222c42ef7aca939ceaa416f1c`.
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO**, mesma classificação das
  demais páginas da wiki.
- Não é versionada por nenhum dos dois repositórios do programa (nem
  `better-beta-program`, nem `minecraft-b1.7.3-harvester`) e não é um novo
  checkout Git — é um arquivo solto ao lado de seu registro de
  proveniência. A documentação versionada registra a proveniência e o
  procedimento de reconstrução, não o conteúdo bruto.
- Observações: se o mirror ou o checkout de trabalho forem perdidos, este
  arquivo isolado não é suficiente para reconstituir a integridade — sempre
  revalidar contra o SHA-256 registrado na proveniência.

## MixinExtras

- Tipo: código-fonte (release exata)
- Projeto: `LlamaLad7/MixinExtras`
- Versão alvo: `0.5.0` (dependência transitiva confirmada em logs de runtime
  do Harvester — ver
  `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`)
- Remote: `https://github.com/LlamaLad7/MixinExtras.git`
- Ref: tag `0.5.0`
- Commit: `73e5b74a55e7de77b084c5a4230eac0c5937c547` (2025-07-27)
- Caminho local: `_reference/platform/mixinextras`
- Licença: MIT
- Aplicabilidade: **APLICÁVEL DIRETAMENTE**
- Autoridade para: `@Local` e demais extensões usadas para capturar
  variáveis locais em pontos de injeção sem herdar campos privados de outro
  mod (relevante para o hook de quebra de bloco — ver ADR 0002).
- Não usar para: nada além da versão `0.5.0`.
- Estado: Ativo
- Como atualizar: adicionar novo clone em nova tag; não sobrescrever este.
- Como verificar: `git rev-parse HEAD`.
- Observações: adicionado por ser dependência transitiva real, mesmo não
  citado explicitamente na lista original de fontes prioritárias.

## Fabric documentation (oficial)

- Tipo: documentação
- Projeto: `FabricMC/fabric-docs`
- Versão alvo: N/A (documentação conceitual, não versionada por release)
- Remote: `https://github.com/FabricMC/fabric-docs.git`
- Ref: `main`
- Commit: N/A — **não adquirido**
- Caminho local: **não adquirido**
- Licença: **CC BY-NC-SA 4.0** (Attribution-NonCommercial-ShareAlike) —
  confirmada lendo o arquivo `LICENSE` do repositório diretamente. A API do
  GitHub reporta a licença como não reconhecida (`NOASSERTION`/"Other").
- Aplicabilidade: **CONCEITUAL APENAS**, e apenas após decisão humana sobre
  a licença.
- Autoridade para: nada ainda — aquisição pausada.
- Não usar para: nada — não adquirido.
- Estado: **PAUSADO** — aguardando decisão humana explícita sobre a
  cláusula `NonCommercial`/`ShareAlike`, conforme a regra de interrupção da
  tarefa (licença desconhecida/incompatível é gatilho de parada). Ver
  `docs/worklog/2026-07-16-technical-reference-corpus.md` para a análise
  completa.
- Como atualizar: N/A até a decisão.
- Como verificar: N/A.
- Observações: **alerta explícito do projeto, independente da decisão de
  licença**: a documentação moderna do Fabric descreve o Minecraft moderno,
  inclusive a arquitetura de servidor integrado (introduzida na Java Edition
  1.3.1). Ela não pode ser extrapolada diretamente para o Beta 1.7.3 — este
  é exatamente o erro identificado e corrigido na ADR 0002 (ver
  `docs/decisions/0002-block-break-hook-selection.md`, Revisão 2).

## Gradle 8.12.1 (documentação — referenciada, não clonada)

- Tipo: documentação web (não clonável de forma proporcional)
- Projeto: Gradle
- Versão alvo: `8.12.1` (Wrapper do projeto)
- Remote: N/A — `gradle/gradle` é um monorepo completo do motor de build
  (centenas de MB), desproporcional para a necessidade de apenas consultar
  documentação de uso.
- Ref: N/A
- Commit: N/A
- Caminho local: não clonado
- Licença: Apache-2.0 (código); documentação majoritariamente CC-BY-4.0
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO**
- Autoridade para: Wrapper, Kotlin DSL, dependencies/configurations, Java
  toolchains, reprodutibilidade, dependency locking, tasks de teste,
  desenvolvimento de plugins — sempre na versão exata `8.12.1`.
- Não usar para: páginas de versões futuras do Gradle sem verificar
  compatibilidade.
- Estado: Referenciado por URL, não clonado (decisão de escopo registrada no
  worklog da aquisição).
- Como atualizar: N/A (são páginas web).
- Como verificar: acessar
  `https://docs.gradle.org/8.12.1/userguide/userguide.html` e confirmar que
  o número de versão no topo da página é `8.12.1`.
- Observações: registrar cada página consultada com URL, data de acesso,
  finalidade, e resumo próprio, conforme
  `docs/sources/TECHNICAL_RESEARCH_PROTOCOL.md` — nunca copiar a página
  integralmente.

## MultiMC wiki

- Tipo: wiki
- Projeto: `MultiMC/MultiMC5`
- Versão alvo: N/A
- Remote: `https://github.com/MultiMC/MultiMC5.wiki.git`
- Ref: `master`
- Commit: `9d9d3814dcdaf2ad0d3d648263068b3f873363a4` (2026-04-07)
- Caminho local: `_reference/docs/multimc-wiki`
- Licença: não declarada explicitamente; leitura apenas.
- Aplicabilidade: **APLICÁVEL COM VALIDAÇÃO** — documentação operacional do
  launcher, não do comportamento do jogo.
- Autoridade para: instâncias, override de Java, Loader mods, logs,
  exportação/cópia de instância, diretórios, configuração global vs.
  por-instância.
- Não usar para: comportamento do jogo (Beta 1.7.3) em si.
- Estado: Ativo
- Como atualizar: `git -C _reference/docs/multimc-wiki pull`.
- Como verificar: `git log -1`.
- Observações: esta aquisição e as evidências relacionadas foram
  produzidas com MultiMC, que permanece o ambiente oficial atual do
  Better Beta Program. Prism Launcher não foi utilizado nesta aquisição e
  não está qualificado por este registro; ele permanece apenas uma
  possível alternativa opcional para validação futura (ver
  `docs/decisions/0003-module-autonomy-and-optional-companion.md`).

## Fontes mapeadas locais do Minecraft (não geradas nesta tarefa)

- Tipo: fontes geradas localmente pelo toolchain (Loom)
- Versão alvo: Minecraft Beta 1.7.3, mapeado por `b1.7.3+e1fe071`
- Caminho local: `_reference/local-generated/minecraft-sources` (vazio —
  scaffolding apenas)
- Licença: material da Mojang — nunca redistribuível; permanece fora de
  qualquer repositório Git, inclusive fora de `_reference` como Git
  (a própria pasta `local-generated` nunca é versionada).
- Aplicabilidade: **APLICÁVEL DIRETAMENTE quando gerado**, estritamente
  local
- Autoridade para: nomes reais de classe/método mapeados, quando gerados.
- Não usar para: nada até serem gerados — esta tarefa não executou nenhum
  build/geração (é tarefa de pesquisa/catalogação, não de build).
- Estado: Scaffolding criado; conteúdo não gerado nesta tarefa.
- Como gerar: rodar a task de geração de fontes do Loom (ex.: `genSources`)
  a partir do repositório do Harvester; nunca copiar o resultado para dentro
  de `better-beta-program` ou `minecraft-b1.7.3-harvester`.
- Como verificar: script de auditoria
  (`better-beta-program/tools/audit-reference-corpus.ps1`) localiza e
  imprime caminhos de fontes já geradas por builds anteriores, sem copiar
  conteúdo.
- Observações: ver `docs/sources/TECHNICAL_RESEARCH_PROTOCOL.md` passo 7.
