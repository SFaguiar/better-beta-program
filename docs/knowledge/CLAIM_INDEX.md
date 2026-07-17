# Claim index — Better Beta knowledge ledger

Índice canônico de navegação para os registros em `docs/knowledge/`. O índice
é conhecimento derivado e não substitui os arquivos individuais nem suas
evidências.

## Claims

| ID | Título | Status | Escopo resumido | Arquivo |
| --- | --- | --- | --- | --- |
| CLM-0001 | Evidências indicam que o singleplayer do Beta 1.7.3 resolve a quebra localmente, separado do servidor dedicado | `STRONG_INFERENCE` | Beta 1.7.3, mappings Biny pinados e StationAPI `2.0.0-alpha.6.2`; sem bytecode/runtime instrumentado | [claims/CLM-0001.md](claims/CLM-0001.md) |
| CLM-0002 | StationAPI trata `SingleplayerInteractionManager.breakBlock` como ponto de resolução relevante no fluxo local inspecionado | `STRONG_INFERENCE` | StationAPI `2.0.0-alpha.6.2`; unicidade/cobertura de runtime ainda não provadas | [claims/CLM-0002.md](claims/CLM-0002.md) |
| CLM-0003 | StationAPI trata `ServerPlayerInteractionManager.tryBreakBlock` como ponto de resolução relevante no fluxo servidor inspecionado | `STRONG_INFERENCE` | StationAPI `2.0.0-alpha.6.2`; unicidade/cobertura de runtime ainda não provadas | [claims/CLM-0003.md](claims/CLM-0003.md) |
| CLM-0004 | StationAPI `2.0.0-alpha.6.2` modifica os dois métodos candidatos em injection points documentados | `PROVEN_WITHIN_SCOPE` | Fonte pinada da StationAPI, módulos de flattening | [claims/CLM-0004.md](claims/CLM-0004.md) |
| CLM-0005 | Nenhum evento público suficiente para observar a conclusão de quebra foi encontrado no universo pesquisado | `STRONG_INFERENCE` | Módulos relacionados a bloco, item, jogador, ferramentas e networking no checkout pinado | [claims/CLM-0005.md](claims/CLM-0005.md) |
| CLM-0006 | MixinExtras `0.5.0` foi observado inicializando automaticamente em uma execução cliente inspecionada | `OBSERVED_ONCE` | Fabric Loader `0.18.4`, cliente MultiMC no Windows; log local sem hash preservado no ledger | [claims/CLM-0006.md](claims/CLM-0006.md) |
| CLM-0007 | `harvester.mixins.json` declara `"injectors": {"defaultRequire": 1}` | `PROVEN_WITHIN_SCOPE` | Harvester HEAD `ee127c06c...` | [claims/CLM-0007.md](claims/CLM-0007.md) |
| CLM-0008 | O limite de cadeia do Harvester 1.x inclui o bloco inicial | `PROVEN_WITHIN_SCOPE` | Código-fonte legado autorizado como evidência comportamental | [claims/CLM-0008.md](claims/CLM-0008.md) |
| CLM-0009 | Espécies diferentes de tronco pertencem ao mesmo grupo legado | `PROVEN_WITHIN_SCOPE` | Código-fonte legado autorizado como evidência comportamental | [claims/CLM-0009.md](claims/CLM-0009.md) |
| CLM-0010 | MixinExtras `0.5.0` foi observado inicializando automaticamente em três logs de `runServer` | `REPRODUCED` | Fabric Loader `0.18.4`, servidor de desenvolvimento no Windows; logs locais não hasheados | [claims/CLM-0010.md](claims/CLM-0010.md) |

## Registros empíricos

| ID | Tipo | Título | Conclusão | Arquivo |
| --- | --- | --- | --- | --- |
| EXP-0001 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Revisão de logs existentes sobre a inicialização do MixinExtras | `SUPPORTS` | [experiments/EXP-0001.md](experiments/EXP-0001.md) |

## Discrepâncias

| ID | Título | Resolução | Arquivo |
| --- | --- | --- | --- |
| DSC-0001 | Pesquisa original do hook usou checkouts em refs incorretos | Releitura contra os refs pinados; proveniência corrigida | [discrepancies/DSC-0001.md](discrepancies/DSC-0001.md) |
| DSC-0002 | `MAPPING_GUIDE.md` descrevia um arquivo Tiny inexistente no commit pinado | Guia corrigido para o formato Enigma por classe | [discrepancies/DSC-0002.md](discrepancies/DSC-0002.md) |

## Como atualizar

1. Verifique se já existe registro equivalente.
2. Use o template correspondente.
3. Preencha escopo, evidência, limitações e histórico.
4. Atualize este índice no mesmo commit.
5. Execute o auditor.
6. Não promova status com base apenas em outra claim.
