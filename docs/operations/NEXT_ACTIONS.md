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
  (`docs`-only).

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

A tranche 1 do multiplayer opcional (descoberta de suporte) está
implementada e validada (`CLM-0025`). A próxima tranche, ainda não
iniciada, requer nova aprovação explícita de escopo antes de começar:

1. implementar `harvester:active` (C2S) — pacote cliente→servidor de
   transição de estado, só após `SUPPORT_AVAILABLE_ENABLED`;
2. criar o estado transitório por jogador (`Map<ServerPlayerEntity,
   HarvesterPlayerState>`, identidade por instância — decisão já
   `PROVEN_WITHIN_SCOPE`, ver "Per-player server state (design)" em
   `ARCHITECTURE.md`);
3. aplicar o rate limit fixo de 4 transições/s/jogador (já `DECIDED`,
   não configurável nesta versão);
4. validar a limpeza de lifecycle (login, disconnect, respawn, mudança
   de dimensão) em runtime real;
5. observar o hook `ServerPlayerInteractionManager.tryBreakBlock`
   (log apenas, sem executar cadeia) — Spike 7 da lista "Minimal
   experiments" em `ARCHITECTURE.md`, ainda não executado;
6. criar a ADR dedicada de multiplayer somente após o passo 5 ser
   validado em runtime real — ADR 0002 permanece como está até lá.

Lacunas pontuais que não bloqueiam esta próxima tranche: cadeia
multibloco de lápis, participação independente de redstone apagada, e
drops confirmados por log (`CLM-0022`); e o achado negativo `CLM-0026`
(cliente vanilla não completa login num servidor StationAPI atual) —
dependência externa da StationAPI, fora do escopo de correção deste
repositório. A matriz de compatibilidade multiplayer está completa e
validada (`CLM-0025`, `CLM-0026`, `CLM-0027`) — não bloqueia nem exige
retrabalho antes de iniciar a próxima tranche.

## Pendências não bloqueadoras

- servidor dedicado em instalação limpa fora do Loom;
- decisão sobre `FabricMC/fabric-docs`;
- questões funcionais abertas em `OPEN_QUESTIONS.md`.

## Proibições

- sem push ou release;
- sem rebase/amend;
- sem gameplay além da mineração em veios (troncos e minérios) e da
  descoberta de suporte multiplayer (tranche 1, sem C2S) já
  implementadas e validadas por build/testes/runtime, sem nova
  aprovação explícita da próxima etapa;
- sem GUI de configuração (configuração via arquivo já implementada e
  validada, `CLM-0021`/`CLM-0022`);
- sem implementar `harvester:active` (C2S), estado ativo por jogador,
  hook de quebra server-side, ou BFS server-side — a próxima etapa
  técnica lista a ordem de implementação exigida, ainda não iniciada;
- sem mudar a ADR 0002 para `Accepted` antes do hook de quebra
  server-side ser observado em runtime real (passo 5 da próxima etapa
  técnica);
- sem workaround de código para o NPE de autenticação vanilla sob
  `online-mode=true` (`CLM-0024`) ou para a lacuna de compatibilidade
  vanilla-cliente identificada em `CLM-0026` — ambos são comportamento
  pré-existente fora do escopo do Harvester;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
