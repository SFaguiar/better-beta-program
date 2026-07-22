# Next Actions — Better Beta Program

## Harvester 1.0.0 — concluído, versão inicial encerrada

Harvester atingiu sua primeira versão estável (`1.0.0`, tag local
`v1.0.0`, `minecraft-b1.7.3-harvester` commit
`338b36f5ac19678d404117cb4a20f99ad0625d94`; JAR
`harvester-b1.7.3-1.0.0.jar`, SHA-256
`9a6a58825619ca5d2053c121836f27f97a866c65f31274e7535468a2f3c22fb7`), com
221 testes automatizados e 0 falhas. Isso fecha o "próximo marco técnico"
descrito abaixo (execução server-authoritative da cadeia de quebra
multiplayer), já implementado e validado no commit `3d590bb` antes desta
sessão de release e agora registrado nesta governança (`CLM-0030`,
`EXP-0012`). ADR 0002 aceita (`Revision 5`). Nenhuma etapa técnica
adicional está pendente para o Harvester nesta versão — melhorias
identificadas abaixo (rate limit configurável, GUI, servidor dedicado
fora do Loom, cobertura ampliada de lápis/redstone) movem-se para
backlog não bloqueador. **O próximo trabalho do programa pode avançar
para outro mod.**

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
- mineração em veios singleplayer (troncos generalizados + minérios por
  tag específica/fallback por identidade, gate de ferramenta
  autoritativo, toggles `harvestLogs`/`harvestOres`) implementada e
  validada em runtime real, 108 testes, 0 falhas (`CLM-0022`,
  `EXP-0007`); commitada em `minecraft-b1.7.3-harvester` `7be5980`;
- ADR 0003 (autonomia de módulos e Companion opcional) aceita;
- multiplayer opcional, tranche 1 (descoberta de suporte
  `harvester:support`, sem C2S, sem gameplay): implementada e validada
  em runtime real, 133 testes, 0 falhas (`CLM-0025`, `EXP-0009`);
  commitada em `minecraft-b1.7.3-harvester`
  `5011f0c4098ba3ddc4cdc5f23ac1c3ea77088153`. NPE de autenticação
  vanilla sob `online-mode=true` investigado e refutado como regressão
  do Harvester (`CLM-0023`, `CLM-0024`, `EXP-0008`);
- contrato de compatibilidade multiplayer validado e consolidado: um
  cliente StationAPI sem Harvester conecta normalmente a um servidor
  `CURRENT` e ignora com segurança `harvester:support` (`CLM-0027`,
  `EXP-0010`); matriz final de quatro pareamentos cliente/servidor
  documentada em `ARCHITECTURE.md`; nenhuma alteração de código
  necessária; commitado como
  `minecraft-b1.7.3-harvester` `3e45ff3a6f2c7ffb0ec6601b27a014860020b063`
  (`docs`-only);
- multiplayer opcional, tranche 2 (`harvester:active` C2S, estado ativo
  por jogador, rate limit fixo de 4/s, lifecycle determinístico de
  quatro hooks, observador de quebra server-side puramente
  observacional): implementada e validada, 194 testes, 0 falhas
  (`CLM-0028`, `EXP-0011`); ADR 0004 aceita, consolidando o protocolo de
  ativação; commitada em `minecraft-b1.7.3-harvester`
  `fb26b2b28cf4c15336187f2e51f4aaaef468224b`;
- multiplayer opcional, tranche 3 (execução server-authoritative da
  cadeia de quebra — BFS/classificação/quebra em cadeia server-side,
  guard de reentrância, pacote `game` compartilhado entre singleplayer e
  multiplayer): implementada e validada, 221 testes, 0 falhas
  (`CLM-0030`, `EXP-0012`); ADR 0002 aceita (`Revision 5`); commitada em
  `minecraft-b1.7.3-harvester` `3d590bbd5fa6b91beb23ea43c3c078018ab706ad`;
- **Harvester 1.0.0 lançado**: commit de release
  `338b36f5ac19678d404117cb4a20f99ad0625d94`, tag local `v1.0.0`, JAR
  `harvester-b1.7.3-1.0.0.jar` (SHA-256
  `9a6a58825619ca5d2053c121836f27f97a866c65f31274e7535468a2f3c22fb7`).

## Correção documental imediata

Antes de programar:

1. aplicar as correções epistemológicas do ledger;
2. executar:

```powershell
.\better-beta-program\tools\audit-knowledge-ledger.ps1 -Detailed
```

3. revisar o diff;
4. confirmar o status atual da ADR 0002 (`Accepted`, Revision 5, desde
   2026-07-22 — não presumir `Proposed` de memória);
5. fazer commits locais, sem push.

## Próxima etapa técnica

Nenhuma. Harvester está concluído para a versão inicial (`1.0.0`); todas
as três tranches de multiplayer opcional estão implementadas, validadas,
e registradas (`CLM-0025`, `CLM-0028`, `CLM-0030`); ADR 0002 e ADR 0004
estão ambas `Accepted`. A lacuna de `STRONG_INFERENCE` em troca de
dimensão (`CLM-0029`) permanece como melhoria não bloqueadora — pode ser
fechada com observação de runtime manual direta em uma sessão futura,
quando conveniente, sem bloquear o avanço do programa para outro mod.

Lacunas pontuais que não bloqueiam nem exigem retrabalho, movidas para
backlog não bloqueador: cadeia multibloco de lápis, participação
independente de redstone apagada, e drops confirmados por log
(`CLM-0022`); rate limit de ativação multiplayer configurável (hoje
fixo em 4/s); GUI de configuração; servidor dedicado em instalação
limpa fora do Loom; e o achado negativo `CLM-0026` (cliente vanilla não
completa login num servidor StationAPI atual) — dependência externa da
StationAPI, fora do escopo de correção deste repositório. A matriz de
compatibilidade multiplayer está completa e
validada (`CLM-0025`, `CLM-0026`, `CLM-0027`) — não bloqueia nem exige
retrabalho antes de iniciar o próximo marco.

## Pendências não bloqueadoras

- servidor dedicado em instalação limpa fora do Loom;
- decisão sobre `FabricMC/fabric-docs`;
- questões funcionais abertas em `OPEN_QUESTIONS.md`.

## Proibições

- sem push (nenhum push foi feito na release `1.0.0`; a tag local
  `v1.0.0` e o commit de release existem apenas localmente);
- sem rebase/amend;
- sem gameplay além do que já está implementado, validado, e lançado na
  versão `1.0.0` (mineração em veios singleplayer, e multiplayer
  opcional completo — descoberta de suporte, ativação por jogador, e
  execução server-authoritative da cadeia de quebra, tranches 1–3) sem
  nova aprovação explícita da próxima etapa;
- sem GUI de configuração (configuração via arquivo já implementada e
  validada, `CLM-0021`/`CLM-0022`);
- sem workaround de código para o NPE de autenticação vanilla sob
  `online-mode=true` (`CLM-0024`) ou para a lacuna de compatibilidade
  vanilla-cliente identificada em `CLM-0026` — ambos são comportamento
  pré-existente fora do escopo do Harvester;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
