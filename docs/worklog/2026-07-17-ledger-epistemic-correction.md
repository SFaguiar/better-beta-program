# 2026-07-17 — Correção epistemológica do ledger e da ADR 0002

## Motivo

A revisão independente dos arquivos versionados encontrou confiança
excessiva em claims derivadas de mappings e Mixins da StationAPI, além de
um registro retrospectivo apresentado como experimento.

## Correções

- `CLM-0001`, `CLM-0002` e `CLM-0003` rebaixadas para
  `STRONG_INFERENCE`;
- afirmações estreitadas ao que as fontes realmente demonstram;
- `CLM-0005` limitada aos módulos efetivamente pesquisados;
- evidência MixinExtras separada:
  - cliente: `CLM-0006`, `OBSERVED_ONCE`;
  - `runServer`: `CLM-0010`, `REPRODUCED`;
- `EXP-0001` classificado como
  `RETROSPECTIVE_EVIDENCE_REVIEW`;
- auditor ampliado para validar tipos de registro, seções, links,
  relações, índice e histórico;
- protocolo atualizado para distinguir fonte, bytecode, experimento
  controlado e revisão retrospectiva;
- ADR 0002 movida de `READY_FOR_APPROVAL` para
  `READY_FOR_MINIMAL_EXPERIMENT`;
- serviço comum deixou de prometer ausência artificial de tipos Minecraft;
  a restrição correta é ausência de tipos de Mixin e de acoplamento aos
  adaptadores.

## Evidência não inventada

Nenhum hash ausente foi fabricado. Logs locais sem SHA-256 continuam
explicitamente marcados como não hasheados.

## Código

Nenhum arquivo Java, Mixin ou gameplay foi alterado.

## Próxima ação

Executar o auditor, revisar o diff e obter autorização humana para os dois
experimentos mínimos antes de aceitar a ADR.
