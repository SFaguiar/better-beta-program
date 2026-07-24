# Handoff Status — Better Beta Program

- Data: 2026-07-17
- Estado observado antes deste checkpoint:
  - `better-beta-program`: `7aa3a58`
  - `minecraft-b1.7.3-harvester`: `ee127c0`
- Consulte `git rev-parse HEAD` para o estado atual.
- Working trees devem ser verificadas antes de qualquer ação.

## Estado técnico

- build do Harvester qualificado;
- runtimes cliente MultiMC qualificados;
- `runServer` de desenvolvimento qualificado;
- servidor dedicado limpo fora do Loom pendente;
- gameplay não iniciado;
- nenhum Mixin do Harvester implementado.

## Correção epistemológica

O ledger foi revisado para reduzir afirmações excessivas:

- fluxo singleplayer separado: `STRONG_INFERENCE`;
- métodos candidatos client/server: `STRONG_INFERENCE`;
- busca negativa de evento limitada aos módulos pesquisados;
- MixinExtras cliente: `OBSERVED_ONCE`;
- MixinExtras `runServer`: `REPRODUCED`;
- `EXP-0001`: revisão retrospectiva, não experimento controlado.

O auditor cobre estrutura e coerência; não certifica verdade.

## ADR 0002

- Status: `Proposed (Revision 4)`.
- Arquitetura: `READY_FOR_MINIMAL_EXPERIMENT`.
- Injection points: `PROVISIONAL UNTIL EXPERIMENT`.
- Não está pronta para `Accepted`.

## Próxima ação exata

Obter autorização humana para executar:

1. probe singleplayer;
2. probe servidor.

Ambos devem apenas observar e logar uma quebra, sem gameplay.

Depois dos resultados, revisar a ADR e decidir:

- `READY_FOR_APPROVAL`;
- `REQUIRES_MORE_RESEARCH`;
- `SUPERSEDE_AND_REPLACE`.

## Proibições

- sem push/release;
- sem rebase/amend;
- sem gameplay;
- sem mudar ADR para `Accepted` antes dos probes;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
