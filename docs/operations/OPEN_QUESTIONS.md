# Open Questions — Better Beta Program

Registro de pendências conceituais, decisões arquiteturais ou legais para o
programa.

## Consolidação de 2026-07-17 — nenhuma questão conceitual permanece aberta

Todas as questões abaixo (`Q0001`–`Q0012`) foram decididas diretamente pelo
proprietário do projeto (Samuel Aguiar). Esta consolidação registra o texto
final de cada decisão, preservando integralmente o histórico, o contexto,
e a evidência que motivou cada questão — nada foi apagado.

**Regra epistemológica aplicada nesta consolidação**: o campo `Estado`
abaixo representa o estado de uma **decisão de produto** (`DECIDED`), não a
classificação de uma **evidência empírica**. `PROVEN`/`PROVEN_WITHIN_SCOPE`
continuam pertencendo exclusivamente às claims e experimentos do
`docs/knowledge/` ledger — uma decisão do proprietário não se torna
"provada" por ter sido tomada, e uma claim não se torna "decidida" por
existir. Onde uma questão já tratava um **fato** de comportamento legado
como `PROVEN` (Q0002, Q0003), esse fato permanece citado como evidência de
apoio à decisão, mas o campo `Estado` da questão em si usa `DECIDED`.

| Questão | Estado | Decisão resumida |
| --- | --- | --- |
| `Q0001` | `DECIDED` | `0BSD` para código novo; gate `RELEASE_BLOCKED` satisfeito e Harvester `1.0.0` publicado em 2026-07-24 — ver consolidação de 2026-07-24 abaixo |
| `Q0002` | `DECIDED` | o limite (`maxChain`) inclui o bloco original |
| `Q0003` | `DECIDED` | grupo semântico único `c:logs` |
| `Q0004` | `DECIDED` | paridade exata de ordem com o flood fill do legado |
| `Q0005` | `DECIDED` | grupo semântico `c:ores/redstone` |
| `Q0006` | `DECIDED` | grupo semântico `c:ores/lapis`, sem tratamento especial |
| `Q0007` | `DECIDED` | uma operação de desgaste vanilla-equivalente por bloco adicional |
| `Q0008` | `DECIDED` | multiplayer opt-in por servidor, padrão desativado, servidor autoritativo |
| `Q0009` | `SUPERSEDED` | substituída pela consolidação de drops na origem, implementada e publicada em `1.0.0` — ver consolidação de 2026-07-24 abaixo |
| `Q0010` | `DECIDED` | `BlockTags.LOGS` (já implementado e testado em runtime) |
| `Q0011` | `DECIDED` | `LegacyTwentySixNeighborhood` como padrão (já implementado e testado em runtime) |
| `Q0012` | `DECIDED` (nova) | grupos de minério por `c:ores/<material>`, com fallback conservador |

**Nenhuma questão conceitual permanece aberta.** Os itens pendentes
listados em cada seção abaixo (auditoria de licença, implementação de
networking/configuração/GUI, testes de runtime adicionais, servidor
dedicado) são **gates de implementação, auditoria, integração, ou
validação experimental** — não decisões de produto em aberto.

---

## Consolidação de 2026-07-24 — `Q0001` encerrada pela publicação de `v1.0.0`; `Q0009` substituída pela consolidação de drops

Esta consolidação não reabre nem altera o texto histórico das seções
`Q0001`/`Q0009` abaixo — preservado integralmente como registro do
raciocínio original. Registra apenas o desfecho operacional de cada gate.

**`Q0001` — encerrada.** O gate `RELEASE_BLOCKED` descrito na seção
original está satisfeito pela combinação de: auditoria técnica de todo o
histórico Git do repositório moderno (autoria única confirmada em todos
os commits; nenhum marcador de decompilador, ofuscação MCP, ou copyright
Mojang encontrado; nenhum asset Mojang presente); autorização explícita
do proprietário (Samuel Aguiar), registrada em
`minecraft-b1.7.3-harvester/docs/decisions/0004-ownership-and-0bsd-authorization.md`;
aplicação da licença `0BSD` ao código próprio (`LICENSE`,
`fabric.mod.json`, `README.md`, `LICENSES/README.md` — commit
`release: prepare Harvester 1.0.0`); e publicação da release
`v1.0.0` (tag e GitHub Release, commit final de `main`
`932a6bfb7141a74fe70ad83461285e0310bf2a8c`). Esta auditoria é um
inventário técnico, não uma certificação jurídica absoluta — dependências
continuam sob suas próprias licenças (`docs/LICENSE_AUDIT.md`).

**`Q0009` — `SUPERSEDED`.** A decisão original abaixo (drops individuais,
sem consolidação, para preservar compatibilidade com mods) foi substituída
pela implementação de consolidação de drops entregue e publicada em
`1.0.0`: o cálculo vanilla de drop por bloco é preservado inalterado;
apenas uma captura estreita (por operação, não global) intercepta as
entidades de item já calculadas pela vanilla; a fusão respeita
compatibilidade de stack (mesmo item/dados) e o limite normal de tamanho
de stack, nunca inventando um teto maior; os drops surgem no bloco de
origem que o jogador quebrou por mão; a limpeza do estado de captura
ocorre em `finally`, garantindo remoção mesmo sob exceção; o comportamento
final foi aprovado no gate de runtime manual (10/10, singleplayer e
multiplayer, servidor autoritativo) desta mesma release. A autoridade do
mundo sobre quebra e drops (servidor em multiplayer, processo local em
singleplayer) descrita na seção original **não é alterada** — apenas
*onde* os drops já calculados pela vanilla surgem passou a ser
consolidado, nunca recalculado pelo Harvester.

---

## Questão Q0001: Licença definitiva do Harvester 2.x

- **Identificador**: `Q0001`
- **Pergunta**: Qual é a licença definitiva aplicada ao repositório público de `minecraft-b1.7.3-harvester`?
- **Contexto** (histórico, preservado): O mod Harvester 2.x foi reiniciado do zero em uma linhagem Git limpa (clean-room) para conter e isolar material proprietário e base-edits do ModLoader legado (preservado em bundle privado). O repositório moderno usa `LicenseRef-Harvester-Audit-Pending` em metadata, pendente de auditoria de autoria completa.
- **Evidência Disponível**:
  - [HARVESTER_AUDIT.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/research/HARVESTER_AUDIT.md)
  - [LEGACY_CONTAINMENT.md](file:///C:/Users/Samuel/Software/minecraft_modding/minecraft-b1.7.3-harvester/docs/LEGACY_CONTAINMENT.md)
  - [LICENSE_AUDIT.md](file:///C:/Users/Samuel/Software/minecraft_modding/minecraft-b1.7.3-harvester/docs/LICENSE_AUDIT.md) — confirma que o placeholder `LicenseRef-Harvester-Audit-Pending` ainda está em uso e que nenhum arquivo `LICENSE` foi criado.
- **Alternativas consideradas** (histórico): Alternativa A (`0BSD`, alinhada ao Better Beta) — **adotada**; Alternativa B (`MIT`/`Apache-2.0`) — não adotada.
- **Quem decidiu**: Samuel Aguiar (proprietário do repositório).
- **Estado**: `DECIDED — 0BSD selecionada para todo o código novo e clean-room do Harvester 2.x.`

  **Justificativa**:
  - alinhamento com o Better Beta Program;
  - licença permissiva e simples;
  - ausência de obrigação de atribuição para o código novo;
  - adequação a um mod de interoperabilidade e qualidade de vida;
  - dependências continuam sob suas próprias licenças (StationAPI MIT,
    Fabric Loader Apache-2.0, Biny mappings CC0-1.0 — ver
    `docs/LICENSE_AUDIT.md`).

  **Bloqueio operacional separado** (não é uma questão conceitual em
  aberto — é um gate de auditoria):

  `RELEASE_BLOCKED` — a publicação permanece bloqueada até:
  - conclusão formal da auditoria de proveniência;
  - confirmação de que nenhum código proprietário ou decompilado foi
    incorporado;
  - confirmação da autoria do código novo;
  - verificação de assets e materiais de terceiros;
  - criação do arquivo `LICENSE` no repositório moderno.

  **Nenhuma dessas condições está confirmada como satisfeita nesta
  consolidação.** `docs/LICENSE_AUDIT.md` continua usando
  `LicenseRef-Harvester-Audit-Pending`; nenhum arquivo `LICENSE` existe no
  repositório moderno. Esta tarefa é exclusivamente documental: não declara
  a auditoria concluída e não cria o arquivo `LICENSE`.

---

## Questão Q0002: O limite de cadeia (`maxChain`) inclui o bloco original?

- **Identificador**: `Q0002`
- **Pergunta**: Para o hook de quebra de bloco do Harvester 2.x, o limite
  configurável (8/16/32/64/100) deve contar o bloco quebrado pela mão do
  jogador, ou apenas os blocos adicionais da cadeia?
- **Contexto** (histórico, preservado): `PARITY_SPEC.md` continha uma frase
  descrevendo o limite como "bounds the amount of **additional** work"
  (sugerindo que só conta os extras), enquanto o código legado
  (`mod_Harvester.java`) comprova o oposto: `int broken = 1; // the block
  vanilla already broke counts toward the limit`. Essa frase é corrigida
  por esta consolidação — ver seção `PARITY_SPEC.md` abaixo.
- **Evidência preservada** (fato de comportamento legado, `PROVEN` por
  leitura direta de código — distinto do `Estado: DECIDED` desta questão,
  que é sobre a decisão de produto do 2.x, não sobre o fato legado em si):
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (linha
    `int broken = 1`, uso apenas como evidência de comportamento, não como
    código-fonte do port).
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — Alternativa A adotada: o limite inclui o bloco originalmente quebrado pelo jogador.`

  **Contrato**:
  - `maxChain` representa o total máximo de blocos da operação;
  - o bloco vanilla inicial ocupa uma unidade;
  - `maxChain = 64` permite no máximo: 1 bloco original + 63 blocos
    adicionais.

  **Justificativa**:
  - paridade comprovada com o legado (`broken = 1`);
  - contrato já utilizado pelo núcleo atual (`core.HarvestRequest`/
    `HarvestPlan`, onde `totalIncluded()` inclui a origem e
    `additionalCandidateCount()` é derivado subtraindo 1 — ver
    `CLM-0012`);
  - interpretação simples e determinística.

  `PARITY_SPEC.md` foi atualizado nesta consolidação para remover a
  ambiguidade textual ("additional work"), conforme registrado na seção
  correspondente deste mesmo consolidado.

---

## Questão Q0003: Troncos de espécies diferentes encadeiam entre si?

- **Identificador**: `Q0003`
- **Pergunta**: No grupo de madeira, troncos de espécies diferentes devem
  ser tratados como um único grupo encadeável, ou separados por espécie?
- **Contexto** (histórico, preservado): O legado nunca filtra por
  metadata — `HarvesterGroup.contains(int id)` compara apenas o block ID,
  então qualquer variante de metadata do mesmo ID encadeia junto
  (`PROVEN` por leitura direta de código, fato de comportamento legado).
  A StationAPI introduziu, desde então, o sistema de tags `c:logs`
  (`CLM-0015`), que se tornou a base da decisão abaixo.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/HarvesterGroup.java`
  - `docs/knowledge/claims/CLM-0015.md` (existência e cobertura de
    `BlockTags.LOGS`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — todos os blocos pertencentes a BlockTags.LOGS / c:logs integram o mesmo grupo encadeável.`

  **Regra semântica**: `state.isIn(BlockTags.LOGS)`.

  **Consequências deliberadamente aceitas**:
  - espécies vanilla diferentes podem encadear;
  - metadata diferente não separa espécies;
  - troncos com IDs registrados diferentes podem encadear;
  - troncos adicionados por outros mods podem encadear quando
    corretamente incluídos em `c:logs`;
  - o mod de origem não separa os membros do grupo.

  **Não usar como regra de produção**: literal `17`; somente
  `Block.LOG.id`; igualdade de raw ID; igualdade de metadata.

  **Compatibilidade**: mods de madeira que registrarem seus troncos em
  `c:logs` são reconhecidos automaticamente; blocos não registrados na
  tag não são reconhecidos automaticamente; uma API ou configuração de
  compatibilidade explícita poderá ser adicionada futuramente para mods
  que não seguem a convenção — **não implementada nesta versão inicial**,
  assim como um modo "mesma espécie apenas" não é implementado.

  **Implementação já existente**: `SingleplayerHarvestDiscoveryAdapter`
  classifica origem e vizinhos via `BlockState.isIn(BlockTags.LOGS)`
  (ver `Q0010`, `CLM-0015`, `CLM-0019`).

---

## Questão Q0004: Ordem determinística do flood fill precisa replicar o legado?

- **Identificador**: `Q0004`
- **Pergunta**: A ordem de visitação da busca 26-conectada (BFS) precisa
  ser bit-a-bit idêntica à ordem do legado, ou apenas "alguma ordem
  determinística" é suficiente?
- **Contexto** (histórico, preservado): O legado é determinístico dado um
  estado de mundo fixo (fila `LinkedList` FIFO, laço triplo `dx,dy,dz` de
  -1 a 1, excluindo apenas a origem, `mod_Harvester.java`, método
  `chainBreak`). Isso importa porque, quando o limite corta a busca no
  meio, a ordem decide quais blocos ficam de fora.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java`
    (método `chainBreak`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — a ordem da busca deve reproduzir exatamente a ordem determinística do legado.`

  **Contrato**: BFS iterativa; fila FIFO; laço externo `dx`, depois `dy`,
  depois `dz`, valores de -1 até 1; exclusão somente de `(0, 0, 0)`;
  exatamente 26 vizinhos; ordem estável.

  **Justificativa**: paridade; reprodutibilidade; comportamento
  previsível quando o limite corta a cadeia; ausência de benefício
  concreto em inventar uma ordem diferente.

  **Verificação documental (sem alteração de código nesta tarefa)**: a
  implementação já existente de `LegacyTwentySixNeighborhood`
  (`minecraft-b1.7.3-harvester/src/main/java/io/github/sfaguiar/harvester/core/LegacyTwentySixNeighborhood.java`)
  já usa exatamente esta estrutura de laços — `dx` externo, `dy` meio,
  `dz` interno, cada um de -1 a 1, com um único `continue` para
  `dx == 0 && dy == 0 && dz == 0` — confirmado por leitura direta do
  código-fonte nesta consolidação. `ConnectedBlockFinder` usa uma fila
  (`ArrayDeque` como `Deque`, operado em modo FIFO via `addLast`/
  `removeFirst`) — iterativa, nunca recursiva. A determinação de que
  **a estrutura de laços já corresponde ao contrato exigido** é uma
  verificação documental desta consolidação, não uma nova claim empírica
  nem um novo teste automatizado; o teste de unidade já existente
  (`NeighborhoodPolicyTest.legacyTwentySixNeighborhood_orderIsDeterministicAcrossRepeatedCalls`)
  prova apenas que a ordem é **repetível** entre chamadas, não que ela
  segue especificamente a nesting `dx→dy→dz` — essa correspondência
  exata foi confirmada por leitura de código nesta tarefa, não por um
  teste dedicado a comparar bit-a-bit contra o legado.

---

## Questão Q0005: Tratamento das variantes de redstone (aceso/apagado)

- **Identificador**: `Q0005`
- **Pergunta**: Como o grupo de redstone deve ser expresso na arquitetura
  StationAPI?
- **Contexto** (histórico, preservado): O legado usa dois block IDs no
  mesmo grupo: `Block.oreRedstone.blockID` e
  `Block.oreRedstoneGlowing.blockID`.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java`
    (array `GROUPS`, entrada "Redstone")
  - Verificação direta nesta consolidação:
    `_reference/platform/stationapi-release/station-blocks-v0/src/main/java/net/modificationstation/stationapi/api/registry/tag/BlockTags.java:61`
    — `REDSTONE_ORES = of("c:ores/redstone")` existe como constante real
    da StationAPI `2.0.0-alpha.6.2`.
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — usar o grupo semântico BlockTags.REDSTONE_ORES / c:ores/redstone.`

  A decisão não exige escolher entre "dois IDs" e "um único `BlockState`"
  — a representação interna da StationAPI deve ser preservada como está.

  **Pertencem ao mesmo grupo**: minério de redstone apagado; minério de
  redstone aceso; minérios de redstone de outros mods incluídos em
  `c:ores/redstone`.

  O Harvester deve verificar pertencimento ao grupo semântico (via tag),
  não igualdade de ID.

  **Não implementado nesta tarefa** (consolidação documental apenas) —
  gate de implementação futura, não decisão em aberto.

---

## Questão Q0006: Tratamento de ID/metadata do lápis-lazúli

- **Identificador**: `Q0006`
- **Pergunta**: Existe algum tratamento especial de ID/metadata necessário
  para o minério de lápis-lazúli?
- **Contexto** (histórico, preservado): O legado usa
  `Block.oreLapis.blockID` sem nenhuma filtragem de metadata — mesmo
  padrão dos outros minérios de ID único. Nenhuma evidência de caso
  especial foi encontrada em nenhuma auditoria desta série de tarefas.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java`
    (array `GROUPS`, entrada "Lapis")
  - Verificação direta nesta consolidação:
    `_reference/platform/stationapi-release/station-blocks-v0/src/main/java/net/modificationstation/stationapi/api/registry/tag/BlockTags.java:60`
    — `LAPIS_ORES = of("c:ores/lapis")` existe como constante real da
    StationAPI `2.0.0-alpha.6.2`.
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — não existe tratamento especial para lápis-lazúli; usar BlockTags.LAPIS_ORES / c:ores/lapis.`

  **Consequências**: o minério vanilla é tratado como qualquer outro
  grupo específico; minérios de lápis adicionados por mods podem
  participar quando incluídos em `c:ores/lapis`; não usar metadata
  especial; não manter lista manual de IDs.

  **Não implementado nesta tarefa** (consolidação documental apenas).

---

## Questão Q0007: Custo exato de durabilidade por bloco

- **Identificador**: `Q0007`
- **Pergunta**: O custo de durabilidade por bloco extra deve ser
  exatamente a mesma chamada que a vanilla faz por bloco, e como isso
  interage com "Unbreaking"?
- **Contexto** (histórico, preservado): O legado aplica exatamente uma
  chamada `ItemStack.onDestroyBlock` por bloco extra. A parte sobre
  Unbreaking já estava fechada como `NOT_APPLICABLE` (Beta 1.7.3
  antecede encantamentos por completo) antes desta consolidação —
  permanece assim.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java`
    (bloco `if(costDurability) { held.onDestroyBlock(...); ... }`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — uma operação de desgaste vanilla-equivalente por bloco adicional efetivamente quebrado.`

  **Contrato**:
  - uma tentativa normal de desgaste por bloco adicional quebrado;
  - nenhuma cobrança adicional pelo bloco original além da vanilla;
  - nenhum desgaste para um bloco que: desapareceu antes da execução;
    deixou de pertencer ao grupo; foi recusado; não pôde ser quebrado;
    ou falhou durante a operação;
  - interrupção imediata da cadeia quando a ferramenta quebra;
  - nenhum multiplicador próprio do Harvester;
  - nenhuma alteração manual e direta do valor de dano;
  - nenhuma chamada duplicada de durabilidade.

  **Compatibilidade com ferramentas de outros mods**: não restringir por
  classes concretas como `AxeItem` ou `PickaxeItem`; reutilizar o
  caminho normal de quebra; permitir que hooks de ferramenta, jogador,
  bloco e StationAPI sejam executados; não assumir que somente
  ferramentas vanilla podem participar.

  **Unbreaking**: `NOT_APPLICABLE` para Beta 1.7.3 vanilla (mantido).
  Caso outro mod introduza mecânica equivalente, a reutilização do fluxo
  normal deve permitir que o próprio mod trate essa mecânica.

  **Não implementado nesta tarefa** (consolidação documental apenas).

---

## Questão Q0008: Ativação e autoridade em multiplayer

- **Identificador**: `Q0008`
- **Pergunta**: Como o servidor autoritativo deve saber que o jogador está
  segurando a tecla de ativação, dado que o estado da tecla é
  inerentemente local ao cliente — e qual é a política completa de
  ativação, opt-in, e segurança em multiplayer?
- **Contexto** (histórico, preservado): O legado nunca precisou resolver
  isso (singleplayer apenas). A ADR 0002 (Revisão 2 em diante) já propunha
  usar `PacketHelper.send(...)` como canal de transporte. Esta
  consolidação registra a **política completa** confirmada pelo
  proprietário, incluindo liberdade do jogador, padrão seguro, aviso
  obrigatório, autoridade do servidor, networking, validação/rate-limit,
  e segurança/privacidade — texto completo mantido também em
  `better-beta-program/docs/decisions/0002-block-break-hook-selection.md`,
  que é o registro oficial do hook e da autoridade cliente/servidor.
- **Evidência Disponível**:
  - [2026-07-16-block-break-hook-research.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-block-break-hook-research.md)
  - [2026-07-16-block-break-hook-research-revision.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md)
  - [0002-block-break-hook-selection.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/decisions/0002-block-break-hook-selection.md)
  - `_reference/stationapi/station-networking-v0/.../api/network/packet/PacketHelper.java`
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — opt-in por servidor, default false, aviso explícito, pacote de transição booleano e servidor autoritativo.`

  Texto completo da política (idêntico ao registrado na ADR 0002, seção
  "Multiplayer activation policy (Q0008)"):

  **Liberdade do jogador**: o jogador pode ativar o Harvester em
  multiplayer, desativá-lo a qualquer momento, e usar configurações
  diferentes em servidores diferentes. A preferência é armazenada por
  servidor (`multiplayerHarvesterEnabled`), não como permissão global
  única. Cada servidor novo começa com `false`; ativar em um servidor não
  ativa automaticamente em outro; a configuração multiplayer não altera o
  comportamento singleplayer.

  **Padrão seguro**: desativado por padrão em multiplayer. Ao entrar em
  um servidor pela primeira vez, a funcionalidade permanece desativada;
  pressionar a tecla de ativação não inicia colheita; nenhum pacote de
  ativação positiva é enviado enquanto a preferência multiplayer estiver
  desativada. O estado transitório da tecla sempre começa como `false`
  em cada nova conexão.

  **Aviso obrigatório**, exibido na primeira tentativa de ativar o
  Harvester em cada servidor, com o texto mínimo:

  > "Harvester em multiplayer vem desativado por padrão.
  >
  > Ativar este recurso não garante que ele funcionará neste servidor. O
  > servidor pode não possuir suporte, pode bloquear o recurso ou pode
  > ter regras que proíbam seu uso.
  >
  > Antes de ativar, verifique as regras do servidor e consulte a
  > administração.
  >
  > Deseja ativar o Harvester para este servidor?"

  Opções: "Ativar neste servidor"; "Manter desativado". O aviso também
  permanece acessível na descrição da configuração, em tooltip, ou em
  uma seção de ajuda futura. Não usar linguagem que afirme que o recurso
  sempre funcionará; não sugerir que a ativação do cliente substitui
  autorização do servidor.

  **Autoridade do servidor**: a ativação efetiva exige simultaneamente:

  ```text
  effectiveActive =
      playerOptIn
      AND keyHeld
      AND serverAllows
      AND serverValidationPasses
  ```

  O servidor pode permitir, negar, ignorar, desabilitar globalmente, ou
  aplicar permissões próprias. A escolha do jogador não pode obrigar o
  servidor a executar a mecânica. Para servidor dedicado, uma
  configuração administrativa `allowHarvester` (padrão `false`) será
  adotada futuramente: instalar o mod no servidor não ativa
  automaticamente a mecânica; a administração precisa autorizá-la
  conscientemente; quando o servidor autorizar, cada jogador continua
  livre para manter sua própria preferência desativada.

  **Networking**: pacote próprio via `PacketHelper.send(...)`, payload
  mínimo `active: boolean`, enviado somente quando o estado efetivo local
  mudar (`false→true` ou `true→false`). Não enviar a cada tick,
  coordenadas, origem da cadeia, lista de blocos, limite, ferramenta, ou
  grupo calculado pelo cliente. O servidor recalcula: origem, grupo,
  vizinhança, limite, ferramenta, blocos existentes, e a possibilidade
  real de quebra.

  **Validação e rate limit**: o servidor identifica o jogador pela
  conexão (nunca aceita identidade dentro do payload); armazena estado
  separadamente por jogador; ignora mensagens que repetem o estado já
  armazenado; aceita no máximo 4 transições de estado por segundo por
  jogador, ignorando o excedente (registrado apenas em nível DEBUG ou
  equivalente, sem desconexão automática por simples repetição); limpa o
  estado no logout/encerramento de conexão; reinicializa como `false` no
  login, no respawn, e em troca relevante de mundo/dimensão; força
  `false` quando a preferência do cliente ou a política do servidor
  estiver desativada. Ao descobrir que o servidor não suporta ou não
  permite o recurso, o cliente pode mostrar uma única mensagem
  informativa por conexão ("Este servidor não oferece suporte ou não
  permite o Harvester em multiplayer."), nunca repetida a cada tecla ou
  tick.

  **Segurança e privacidade**: o pacote não informa lista de mods,
  configuração completa, histórico de servidores, coordenadas
  arbitrárias, inventário, ou qualquer dado não necessário — somente o
  estado booleano de ativação é transmitido.

  **Não implementado nesta tarefa** (consolidação documental apenas) —
  nenhuma configuração, GUI, ou networking foi criada. Ver
  `better-beta-program/docs/decisions/0002-block-break-hook-selection.md`
  para o mesmo texto, registrado ali como o documento arquitetural oficial
  do hook e da autoridade cliente/servidor.

---

## Questão Q0009: Posição exata e ownership dos drops no servidor

- **Identificador**: `Q0009`
- **Pergunta**: Em uma arquitetura cliente/servidor real, qual lado é
  responsável por instanciar as entidades de drop, e como preservar
  compatibilidade com minérios/madeiras/drops de outros mods?
- **Contexto** (histórico, preservado): O legado spawna drops diretamente
  no mesmo processo e ativamente **desativa** o spawn de drops em
  multiplayer (`if(world.multiplayerWorld) return;`) — nunca resolveu
  este problema, apenas o evitou.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java`
    (método `spawnDrops`, guarda `world.multiplayerWorld`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — a autoridade que possui o mundo é exclusivamente responsável pela quebra e pelos drops.`

  Em singleplayer: o processo local responsável pelo mundo executa a
  operação. Em multiplayer: somente o servidor executa a quebra e
  instancia drops; os clientes recebem a sincronização normal; o cliente
  nunca cria entidades de item como consequência da cadeia.

  **Para a v1.0**: não consolidar drops manualmente; não agregar stacks
  antes de executar hooks; não calcular drops no Harvester; não chamar
  diretamente spawn de item como substituto da quebra normal. Cada bloco
  adicional passa individualmente pelo fluxo normal de quebra, para
  preservar compatibilidade com minérios/madeiras de mods, drops
  customizados, quantidades aleatórias, experiência, ferramentas
  mínimas, eventos, proteções de terreno, alterações de `BlockState`,
  mecânicas semelhantes a Fortune, e máquinas/automações de terceiros.

  Consolidação de entidades de item poderá ser estudada futuramente como
  otimização separada, nunca como requisito da primeira versão
  funcional.

  **Nota de correção**: esta decisão substitui a antiga linguagem
  "consolidated drops" ainda presente em `PARITY_SPEC.md`
  (seção "Drops and durability") — corrigida nesta consolidação para
  refletir drops individuais, não consolidados.

---

## Questão Q0010: Classificação semântica de troncos — literal de ID vs. `BlockTags.LOGS`

- **Identificador**: `Q0010`
- **Pergunta**: O Harvester 2.x deve classificar um bloco como "tronco"
  usando `BlockTags.LOGS`, ou usando um ID literal/constante mapeada?
- **Contexto** (histórico, preservado): uma tarefa anterior introduziu um
  literal numérico (`17`) como placeholder diagnóstico, marcado
  explicitamente como não-produção. Uma consolidação posterior confirmou
  a existência de `Block.LOG`/`Block.LOG.id` (`CLM-0014`) e de
  `BlockTags.LOGS` (`CLM-0015`).
- **Evidência Disponível**:
  - `better-beta-program/docs/knowledge/claims/CLM-0014.md`
  - `better-beta-program/docs/knowledge/claims/CLM-0015.md`
  - `better-beta-program/docs/knowledge/claims/CLM-0016.md` (limitação:
    tags não distinguem por metadata — issue `StationAPI#234`, aberta)
  - `better-beta-program/docs/knowledge/claims/CLM-0019.md` (integração
    completa testada em runtime real, `PROVEN_WITHIN_SCOPE`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — BlockTags.LOGS adotada e implementada.`

  O proprietário instruiu diretamente a substituição do literal `17` por
  `capturedState.isIn(BlockTags.LOGS)` como regra de classificação de
  produção no adaptador (origem e vizinhos), mantendo o ID cru apenas
  como metadado de diagnóstico em logs.

  **Já implementado e testado em runtime real**: em
  `SingleplayerHarvestDiscoveryAdapter.discoverForCompletedBreak`,
  exercitado em `EXP-0004`/`CLM-0019` (`PROVEN_WITHIN_SCOPE`). Nenhum
  trecho de código ou documentação ativa deste projeto afirma mais o
  literal `17`, `Block.LOG.id`, ou "ausência de implementação"/"ausência
  de teste runtime do caminho por tag" como estado atual — essa
  correção já havia sido feita na consolidação anterior e é reafirmada
  aqui.

  **Limitações reais preservadas**: tags não distinguem metadata
  (`CLM-0016`, issue `StationAPI#234`, aberta); mods precisam participar
  de `c:logs` para compatibilidade automática (ver `Q0003`).

---

## Questão Q0011: Política de vizinhança — seis vizinhos ortogonais vs. 26 vizinhos

- **Identificador**: `Q0011`
- **Pergunta**: O núcleo de descoberta de blocos conectados do Harvester
  2.x deve usar conectividade de seis vizinhos ortogonais ou
  conectividade de 26 vizinhos (paridade com o legado)?
- **Contexto** (histórico, preservado): O código legado comprovadamente
  usa 26 vizinhos (`mod_Harvester.java`, método `chainBreak`). Uma tarefa
  implementou, como primeira fatia deliberadamente restrita, apenas seis
  vizinhos ortogonais (`CLM-0012`), documentando explicitamente que isso
  não era uma alegação de paridade.
- **Evidência Disponível**:
  - `better-beta-program/docs/knowledge/claims/CLM-0012.md`
  - `minecraft-b1.7.3-harvester/docs/PARITY_SPEC.md`, seção "Chain
    behavior"
  - `better-beta-program/docs/knowledge/claims/CLM-0020.md` (validação em
    runtime real da política padrão, `PROVEN_WITHIN_SCOPE`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — LegacyTwentySixNeighborhood é a política padrão.`

  `OrthogonalSixNeighborhood` permanece implementada e testada; possível
  configuração futura para alterná-la em runtime **não implementada
  ainda**. Trade-off aceito: árvores próximas cujos troncos se conectem
  diagonalmente podem formar uma única estrutura descoberta.

  **Já implementado e testado em runtime real**: `LegacyTwentySixNeighborhood`
  é selecionada por `client/DefaultHarvestNeighborhoodPolicy.INSTANCE`,
  usada por `SingleplayerHarvestDiscoveryAdapter`. Conexão por face, por
  aresta, por vértice, e estrutura 2x2 confirmadas em runtime real
  (`EXP-0005`/`CLM-0020`, `PROVEN_WITHIN_SCOPE`), além de cobertura de
  unidade completa (`NeighborhoodPolicyTest`,
  `DefaultHarvestNeighborhoodPolicyTest`). Nenhum trecho de documentação
  ativa afirma mais que "nenhuma política foi implementada", "o código
  permanece fixo em seis vizinhos", "`NeighborhoodPolicy` não existe", ou
  "Alternativa C ainda não foi implementada" como estado atual.

  **A decisão de produto está fechada.** Testes pendentes (ex.:
  `limitReached=true` sob esta política em runtime real; comportamento
  em multiplayer/servidor dedicado) validam a implementação já decidida —
  um teste pendente não reabre esta decisão.

---

## Questão Q0012: Formação de grupos semânticos para minérios adicionados por mods

- **Identificador**: `Q0012` (nova nesta consolidação)
- **Pergunta**: Como o Harvester deve decidir que dois minérios
  adicionados por mods pertencem à mesma cadeia sem agrupar
  acidentalmente materiais diferentes?
- **Contexto**: mods de terceiros podem adicionar variantes de minério
  (ex.: minério de cobre normal e em ardósia) que devem encadear entre
  si, mas nunca com um material diferente apenas por ambos serem
  "minério". A StationAPI já expõe tanto a tag guarda-chuva `c:ores`
  quanto tags específicas por material (`c:ores/coal`, `c:ores/iron`,
  `c:ores/lapis`, `c:ores/redstone`, etc. — confirmado por leitura direta
  de
  `_reference/platform/stationapi-release/station-blocks-v0/src/main/java/net/modificationstation/stationapi/api/registry/tag/BlockTags.java:55-61`
  nesta consolidação).
- **Evidência Disponível**:
  - `docs/knowledge/claims/CLM-0015.md` (padrão de tags `c:` já
    estabelecido para `c:logs`, mesma convenção)
  - `_reference/platform/stationapi-release/station-blocks-v0/.../BlockTags.java`
    (linhas 55–61: `ORES`, `COAL_ORES`, `DIAMOND_ORES`, `GOLD_ORES`,
    `IRON_ORES`, `LAPIS_ORES`, `REDSTONE_ORES`)
- **Quem decidiu**: Samuel Aguiar.
- **Estado**: `DECIDED — tags específicas c:ores/<material>, com fallback conservador para a mesma identidade registrada.`

  **Regra**:
  1. Obter as tags da origem.
  2. Selecionar tags cujo namespace seja `c`, cujo caminho comece por
     `ores/`, e cujo identificador não seja a tag guarda-chuva exata
     `c:ores`.
  3. O candidato pertence à mesma cadeia quando compartilha ao menos uma
     dessas tags específicas.
  4. Nunca considerar dois blocos equivalentes apenas porque ambos
     pertencem à tag genérica `c:ores`.

  Exemplo proibido: ferro e carvão não podem encadear apenas porque
  ambos são minérios. Exemplo permitido: minério de cobre normal e
  minério de cobre em ardósia podem encadear quando compartilham
  `c:ores/copper` (tag hipotética de um mod que siga a convenção —
  `c:ores/copper`/`c:ores/tin`/`c:ores/silver`/`c:ores/uranium` não
  foram confirmadas na StationAPI pinada em si, que só define os
  materiais vanilla listados acima; a convenção de nomenclatura
  `c:ores/<material>` é o que se generaliza para mods).

  **Fallback para mods mal tagueados**: quando a origem pertencer apenas
  à tag genérica `c:ores`, sem qualquer tag específica
  `c:ores/<material>`: não expandir para todos os demais minérios; usar
  como fallback somente a mesma identidade registrada de bloco; não usar
  raw ID como identidade persistente; não misturar blocos registrados
  diferentes; ignorar metadata por padrão, salvo regra explícita futura.

  **Extensibilidade futura** (não implementada nesta tarefa): API de
  registro de grupos; aliases entre tags; configuração de
  compatibilidade; datapack/tag adicional, quando suportado pela
  plataforma.

  **Não implementado nesta tarefa** (consolidação documental apenas).

---

## Fechamento desta consolidação

Nenhuma questão conceitual permanece aberta. Os itens pendentes
identificados em cada seção (auditoria formal de proveniência e criação
do arquivo `LICENSE` para `Q0001`; implementação de código para
`Q0003`, `Q0005`–`Q0009`, `Q0012`; testes de runtime adicionais para
`Q0010`/`Q0011`; servidor dedicado fora do Loom) são gates de
implementação, auditoria, integração, ou validação experimental — não
decisões de produto em aberto. Nenhum desses gates foi resolvido por
esta tarefa, que é exclusivamente documental.
