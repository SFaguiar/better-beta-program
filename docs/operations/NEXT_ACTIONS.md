# Next Actions — Better Beta Program

## Concluído

- fundação de build qualificada;
- três gates cliente MultiMC concluídos;
- `runServer` de desenvolvimento concluído;
- corpus técnico pinado estabelecido;
- arquitetura de dois adaptadores identificada como candidata;
- ledger e auditor criados;
- gameplay não iniciado.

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

Solicitar autorização humana para executar dois
`CONTROLLED_EXPERIMENT` mínimos.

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
- sem gameplay;
- sem cadeia, keybinding, GUI ou configuração;
- sem mudar a ADR para `Accepted` antes dos experimentos;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
