# Current State — Better Beta Program

- Última revisão documental: 2026-07-17
- Estado observado antes deste checkpoint:
  - `better-beta-program`: `7aa3a58`
  - `minecraft-b1.7.3-harvester`: `ee127c0`
- Consulte `git rev-parse HEAD` para os HEADs atuais. Este documento não deve
  tentar declarar o commit que o contém.

## Harvester

- Branch: `port/stationapi-v2`
- Fundação de build: qualificada.
- JAR reprodutível conhecido:
  `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`.
- Runtime cliente MultiMC:
  - Babric Clean: qualificado;
  - StationAPI Baseline: qualificado;
  - Harvester Dev Test: qualificado.
- `runServer` de desenvolvimento: qualificado.
- Servidor dedicado em instalação limpa fora do Loom: pendente.
- Gameplay: não iniciado.
- `harvester.mixins.json`: sem Mixins do Harvester implementados.

## Hook de quebra

A ADR 0002 permanece `Proposed`.

A fonte pinada sustenta dois candidatos fortes:

- singleplayer:
  `SingleplayerInteractionManager.breakBlock(IIII)Z`;
- servidor:
  `ServerPlayerInteractionManager.tryBreakBlock(III)Z`.

A fonte da StationAPI demonstra que ambos contêm operações relevantes, mas
não prova unicidade de runtime nem valida definitivamente `RETURN`.

Readiness atual:

- arquitetura candidata: `READY_FOR_MINIMAL_EXPERIMENT`;
- injector, captura e prioridade: `PROVISIONAL UNTIL EXPERIMENT`;
- ADR aceita: não.

## Ledger

O ledger permanece em `docs/knowledge/`, com correções epistemológicas:

- `CLM-0001`, `CLM-0002` e `CLM-0003`: `STRONG_INFERENCE`;
- `CLM-0005`: escopo negativo limitado aos módulos pesquisados;
- `CLM-0006`: uma observação cliente, `OBSERVED_ONCE`;
- `CLM-0010`: três logs `runServer`, `REPRODUCED`;
- `EXP-0001`: `RETROSPECTIVE_EVIDENCE_REVIEW`, não experimento novo.

O auditor verifica estrutura e coerência, não verdade.

## Bloqueios e pendências

Bloqueiam aceitar a ADR:

- dois experimentos mínimos controlados ainda não executados;
- ausência de bytecode preservado dos métodos candidatos;
- cobertura e unicidade dos hooks não observadas em runtime.

Não bloqueiam os probes:

- servidor dedicado limpo fora do Loom;
- decisão sobre aquisição local de `fabric-docs`.

## Próxima ação

1. revisar e commitar as correções documentais;
2. obter autorização humana para os dois probes;
3. executar Experimento A e B sem gameplay;
4. revisar a ADR com os resultados;
5. só então decidir `Accepted`, revisão ou substituição.
