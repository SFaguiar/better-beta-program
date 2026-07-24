# ADR 0002 — Source readiness report

- Report status: **updated 2026-07-17**
- ADR status: **Proposed (Revision 4)**
- Current readiness: **`READY_FOR_MINIMAL_EXPERIMENT`**
- Not ready for: definitive injector selection or `Accepted`

## Purpose

This report distinguishes:

1. source readiness for selecting candidates;
2. empirical readiness for validating injectors;
3. architectural acceptance.

The first is substantially complete. The second has not occurred. Therefore
the ADR remains proposed.

## Sources available

| Fonte | Estado | Uso permitido |
| --- | --- | --- |
| Biny mappings pinados | disponível | nomes e descriptors |
| StationAPI `2.0.0-alpha.6.2` | disponível | Mixins e APIs da versão exata |
| Sponge Mixin `0.8.7` | disponível | semântica de injectors e conflitos |
| MixinExtras `0.5.0` | disponível | API e mecanismo de serviço |
| Fabric Loader `0.18.4` | disponível | lados, metadata e carregamento |
| Babric Loom extension pinada | disponível | configuração do toolchain |
| StationAPI/Mixin wikis | disponível com validação | descoberta |
| bytecode gerado dos alvos | ausente | necessário para detalhes exatos |
| experimentos mínimos do hook | não executados | necessário para aceitação |

## O que a fonte pinada sustenta diretamente

- descriptors dos métodos candidatos;
- presença de Mixins da StationAPI nos candidatos;
- captura, redirects e limpeza implementados pela StationAPI;
- relação entre `tryBreakBlock` e `finishMining`;
- separação de Mixin config por ambiente;
- `defaultRequire: 1` no Harvester;
- inexistência de evento suficiente **nos módulos pesquisados**, não em toda
  a StationAPI por prova universal.

## O que permanece inferência

- unicidade de cada método como caminho de quebra;
- cobertura de todas as modalidades de quebra;
- adequação definitiva de `RETURN`;
- disponibilidade e estabilidade das variáveis necessárias;
- ausência de caminho alternativo relevante;
- compatibilidade real com a ordenação completa de Mixins em runtime.

## MixinExtras

A evidência deve permanecer separada por lado:

- cliente: `OBSERVED_ONCE` em `CLM-0006`;
- `runServer`: `REPRODUCED` em `CLM-0010`.

A revisão retrospectiva `EXP-0001` não foi uma execução controlada. Não há
base para adicionar bootstrap manual, mas também não há prova de que o
futuro injector com `@Local` funcionará sem teste.

## Readiness

### `READY_FOR_MINIMAL_EXPERIMENT`

Há evidência suficiente para construir os dois probes mínimos descritos na
ADR, sem gameplay.

### `PROVISIONAL UNTIL EXPERIMENT`

Continuam provisórios:

- injection point exato;
- captura de estado;
- prioridade;
- uso de `@Local`;
- interpretação do retorno;
- ausência de duplicação.

### Não `READY_FOR_APPROVAL`

A arquitetura é plausível, mas aceitar a ADR antes de testar os próprios
hooks confundiria seleção de candidato com validação de implementação.

## Próxima ação exata

Obter autorização humana para executar:

1. Experimento A — singleplayer;
2. Experimento B — servidor.

A autorização permite apenas os probes. A ADR continua `Proposed` até a
revisão dos resultados.

## Critério posterior

Depois dos dois experimentos:

- `READY_FOR_APPROVAL` se ambos sustentarem a arquitetura;
- `REQUIRES_MORE_RESEARCH` se algum resultado for inconclusivo;
- `SUPERSEDE_AND_REPLACE` se o desenho for refutado.
