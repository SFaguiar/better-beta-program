# Project Memory — Better Beta Program

Esta é a memória canônica e versionada do programa.

## Propósito

Preservar e melhorar Minecraft Java Edition Beta 1.7.3 por módulos públicos,
independentes e opcionais, com forte separação entre preservação, QoL e
backports.

## Plataforma

- Minecraft Beta 1.7.3
- MultiMC
- Babric
- Fabric Loader `0.18.4`
- StationAPI `2.0.0-alpha.6.2`
- Java 17
- Gradle Wrapper `8.12.1`
- Loom compatível e pinado
- Sponge Mixin

MCP, Java 8 e ModLoader são contexto legado, não a plataforma do port.

## Repositórios ativos

- `better-beta-program`: governança, pesquisa e memória;
- `minecraft-b1.7.3-harvester`: projeto piloto.

## Estado do Harvester

- build qualificado;
- três runtimes cliente MultiMC qualificados;
- `runServer` de desenvolvimento qualificado;
- servidor dedicado limpo fora do Loom pendente;
- gameplay singleplayer iniciado: keybinding de ativação, observador de
  quebra, descoberta BFS (`BlockTags.LOGS`, 26 vizinhos), e cadeia
  completa de candidatos — implementados e validados por build e 40
  testes automatizados (`CLM-0012`, `CLM-0019`, `CLM-0020`);
- runtime real da cadeia completa (vários blocos em uma única ativação),
  drops, e durabilidade: pendentes de validação manual;
- multiplayer opcional, tranche 1 (descoberta de suporte
  `harvester:support`, sem C2S, sem gameplay): implementada e validada
  em runtime real (`CLM-0025`, `EXP-0009`); `harvester:active`, estado
  ativo por jogador, hook de quebra server-side, e servidor dedicado
  com a mecânica de gameplay do Harvester: ainda não implementados —
  ver `NEXT_ACTIONS.md`.

## ADR 0002 e ADR 0003

ADR 0002 (hook de quebra) permanece `Proposed` — **não aceita**.

A arquitetura de dois adaptadores e um coordenador comum é candidata a
experimentos mínimos. A fonte pinada demonstra que a StationAPI modifica os
dois métodos candidatos, mas a unicidade, a cobertura de runtime e os
injection points exatos ainda dependem de bytecode e execução controlada.

Readiness:

- `READY_FOR_MINIMAL_EXPERIMENT`;
- `PROVISIONAL UNTIL EXPERIMENT` para detalhes;
- não `Accepted`.

ADR 0003 (autonomia de módulos e Companion opcional):
`Accepted` — ver `docs/decisions/0003-module-autonomy-and-optional-companion.md`.
Não altera a readiness da ADR 0002 acima; são decisões independentes.

## Conhecimento e evidência

- corpus técnico:
  `../sources/TECHNICAL_REFERENCE_INDEX.md`;
- protocolo:
  `../sources/TECHNICAL_RESEARCH_PROTOCOL.md`;
- ledger:
  `../knowledge/CLAIM_INDEX.md`.

Claims são conhecimento derivado. Abra a evidência primária antes de usá-las.

`EXP-0001` é revisão retrospectiva, não uma nova execução. A evidência de
MixinExtras está separada:

- cliente: `CLM-0006`, `OBSERVED_ONCE`;
- `runServer`: `CLM-0010`, `REPRODUCED`.

## Documentos operacionais

- [CURRENT_STATE.md](CURRENT_STATE.md)
- [NEXT_ACTIONS.md](NEXT_ACTIONS.md)
- [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md)
- [MEMORY_POLICY.md](MEMORY_POLICY.md)
- [HANDOFF_STATUS.md](HANDOFF_STATUS.md)

## Regras essenciais

- sem código vanilla decompilado versionado;
- sem JARs proprietários;
- sem telemetria;
- sem caminhos pessoais em documentação pública;
- sem push/release sem autorização;
- código exato sustenta afirmações estáticas;
- bytecode sustenta injection points;
- execução controlada sustenta runtime;
- ausência em busca deve ser limitada ao universo pesquisado.

## Próxima ação

Validar em runtime real a cadeia completa, drops, e durabilidade;
autorizar e executar os dois experimentos mínimos antes de aceitar a ADR
0002; multiplayer e servidor dedicado permanecem depois disso.
