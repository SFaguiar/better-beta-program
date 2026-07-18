# Next Actions — Better Beta Program

## Concluído

- fundação de build qualificada;
- três gates cliente MultiMC concluídos;
- `runServer` de desenvolvimento concluído;
- corpus técnico pinado estabelecido;
- arquitetura de dois adaptadores identificada como candidata;
- ledger e auditor criados;
- gameplay singleplayer iniciado: keybinding de ativação, observador de
  quebra, descoberta BFS (`BlockTags.LOGS`, 26 vizinhos), quebra
  adicional, e cadeia completa de candidatos — implementados e
  validados por build e testes automatizados;
- configuração autônoma (`config/harvester.properties`: `enabled`,
  `maxChain` com teto de 100, `neighborhood`, `diagnosticLogging`)
  implementada e validada em runtime real, 69 testes, 0 falhas
  (`CLM-0021`, `EXP-0006`); commitada em `minecraft-b1.7.3-harvester`
  `8fdcbd5`;
- ADR 0003 (autonomia de módulos e Companion opcional) aceita.

## Correção documental imediata

Antes de programar:

1. aplicar as correções epistemológicas do ledger;
2. executar:

```powershell
.\better-beta-program\tools\audit-knowledge-ledger.ps1 -Detailed
```

3. revisar o diff;
4. confirmar que a ADR continua `Proposed`;
5. fazer commits locais, sem push.

## Próxima etapa técnica

Validar drops e durabilidade além do que já foi observado
incidentalmente por log (`EXP-0006`) — runtime da cadeia completa e da
configuração autônoma já validados (`CLM-0021`).

Em paralelo, solicitar autorização humana para executar dois
`CONTROLLED_EXPERIMENT` mínimos da ADR 0002.

### Experimento A — singleplayer

- observar uma quebra concluída;
- logar exatamente uma vez;
- não alterar drops, durabilidade, mundo adicional, tecla ou configuração.

### Experimento B — servidor

- observar uma quebra autoritativa concluída;
- logar exatamente uma vez;
- não alterar gameplay;
- não implementar networking da tecla.

A autorização dos experimentos não equivale a aceitar a ADR.

## Depois dos experimentos

- promover a arquitetura a `READY_FOR_APPROVAL` se ambos sustentarem os
  candidatos;
- manter `REQUIRES_MORE_RESEARCH` se houver resultado inconclusivo;
- revisar ou substituir a ADR se algum candidato for refutado.

## Pendências não bloqueadoras

- servidor dedicado em instalação limpa fora do Loom;
- decisão sobre `FabricMC/fabric-docs`;
- questões funcionais abertas em `OPEN_QUESTIONS.md`.

## Proibições

- sem push ou release;
- sem rebase/amend;
- sem gameplay além da cadeia de troncos já implementada e validada por
  build/testes, sem nova aprovação explícita da próxima etapa;
- sem minérios ou GUI de configuração (configuração via arquivo já
  implementada e validada, `CLM-0021`);
- sem multiplayer ou servidor dedicado com a mecânica do Harvester;
- sem mudar a ADR 0002 para `Accepted` antes dos dois experimentos
  mínimos;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
