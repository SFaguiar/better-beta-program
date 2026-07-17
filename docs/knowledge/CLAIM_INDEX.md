# Claim index — Better Beta knowledge ledger

Canonical lookup table for every entry under `docs/knowledge/`. This index
is itself derived knowledge (a navigation aid), not a source of truth —
each row links to the file that carries the actual evidence citations.
Update this table in the same commit that adds or changes the entry it
points to; never let it drift from the files it lists.

Read `README.md` in this directory before adding, citing, or promoting any
entry below.

## Claims

| ID | Título | Status | Escopo (resumo) | Arquivo |
| --- | --- | --- | --- | --- |
| CLM-0001 | Singleplayer do Beta 1.7.3 usa fluxo resolvido localmente, distinto do servidor dedicado | `PROVEN_WITHIN_SCOPE` | Beta 1.7.3, Babric, mappings Biny pinados (`b1.7.3+e1fe071`) | [claims/CLM-0001.md](claims/CLM-0001.md) |
| CLM-0002 | `SingleplayerInteractionManager.breakBlock` é o ponto de resolução no fluxo local inspecionado | `PROVEN_WITHIN_SCOPE` | StationAPI `2.0.0-alpha.6.2` (`_reference/platform/stationapi-release`) | [claims/CLM-0002.md](claims/CLM-0002.md) |
| CLM-0003 | `ServerPlayerInteractionManager.tryBreakBlock` é o ponto de resolução no fluxo servidor inspecionado | `PROVEN_WITHIN_SCOPE` | StationAPI `2.0.0-alpha.6.2` | [claims/CLM-0003.md](claims/CLM-0003.md) |
| CLM-0004 | StationAPI `2.0.0-alpha.6.2` já modifica os dois métodos acima em pontos de injeção documentados | `PROVEN_WITHIN_SCOPE` | StationAPI `2.0.0-alpha.6.2`, módulos `station-flattening-v0`/`station-items-v0` | [claims/CLM-0004.md](claims/CLM-0004.md) |
| CLM-0005 | Nenhum evento público adequado para observar a conclusão de uma quebra de bloco foi encontrado no escopo pesquisado | `STRONG_INFERENCE` | StationAPI `2.0.0-alpha.6.2`, todos os módulos do checkout pinado | [claims/CLM-0005.md](claims/CLM-0005.md) |
| CLM-0006 | MixinExtras `0.5.0` foi observado inicializando automaticamente nos runtimes cliente e servidor inspecionados | `PROVEN_WITHIN_SCOPE` | Fabric Loader `0.18.4`, MixinExtras `0.5.0`, execuções MultiMC + `runServer` específicas | [claims/CLM-0006.md](claims/CLM-0006.md) |
| CLM-0007 | `harvester.mixins.json` declara `"injectors": {"defaultRequire": 1}` | `PROVEN_WITHIN_SCOPE` | `minecraft-b1.7.3-harvester`, HEAD `ee127c06c...` | [claims/CLM-0007.md](claims/CLM-0007.md) |
| CLM-0008 | O limite de cadeia do Harvester 1.x legado inclui o bloco quebrado pela mão do jogador | `PROVEN_WITHIN_SCOPE` | Código-fonte legado preservado (`_legacy/harvester-remediation`) — evidência de comportamento, não base de código | [claims/CLM-0008.md](claims/CLM-0008.md) |
| CLM-0009 | Espécies diferentes de tronco pertencem ao mesmo grupo encadeável no Harvester 1.x legado | `PROVEN_WITHIN_SCOPE` | Código-fonte legado preservado (`_legacy/harvester-remediation`) | [claims/CLM-0009.md](claims/CLM-0009.md) |

## Experiments

| ID | Título | Conclusão | Arquivo |
| --- | --- | --- | --- |
| EXP-0001 | Verificação de auto-inicialização do MixinExtras via logs de runtime já existentes (cliente e servidor) | `SUPPORTS` | [experiments/EXP-0001.md](experiments/EXP-0001.md) |

## Discrepancies

| ID | Título | Resolução | Arquivo |
| --- | --- | --- | --- |
| DSC-0001 | Pesquisa original do hook leu StationAPI/extensão Loom em checkouts no ref errado (`develop`/`dev/1.11`) | Reconfirmado contra os checkouts corretamente pinados (ADR 0002 Revisão 3); nenhuma contradição de conteúdo, apenas de proveniência da citação | [discrepancies/DSC-0001.md](discrepancies/DSC-0001.md) |
| DSC-0002 | `MAPPING_GUIDE.md` descrevia um arquivo `b1.7.3.tiny` inexistente no commit pinado dos mappings Biny | Documentação corrigida para refletir o formato Enigma real do commit pinado | [discrepancies/DSC-0002.md](discrepancies/DSC-0002.md) |

## Como adicionar uma entrada

1. Verifique se uma claim/experimento/discrepância equivalente já existe.
2. Copie o template correspondente de `templates/`.
3. Preencha todos os campos — não deixe seções obrigatórias vazias
   silenciosamente; escreva "N/A — motivo" quando genuinamente não
   aplicável.
4. Adicione uma linha a esta tabela, na mesma alteração.
5. Rode `../../tools/audit-knowledge-ledger.ps1` antes de commitar.
