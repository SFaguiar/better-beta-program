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
- gameplay e Mixins do Harvester não implementados.

## ADR 0002

A ADR permanece `Proposed`.

A arquitetura de dois adaptadores e um coordenador comum é candidata a
experimentos mínimos. A fonte pinada demonstra que a StationAPI modifica os
dois métodos candidatos, mas a unicidade, a cobertura de runtime e os
injection points exatos ainda dependem de bytecode e execução controlada.

Readiness:

- `READY_FOR_MINIMAL_EXPERIMENT`;
- `PROVISIONAL UNTIL EXPERIMENT` para detalhes;
- não `Accepted`.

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

Autorizar e executar os dois experimentos mínimos antes de aceitar a ADR.
