# 2026-07-17 — Consolidação: BlockTags.LOGS, correção de CLM-0013, e evidência preservada de EXP-0002

Status: **pesquisa, correção de governança, e documentação apenas.**
Nenhum código Java foi alterado. Nenhum commit foi feito. Nenhuma
funcionalidade nova foi implementada no Harvester.

## Objetivo

Consolidar achados técnicos novos sobre a StationAPI `2.0.0-alpha.6.2`
(tags de bloco, captura de `BlockState`, limitações de issues oficiais),
corrigir `CLM-0013` (criada a partir de uma busca case-sensitive
incompleta), e reavaliar o status epistemológico de `EXP-0002`/`CLM-0011`
à luz de evidência bruta preservada localmente, encontrada nesta tarefa.

## Hierarquia de evidências aplicada

Conforme especificado para esta tarefa: (1) sources JAR locais — não
aplicável, nenhum JAR local foi consultado; (2) código oficial da
StationAPI no commit `12ce2d463d7653968208001afa5e6e5401e020fc` — **esta
tarefa identificou que esse commit é o checkout `_reference/stationapi`
em `develop`, já registrado como divergente do checkout pinado em
`DSC-0001`**; todos os arquivos citados nesta consolidação foram
verificados como idênticos (`diff` sem saída) entre o commit `develop`
citado e o checkout pinado (`_reference/platform/stationapi-release`,
tag `2.0.0-alpha.6.2`, commit `2fa8169dcdf80c8530a4730c2f84ea47de32a92e`)
— o conteúdo citado não é afetado pela divergência de proveniência, mas
todas as claims novas citam o checkout **pinado**, não o `develop`,
seguindo a convenção já estabelecida do projeto. Não foi criada uma nova
discrepância (`DSC-0003`) para isso — trata-se de uma recorrência do
mesmo problema de raiz já documentado em `DSC-0001`, não um caso novo.
(3) mappings fixados — usados diretamente para `Block.LOG`/`Block.id`.
(4) código legado preservado — usado para reconfirmar a conectividade de
26 vizinhos do legado (Q0011). (5) issues oficiais — `StationAPI#232` e
`StationAPI#234`, consultadas ao vivo via `gh issue view`, não copiadas
de memória. (6) documentação oficial de Mixin/Fabric Loader — não
consultada nesta tarefa especificamente (nenhum achado novo exigiu isso).

## Correção de CLM-0013

`CLM-0013` afirmava que nenhuma constante mapeada citável existia para o
literal `17`. Esta consolidação encontrou `FIELD field_1831 LOG
Lnet/minecraft/class_17;` (linha 12) e `FIELD field_1915 id I` (linha 96)
no mesmo arquivo já pesquisado
(`_reference/mappings/biny-mappings-pinned/mappings/net/minecraft/block/Block.mapping`).
A causa raiz: a busca original usava o padrão `grep`
`log|wood|Wood|Log` (case-sensitive), que não casa com `LOG` maiúsculo.
`CLM-0013` foi marcada `REFUTED` (não `SUPERSEDED` — a afirmação em si é
factualmente incorreta, não apenas superada por pesquisa mais profunda),
preservada integralmente por rastreabilidade, com uma nota de correção no
topo e uma entrada de histórico explicando a causa. `CLM-0014` registra a
afirmação corrigida.

Confirmação adicional: código real da StationAPI usa exatamente o padrão
`Block.CONSTANTE.id` (`Block.SNOW_BLOCK.id` em
`TileEntityFreezer.java:193`; `Block.LOG.getDefaultState()` em
`MixinObsidian.java:14`), confirmando que `Block.LOG.id` é uma expressão
mapeada real e idiomática, não uma suposição.

## Achado principal: `BlockTags.LOGS`

Confirmado por leitura direta de três arquivos do checkout pinado:
`BlockTags.LOGS = of("c:logs")`
(`station-blocks-v0/.../registry/tag/BlockTags.java:46`),
`AbstractBlockState.isIn(TagKey<Block>)` delega para
`getBlock().getRegistryEntry().isIn(tag)`
(`station-flattening-v0/.../block/AbstractBlockState.java:87-88`), e o
tronco vanilla `minecraft:log` está incluído em `c:logs` via
`station-vanilla-fix-v0/.../data/c/stationapi/tags/blocks/logs.json`.
Registrado como `CLM-0015`. **Não** foi registrado como decisão
arquitetural final — a decisão de adoção (tag vs. ID literal) foi
registrada separadamente como `Q0010` em `OPEN_QUESTIONS.md`, pendente do
proprietário.

## Limitação de tags por metadata

Confirmada por leitura de código (`isIn` não recebe parâmetro de
metadata) e por consulta direta, ao vivo, à issue oficial
`ModificationStation/StationAPI#234` (`gh issue view 234`), estado `OPEN`
em 2026-07-17: "Block/Item Tag: allow taking meta into account".
Registrado como `CLM-0016` — não apresentado como funcionalidade
implementada, e sim como limitação atual conhecida e ainda aberta.

## Jogador real (não `null`/fake player)

Confirmada por consulta direta, ao vivo, à issue oficial
`ModificationStation/StationAPI#232` (`gh issue view 232`), estado `OPEN`
em 2026-07-17: "Explicitly allow passing either null or fake players to
block breaking method extensions" — a própria issue confirma que o
comportamento atual "não crasha, mas não é explícito." Registrado como
`CLM-0017`, como limitação aberta, não API garantida.

## Captura de `BlockState` — já coberta pela ADR 0002

Verificado que `SingleplayerInteractionManagerMixin.java` (client) e
`class_70Mixin.java` (server), ambos em `station-flattening-v0`, capturam
`BlockState` (não apenas ID/metadata) via
`world.getBlockState(x,y,z)`/`stationapi_breakBlock_state`/
`stationapi_tryBreakBlock_state` (campos privados, confirmados por nome
exato, que o Harvester não deve acessar). A ADR 0002 (Revisão 4), já
revisada por terceiros antes desta tarefa, **já** registra exatamente a
decisão recomendada por esta consolidação ("capture the original block
state in Harvester-owned state before removal... never read StationAPI
private or `@Unique` fields") nas seções "Candidate adapter A/B" e "Mixin
interaction constraints". **Nenhuma alteração foi feita na ADR 0002** —
seu conteúdo já reflete esta decisão; isso é registrado aqui como
confirmação de consistência, não como uma lacuna encontrada.

## Reavaliação de EXP-0002 / CLM-0011 — achado mais significativo desta tarefa

Uma busca read-only em `minecraft-b1.7.3-harvester/run/logs/` (diretório
gitignored do Gradle/Loom dev-run, confirmado via `git check-ignore -v`)
localizou dois arquivos de log rotacionados e comprimidos —
`2026-07-17-3.log.gz` (SHA-256
`7445772f7ed9f885e5360e4872df25a0ab794eaf9d8fc642426e56e445919e80`) e
`debug-1.log.gz` (SHA-256
`76ec5f8fa6a540ea77dba25ac2dd554e885e532203033238bb14489e0c0d9755`) —
contendo, byte-a-byte, as três linhas `[EXP-0002]` já relatadas em uma
tarefa anterior (`preBlockId=3/17/18`, `postBlockId=0`, timestamps
17:37:42–17:38:21 de 2026-07-17), com zero ocorrências de erros de Mixin
conhecidos. Isso eleva `CLM-0011` de `OBSERVED_ONCE` para
`PROVEN_WITHIN_SCOPE` — não porque a identidade de quem executou o teste
mudou, mas porque a evidência bruta, que antes não havia sido localizada,
foi encontrada, lida, e hasheada diretamente.

**Achado negativo importante dentro do mesmo log**: nenhuma das duas
cópias contém uma linha `[HARVEST-PLAN]`, apesar de uma das três quebras
ser um tronco (`preBlockId=17`, que deveria disparar a descoberta BFS se
a integração atual estivesse ativa). Isso indica que esta sessão de log
foi capturada **antes** da integração
`logHarvestPlanIfEligible`/`SingleplayerHarvestDiscoveryAdapter` ter sido
adicionada ao Mixin (ou que não disparou por um motivo não investigado).
`EXP-0002`/`CLM-0011` sustentam apenas o comportamento do observador
`[EXP-0002]` em si — a integração BFS em runtime real permanece
`NOT_EXECUTED`, sem evidência de que funciona fim-a-fim em um cliente
real.

## Documentos alterados

- `docs/knowledge/claims/CLM-0011.md` — `OBSERVED_ONCE` → `PROVEN_WITHIN_SCOPE`.
- `docs/knowledge/claims/CLM-0013.md` — `INCONCLUSIVE` → `REFUTED`, preservada.
- `docs/knowledge/claims/CLM-0014.md` — nova.
- `docs/knowledge/claims/CLM-0015.md` — nova.
- `docs/knowledge/claims/CLM-0016.md` — nova.
- `docs/knowledge/claims/CLM-0017.md` — nova.
- `docs/knowledge/experiments/EXP-0002.md` — evidência bruta adicionada,
  conclusão mantida (`SUPPORTS`), fundamentação fortalecida.
- `docs/knowledge/CLAIM_INDEX.md` — sincronizado com as mudanças acima.
- `docs/operations/OPEN_QUESTIONS.md` — `Q0010` (BlockTags.LOGS vs. ID) e
  `Q0011` (política de vizinhança) adicionadas.
- `docs/operations/CURRENT_STATE.md` — referência curta a esta
  consolidação (ver commit/edição correspondente).

`docs/decisions/0002-block-break-hook-selection.md` foi **lido**, não
alterado — seu conteúdo já cobre a decisão de captura de `BlockState`
recomendada nesta consolidação.

## Conclusões

- **REFUTED**: a afirmação original de `CLM-0013` (nenhuma constante
  mapeada citável para o literal `17`).
- **PROVEN_WITHIN_SCOPE**: `Block.LOG`/`Block.LOG.id` existem e são
  citáveis (`CLM-0014`); `BlockTags.LOGS` existe e cobre `minecraft:log`
  (`CLM-0015`); tags não distinguem metadata, confirmado por código e por
  issue oficial aberta (`CLM-0016`); `null`/fake player não é contrato
  consolidado, confirmado por issue oficial aberta (`CLM-0017`);
  observador `[EXP-0002]` funciona conforme projetado, agora com log
  bruto preservado e hasheado (`CLM-0011`).
- **Não decidido**: adoção de `BlockTags.LOGS` como regra de produção
  (`Q0010`); política de vizinhança de 6 vs. 26 vizinhos (`Q0011`) —
  ambas permanecem do proprietário.
- **NOT_EXECUTED** (reafirmado): integração BFS→Mixin em runtime real
  (nenhuma evidência de log com `[HARVEST-PLAN]`).

## Riscos e lacunas remanescentes

- `Q0010`/`Q0011` bloqueiam a implementação de qualquer regra de
  elegibilidade/conectividade de produção até decisão do proprietário.
- Nenhum teste manual de integração BFS foi executado em runtime real
  ainda.
- A divergência de proveniência (commit `develop` citado pela tarefa vs.
  checkout pinado) é a mesma causa-raiz de `DSC-0001` — recorrente, não
  nova, mas ainda não eliminada da fonte que gera instruções de tarefa.

## Próxima ação exata

Aprovação humana explícita de `Q0010` e `Q0011` (ou aceitação consciente
dos padrões recomendados) antes de qualquer implementação de elegibilidade
de bloco ou conectividade de produção. Execução dos Experimentos A/B da
ADR 0002 permanece a próxima ação técnica de mais alto nível, ainda
pendente de aprovação separada da própria ADR.
