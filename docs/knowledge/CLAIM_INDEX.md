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
| CLM-0011 | O observador singleplayer de quebra de bloco captura quebras concluídas (log bruto preservado) | `PROVEN_WITHIN_SCOPE` | Log bruto localizado, hasheado e verificado nesta consolidação (`run/logs/2026-07-17-3.log.gz` + `debug-1.log.gz`) | [claims/CLM-0011.md](claims/CLM-0011.md) |
| CLM-0012 | O núcleo de descoberta BFS satisfaz seu contrato comportamental especificado | `PROVEN_WITHIN_SCOPE` | Módulo puro `core`, 20 testes JUnit 5 executados nesta sessão, sem import de Minecraft/StationAPI/Fabric/Mixin | [claims/CLM-0012.md](claims/CLM-0012.md) |
| CLM-0013 | **[REFUTADA]** O ID de bloco 17 não foi confirmado contra uma constante mapeada | `REFUTED` | Busca original case-sensitive falhou em encontrar `Block.LOG`; ver CLM-0014 | [claims/CLM-0013.md](claims/CLM-0013.md) |
| CLM-0014 | `Block.LOG`/`Block.LOG.id` existem como constante mapeada do tronco vanilla | `PROVEN_WITHIN_SCOPE` | Mappings Biny pinados; uso confirmado em código StationAPI real | [claims/CLM-0014.md](claims/CLM-0014.md) |
| CLM-0015 | StationAPI `2.0.0-alpha.6.2` fornece `BlockTags.LOGS` e `isIn(TagKey)`, cobrindo `minecraft:log` | `PROVEN_WITHIN_SCOPE` | `station-blocks-v0`/`station-flattening-v0`/`station-vanilla-fix-v0`, checkout pinado | [claims/CLM-0015.md](claims/CLM-0015.md) |
| CLM-0016 | Tags da StationAPI não distinguem por metadata; issue #234 confirma limitação aberta | `PROVEN_WITHIN_SCOPE` | Leitura de código + consulta direta à issue `StationAPI#234` (OPEN, 2026-07-17) | [claims/CLM-0016.md](claims/CLM-0016.md) |
| CLM-0017 | `null`/fake player em extensões de quebra da StationAPI não é contrato consolidado | `PROVEN_WITHIN_SCOPE` | Consulta direta à issue `StationAPI#232` (OPEN, 2026-07-17) | [claims/CLM-0017.md](claims/CLM-0017.md) |
| CLM-0018 | A integração Mixin → adaptador → `ConnectedBlockFinder` → `HarvestPlan` funciona em runtime singleplayer real | `PROVEN_WITHIN_SCOPE` | Log bruto `run/logs/latest.log`/`debug.log`, tronco isolado e cadeia vertical de 6 blocos observados | [claims/CLM-0018.md](claims/CLM-0018.md) |
| CLM-0019 | Classificação por `BlockTags.LOGS` e política explícita `NeighborhoodPolicy` funcionam em runtime singleplayer real (pós-refatoração) | `PROVEN_WITHIN_SCOPE` | Log bruto e saída de processo capturados diretamente pela agente; tronco isolado e cadeia vertical de 5 blocos observados | [claims/CLM-0019.md](claims/CLM-0019.md) |
| CLM-0020 | `LegacyTwentySixNeighborhood` inclui candidatos conectados somente por aresta e somente por vértice em runtime real | `PROVEN_WITHIN_SCOPE` | Log bruto e exit code capturados diretamente pela agente; conexão por aresta, por vértice, e estrutura 2x2 observadas sob a política padrão de produção | [claims/CLM-0020.md](claims/CLM-0020.md) |
| CLM-0021 | O sistema de configuração autônomo do Harvester (`harvester.properties`) funciona corretamente em runtime real | `PROVEN_WITHIN_SCOPE` | 8 sessões singleplayer hasheadas: criação com padrões, teto de `maxChain`, `enabled=false` impede o discovery, isolamento de `diagnosticLogging`, fallback isolado por propriedade inválida | [claims/CLM-0021.md](claims/CLM-0021.md) |
| CLM-0022 | A generalização de mineração em veios (troncos + minérios por tag específica/fallback por identidade, gate de ferramenta autoritativo) funciona em runtime real | `PROVEN_WITHIN_SCOPE` (núcleo); `STRONG_INFERENCE` (cadeia multibloco de lápis e redstone apagada na mesma cadeia) | ~15 sessões singleplayer; carvão/ferro/ouro/redstone acesa em cadeias multibloco isoladas, ferramenta inadequada e quebra de ferramenta corretas, toggles/limite/vizinhança/logging aplicados a minério | [claims/CLM-0022.md](claims/CLM-0022.md) |
| CLM-0023 | **[REFUTADA]** A tranche de multiplayer opcional do Harvester causa o NPE de handshake sob `online-mode=true` | `REFUTED` | Matriz isolada 2×2 BASE/CURRENT reproduziu o NPE idêntico nos quatro pareamentos, inclusive BASE↔BASE (sem nenhum código da tranche) | [claims/CLM-0023.md](claims/CLM-0023.md) |
| CLM-0024 | O NPE de handshake sob `online-mode=true` é causado por um endpoint de autenticação legado vanilla, pré-existente e independente do Harvester | `PROVEN_WITHIN_SCOPE` | Disassembly de `ClientNetworkHandler.onHandshake` (bytecode 100% vanilla); `readLine()` retorna `null` do endpoint `joinserver.jsp` decomissionado; NPE desaparece só com `online-mode=false` | [claims/CLM-0024.md](claims/CLM-0024.md) |
| CLM-0025 | A tranche 1 de multiplayer opcional do Harvester (descoberta de suporte `harvester:support`) funciona corretamente em runtime real | `PROVEN_WITHIN_SCOPE` | Dois ciclos completos de conectar/desconectar/reconectar, handshake independente e correto em cada um, `multiplayerAllowed=false` preservado, sem C2S, side-safety client/server confirmada | [claims/CLM-0025.md](claims/CLM-0025.md) |
| CLM-0026 | Um cliente vanilla (sem StationAPI) não completa login num servidor StationAPI atual, por comportamento pré-existente independente do Harvester | `PROVEN_WITHIN_SCOPE` | `ServerRegistrySynchronizer` (StationAPI, não Harvester) envia sincronização de registro incondicionalmente; cliente sem StationAPI rejeita `Bad packet id 254` antes do login completar | [claims/CLM-0026.md](claims/CLM-0026.md) |
| CLM-0027 | Matriz final de compatibilidade multiplayer: um cliente StationAPI sem Harvester funciona normalmente contra um servidor CURRENT | `PROVEN_WITHIN_SCOPE` | `isModded()` prova presença da StationAPI, não do Harvester; `MessagePacket`/`MessageListenerRegistry` descartam identificador desconhecido silenciosamente; runtime real confirma login, ~93s de sessão normal, sem `Bad packet id`, desconexão auto-iniciada | [claims/CLM-0027.md](claims/CLM-0027.md) |
| CLM-0028 | A tranche 2 de multiplayer opcional do Harvester (`harvester:active`, rate limit, lifecycle, observador de quebra) funciona corretamente | `PROVEN_WITHIN_SCOPE` | 194 testes automatizados; T1–T6 (T4 revalidado isoladamente, dois ciclos limpos); correção do hook de desconexão comum; observador sem alteração de comportamento; lifecycle por logout/kick/respawn/shutdown (troca de dimensão em `CLM-0029`) | [claims/CLM-0028.md](claims/CLM-0028.md) |
| CLM-0029 | A limpeza de lifecycle da tranche 2 na troca de dimensão/mundo está correta, por inferência (unit test + inspeção de hook, não runtime manual direto) | `STRONG_INFERENCE` | `resetOnWorldChange` (unit test) mais leitura direta de `PlayerManagerLifecycleMixin#harvester$onDimensionChange` e do disassembly relatado de `changePlayerDimension`; sem observação de runtime manual dedicada | [claims/CLM-0029.md](claims/CLM-0029.md) |
| CLM-0030 | A tranche 3 de multiplayer opcional do Harvester (execução server-authoritative da cadeia de quebra, guard de reentrância) funciona corretamente | `PROVEN_WITHIN_SCOPE` | 221 testes automatizados (27 novos/realocados); invariantes de arquitetura (`core`/`game` sem import de plataforma) reconfirmados; sessão guiada única de runtime (servidor dedicado + MultiMC) relida sem divergência, cadeia 5/5 `CHAIN_COMPLETED` sem exceções | [claims/CLM-0030.md](claims/CLM-0030.md) |

## Registros empíricos

| ID | Tipo | Título | Conclusão | Arquivo |
| --- | --- | --- | --- | --- |
| EXP-0001 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Revisão de logs existentes sobre a inicialização do MixinExtras | `SUPPORTS` | [experiments/EXP-0001.md](experiments/EXP-0001.md) |
| EXP-0002 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Observador singleplayer captura quebras concluídas (log bruto preservado) | `SUPPORTS` | [experiments/EXP-0002.md](experiments/EXP-0002.md) |
| EXP-0003 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Runtime singleplayer da integração Mixin → adaptador → `ConnectedBlockFinder` → `HarvestPlan` | `SUPPORTS` | [experiments/EXP-0003.md](experiments/EXP-0003.md) |
| EXP-0004 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Runtime singleplayer pós-refatoração: `BlockTags.LOGS` + `NeighborhoodPolicy` explícita | `SUPPORTS` | [experiments/EXP-0004.md](experiments/EXP-0004.md) |
| EXP-0005 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Validação de runtime: `LegacyTwentySixNeighborhood` inclui conexões por aresta e por vértice | `SUPPORTS` | [experiments/EXP-0005.md](experiments/EXP-0005.md) |
| EXP-0006 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Validação de runtime: configuração autônoma do Harvester (`harvester.properties`) | `SUPPORTS` | [experiments/EXP-0006.md](experiments/EXP-0006.md) |
| EXP-0007 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Validação de runtime consolidada: mineração em veios singleplayer (R1–R10) | `SUPPORTS` | [experiments/EXP-0007.md](experiments/EXP-0007.md) |
| EXP-0008 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Causa raiz do NPE de handshake vanilla sob `online-mode=true` e matriz BASE/CURRENT | `SUPPORTS` | [experiments/EXP-0008.md](experiments/EXP-0008.md) |
| EXP-0009 | `CONTROLLED_EXPERIMENT` | Validação final de runtime da tranche 1 de multiplayer opcional (V1/V2) | `SUPPORTS` | [experiments/EXP-0009.md](experiments/EXP-0009.md) |
| EXP-0010 | `CONTROLLED_EXPERIMENT` | Validação de compatibilidade: cliente StationAPI sem Harvester contra servidor CURRENT | `SUPPORTS` | [experiments/EXP-0010.md](experiments/EXP-0010.md) |
| EXP-0011 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Revisão retrospectiva de runtime da tranche 2 de multiplayer opcional (`harvester:active`, rate limit, lifecycle, observer) | `SUPPORTS` | [experiments/EXP-0011.md](experiments/EXP-0011.md) |
| EXP-0012 | `RETROSPECTIVE_EVIDENCE_REVIEW` | Revisão retrospectiva de runtime da tranche 3 de multiplayer opcional (execução server-authoritative da cadeia de quebra) | `SUPPORTS` | [experiments/EXP-0012.md](experiments/EXP-0012.md) |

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
