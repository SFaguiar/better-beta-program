# Open Questions — Better Beta Program

Registro de pendências conceituais, decisões arquiteturais ou legais em aberto para o programa.

---

## Questão Q0001: Licença definitiva do Harvester 2.x

- **Identificador**: `Q0001`
- **Pergunta**: Qual será a licença definitiva aplicada ao repositório público de `minecraft-b1.7.3-harvester`?
- **Contexto**: O mod Harvester 2.x foi reiniciado do zero em uma linhagem Git limpa (clean-room) para conter e isolar material proprietário e base-edits do ModLoader legado (preservado em bundle privado). O repositório moderno está atualmente sem licença comitada, pendente de auditoria de autoria completa.
- **Impacto**: Impede a publicação de releases oficiais e empacotamento até que a proveniência e o direito de redistribuição estejam juridicamente estabelecidos.
- **Evidência Disponível**:
  - [HARVESTER_AUDIT.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/research/HARVESTER_AUDIT.md)
  - [LEGACY_CONTAINMENT.md](file:///C:/Users/Samuel/Software/minecraft_modding/minecraft-b1.7.3-harvester/docs/LEGACY_CONTAINMENT.md)
- **Alternativas**:
  - **Alternativa A**: Aplicar a licença padrão `0BSD` para todo o código novo (alinhado com o Better Beta).
  - **Alternativa B**: Aplicar outra licença permissiva (ex: `MIT` ou `Apache-2.0`) se exigido para compatibilidade.
- **Quem pode decidir**: Samuel Aguiar (Proprietário do repositório).
- **Condição de Fechamento**: Conclusão da auditoria de autoria e comitação do arquivo `LICENSE` no repositório modernizado.
- **Estado**: `OPEN`

---

## Questão Q0002: O limite de cadeia (`maxChain`) inclui o bloco original?

- **Identificador**: `Q0002`
- **Pergunta**: Para o hook de quebra de bloco do Harvester 2.x, o limite
  configurável (8/16/32/64/100) deve contar o bloco quebrado pela mão do
  jogador, ou apenas os blocos adicionais da cadeia?
- **Contexto**: `PARITY_SPEC.md` afirma que o limite "bounds the amount of
  **additional** work" (sugerindo que só conta os extras), mas o código
  legado (`mod_Harvester.java`) comprova o oposto: `int broken = 1; // the
  block vanilla already broke counts toward the limit`. Há um conflito direto
  entre o texto do spec e o comportamento legado comprovado.
- **Reclassificação de evidência (2026-07-16)**: o **fato** de que o legado
  inclui o bloco original no limite é `PROVEN` (leitura direta de código,
  linha `int broken = 1`), não mais uma hipótese. A **decisão de design**
  para o 2.x — seguir esse comportamento provado ou divergir deliberadamente
  — permanece aberta, mas o padrão recomendado é seguir o legado (`Alternativa
  A`) salvo decisão explícita em contrário.
- **Impacto**: Muda a UX percebida do limite (ex.: "64" significa "63 blocos
  extras" ou "64 blocos no total, incluindo o que você quebrou"). Afeta a
  interpretação da configuração e qualquer teste de paridade futuro.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (linha
    `int broken = 1`, uso apenas como evidência de comportamento, não como
    código-fonte do port).
- **Alternativas**:
  - **Alternativa A (recomendada — `PROVEN` como comportamento legado)**:
    Seguir o legado — o limite inclui o bloco original (`broken` começa em
    1).
  - **Alternativa B**: Divergir intencionalmente — o limite conta só os
    blocos extras, exigindo atualização do texto do spec e comunicação clara
    na UI de configuração futura.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Decisão registrada (mesmo que seja "seguir o
  padrão recomendado, sem objeção") e `PARITY_SPEC.md` atualizado para
  remover a ambiguidade textual, coerente com a decisão.
- **Estado**: `PROVEN — o limite inclui o bloco original` (fato de
  comportamento legado, fechado por leitura direta de código; permanece
  aberta **apenas** a possibilidade de uma divergência deliberada
  — Alternativa B — que ninguém propôs ativamente até agora. Se essa
  divergência não for levantada explicitamente, a Alternativa A é o padrão
  adotado por omissão, não uma decisão silenciosa inventada por este
  documento.)

---

## Questão Q0003: Troncos de espécies diferentes encadeiam entre si?

- **Identificador**: `Q0003`
- **Pergunta**: No grupo de madeira, troncos de espécies diferentes (variantes
  de metadata do mesmo block ID) devem ser tratados como um único grupo
  encadeável, ou separados por espécie?
- **Contexto**: O legado nunca filtra por metadata — `HarvesterGroup.contains(int
  id)` compara apenas o block ID, então qualquer variante de metadata do
  mesmo ID (todas as espécies de tronco na Beta 1.7.3) encadeia junto. A
  StationAPI introduz um sistema de `BlockState`/"flattening" que pode
  expor espécies de forma mais granular do que o block ID cru usado no
  legado.
- **Reclassificação de evidência (2026-07-16)**: `PROVEN` que o legado
  encadeia todas as espécies juntas, confirmado por leitura direta de
  `HarvesterGroup.contains(int id)` — comparação é feita apenas por block ID,
  sem qualquer checagem de metadata. A decisão de granularidade para o 2.x
  (manter por block ID ou migrar para `BlockState`/espécie) permanece aberta.
- **Impacto**: Decide se o Harvester 2.x replica o comportamento
  "todas as espécies juntas" do legado ou se adota uma granularidade nova
  (por `BlockState`) que separaria espécies — mudando o resultado observável
  de uma quebra de tronco misto.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/HarvesterGroup.java` (método
    `contains`, comparação apenas por `blockIds[i] == id`).
- **Alternativas**:
  - **Alternativa A (recomendada — `PROVEN` como comportamento legado)**:
    Seguir o legado — grupo por block ID, espécies misturadas encadeiam
    juntas.
  - **Alternativa B**: Granularidade por `BlockState`/espécie, exigindo nova
    definição de grupo compatível com a StationAPI.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Decisão registrada antes da implementação do
  hook de quebra de bloco.
- **Estado**: `PROVEN — espécies diferentes de tronco podem integrar a
  mesma cadeia` (fato de comportamento legado, fechado por leitura direta
  de código; permanece aberta **apenas** a decisão de granularidade via
  `BlockState` para o 2.x — Alternativa B — que ninguém propôs ativamente
  até agora. Se essa divergência não for levantada explicitamente, a
  Alternativa A é o padrão adotado por omissão, não uma decisão silenciosa
  inventada por este documento.)

---

## Questão Q0004: Ordem determinística do flood fill precisa replicar o legado?

- **Identificador**: `Q0004`
- **Pergunta**: A ordem de visitação da busca 26-conectada (BFS) precisa ser
  bit-a-bit idêntica à ordem do legado (fila FIFO + iteração fixa de
  `dx,dy,dz` de -1 a 1), ou apenas "alguma ordem determinística" é suficiente?
- **Contexto**: O legado é determinístico dado um estado de mundo fixo, mas
  `PARITY_SPEC.md` não exige nenhuma ordem específica. Isso importa porque,
  quando o limite corta a busca no meio, a ordem decide **quais** blocos
  ficam de fora — resultado observável diferente conforme a ordem escolhida.
- **Impacto**: Testes de paridade que comparam "quais blocos foram quebrados"
  em cenários que atingem o limite dependem desta decisão.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (método
    `chainBreak`, fila `LinkedList` e laço triplo `dx,dy,dz`).
- **Alternativas**:
  - **Alternativa A**: Exigir paridade exata de ordem (mesma sequência de
    visitação).
  - **Alternativa B**: Exigir apenas determinismo (mesmo resultado para o
    mesmo estado de mundo, mas ordem própria da nova implementação).
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Decisão registrada antes da implementação da
  lógica de busca (fora do escopo do hook em si, mas relevante para o
  `core` de domínio).
- **Estado**: `OPEN`

---

## Questão Q0005: Tratamento das variantes de redstone (aceso/apagado)

- **Identificador**: `Q0005`
- **Pergunta**: Como o grupo de redstone deve ser expresso na arquitetura
  StationAPI — como dois block IDs distintos (replicando o legado) ou como
  um único bloco com estados (`BlockState`) representando aceso/apagado?
- **Contexto**: O legado usa dois block IDs no mesmo grupo:
  `Block.oreRedstone.blockID` e `Block.oreRedstoneGlowing.blockID`. A
  StationAPI introduz um sistema de `BlockState`/flattening que pode
  unificar isso.
- **Impacto**: Afeta como o `core` de domínio define "pertence ao mesmo
  grupo" — por block ID cru ou por uma abstração de estado mais rica.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (array
    `GROUPS`, entrada "Redstone").
- **Alternativas**:
  - **Alternativa A**: Manter dois IDs distintos no mesmo grupo (paridade
    literal com o legado).
  - **Alternativa B**: Modelar como um único bloco com estado, aproveitando
    a abstração da StationAPI.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Decisão registrada antes da definição do
  esquema de grupos do `core`.
- **Estado**: `OPEN`

---

## Questão Q0006: Tratamento de ID/metadata do lápis-lazúli

- **Identificador**: `Q0006`
- **Pergunta**: Existe algum tratamento especial de ID/metadata necessário
  para o minério de lápis-lazúli, ou ele segue o mesmo padrão de
  carvão/ferro/ouro/diamante (um único block ID, sem variantes)?
- **Contexto**: O legado usa `Block.oreLapis.blockID` sem nenhuma filtragem
  de metadata — mesmo padrão dos outros minérios de ID único. Nenhuma
  evidência de caso especial foi encontrada nesta auditoria, mas o item foi
  explicitamente solicitado para registro como aberto.
- **Impacto**: Baixo, salvo se a StationAPI mapear o minério de lápis de
  forma diferente dos demais minérios de ID único.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (array
    `GROUPS`, entrada "Lapis").
- **Alternativas**:
  - **Alternativa A**: Confirmar que não há caso especial e tratar como os
    demais minérios de ID único.
  - **Alternativa B**: Se a StationAPI expuser alguma variante, definir
    tratamento específico antes da implementação.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Confirmação (ou refutação) durante a
  implementação do `core` de grupos, antes do release.
- **Estado**: `OPEN`

---

## Questão Q0007: Custo exato de durabilidade por bloco e interação com Unbreaking

- **Identificador**: `Q0007`
- **Pergunta**: O custo de durabilidade por bloco extra deve ser exatamente
  a mesma chamada que a vanilla faz por bloco (paridade legada), e como isso
  interage com o encantamento Unbreaking, se aplicável a esta versão do
  jogo?
- **Contexto**: O legado aplica exatamente uma chamada
  `ItemStack.onDestroyBlock` por bloco extra — o mesmo mecanismo vanilla usa
  por bloco quebrado, sem multiplicador customizado.
- **Reclassificação (2026-07-16)**: a parte sobre Unbreaking é reclassificada
  de `STRONG_INFERENCE` para **`NOT_APPLICABLE`** — Beta 1.7.3 antecede a
  introdução de encantamentos no jogo por completo (mesa de encantamento foi
  adicionada em uma pré-release da Beta 1.9); não há mecanismo de Unbreaking
  para interagir. Esta parte da questão está **resolvida**, não apenas
  inferida.
- **Impacto**: Nenhum quanto a Unbreaking (não aplicável). O custo exato de
  durabilidade por bloco (replicar a chamada vanilla única, sem
  multiplicador) permanece a decidir na implementação.
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (bloco
    `if(costDurability) { held.onDestroyBlock(...); ... }`).
- **Alternativas**:
  - **Alternativa A (recomendada)**: Replicar exatamente o custo legado (uma
    chamada vanilla por bloco extra). Unbreaking não é uma consideração
    válida nesta versão do jogo.
  - **Alternativa B**: Se um backport futuro adicionar encantamentos ao
    Better Beta, revisitar esta questão nessa ocasião — fora do escopo atual.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Parte de Unbreaking já fechada
  (`NOT_APPLICABLE`). Parte do custo exato por bloco fecha na implementação
  do hook, adotando a Alternativa A salvo objeção.
- **Estado**: `OPEN` (apenas quanto ao custo exato por bloco; Unbreaking
  resolvido como `NOT_APPLICABLE`)

---

## Questão Q0008: Comportamento em multiplayer quando a ativação é estado do cliente

- **Identificador**: `Q0008`
- **Pergunta**: Como o servidor autoritativo deve saber que o jogador está
  segurando a tecla de ativação, dado que o estado da tecla é inerentemente
  local ao cliente?
- **Contexto**: O legado nunca precisou resolver isso — era singleplayer
  apenas, e o estado da tecla era lido diretamente no mesmo processo (e,
  como o Beta 1.7.3 não tem servidor integrado, "singleplayer" e
  "multiplayer/servidor dedicado" são dois fluxos estruturalmente diferentes,
  não uma variação de configuração do mesmo fluxo — ver a revisão da
  pesquisa do hook). Para 2.x, `PARITY_SPEC.md` já registra que "Client/server
  authority and dedicated-server behavior for 2.x are new design
  requirements, not presumed parity".
- **Direção de design proposta (2026-07-16, ainda não implementada)**: a
  ADR 0002 (Revisão 2) propõe usar
  `station-networking-v0`'s `PacketHelper.send(Packet)` — que já resolve a
  dualidade singleplayer/multiplayer no nível de transporte ("on client,
  sends to the server if multiplayer, or handles locally if singleplayer")
  — como canal para um pacote próprio do Harvester carregando o estado da
  tecla, enviado apenas em mudanças de estado (não a cada tick), validado no
  servidor (remetente corresponde à conexão, rate limiting) e armazenado por
  jogador (nunca em campo global). Isso resolve a **arquitetura** do canal;
  os parâmetros exatos de validação/rate-limit permanecem para a
  implementação.
- **Impacto**: Bloqueia a implementação do adaptador multiplayer/servidor
  dedicado do hook até os parâmetros de validação serem definidos; é o ponto
  onde `docs/MODDING_STANDARDS.md` seção 6 ("nunca confie em configuração do
  cliente que afete regras do servidor") se aplica diretamente.
- **Evidência Disponível**:
  - [2026-07-16-block-break-hook-research.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-block-break-hook-research.md)
  - [2026-07-16-block-break-hook-research-revision.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md)
  - [0002-block-break-hook-selection.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/decisions/0002-block-break-hook-selection.md) (Revisão 2)
  - `_reference/stationapi/station-networking-v0/.../api/network/packet/PacketHelper.java`
- **Alternativas**:
  - **Alternativa A (recomendada, adotada na ADR 0002 Revisão 2)**: Pacote
    próprio do Harvester via `PacketHelper.send(...)`, validado/limitado no
    servidor antes de autorizar a expansão da cadeia.
  - **Alternativa B**: Adiar multiplayer completamente para uma fase
    posterior, com o hook ativo apenas no adaptador singleplayer até esta
    questão ser fechada em detalhe.
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Parâmetros exatos de validação/rate-limit
  definidos antes da implementação do adaptador multiplayer/servidor
  dedicado.
- **Estado**: `OPEN` (arquitetura do canal proposta; parâmetros de
  implementação pendentes)

---

## Questão Q0009: Posição exata e ownership dos drops no servidor

- **Identificador**: `Q0009`
- **Pergunta**: Em uma arquitetura cliente/servidor real (não o mesmo
  processo do legado), qual lado é responsável por instanciar as entidades
  de drop consolidadas, e como garantir que a posição e a sincronização
  sejam corretas para todos os clientes observando?
- **Contexto**: O legado spawna drops diretamente no mesmo processo
  (`world.entityJoinedWorld`), e ativamente **desativa** o spawn de drops em
  multiplayer (`if(world.multiplayerWorld) return;`) — ou seja, nunca
  resolveu este problema, apenas o evitou.
- **Impacto**: Bloqueia paridade de drops em servidor dedicado/multiplayer
  até resolvido; relacionado à Q0008 (mesma classe de problema de
  autoridade cliente/servidor).
- **Evidência Disponível**:
  - [2026-07-16-parity-spec-gap-audit.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog/2026-07-16-parity-spec-gap-audit.md)
  - `_legacy/harvester-remediation/src/minecraft/mod_Harvester.java` (método
    `spawnDrops`, guarda `world.multiplayerWorld`).
- **Alternativas**:
  - **Alternativa A**: Drops instanciados exclusivamente no lado servidor
    (mundo autoritativo), sincronizados aos clientes pelo mecanismo padrão
    de entidades da StationAPI/vanilla.
  - **Alternativa B**: Adiar a resolução completa até o hook estar
    funcional em singleplayer/servidor integrado, tratando servidor
    dedicado como gate separado (alinhado à pendência já registrada de
    "servidor dedicado em instalação limpa fora do Loom").
- **Quem pode decidir**: Samuel Aguiar.
- **Condição de Fechamento**: Decisão registrada antes de qualquer teste do
  hook em servidor dedicado.
- **Estado**: `OPEN`
