# Next Actions — Better Beta Program

## Harvester `1.0.0` — release final publicada (2026-07-24)

**Supera a seção seguinte** ("Harvester 1.0.0 — designação de release
final `SUPERSEDED`; agora `1.0.0-beta.1`"). O backlog obrigatório de 8
itens listado ali ("## Próxima etapa técnica" abaixo) foi implementado,
testado (279 testes automatizados, 0 falhas), validado em runtime manual
(10/10 `PASS`, conforme declarado pelo proprietário na autorização desta
release), e publicado como a versão final `1.0.0`:

- commit final de `main`: `932a6bfb7141a74fe70ad83461285e0310bf2a8c`;
- tag `v1.0.0`; GitHub Release:
  https://github.com/SFaguiar/minecraft-b1.7.3-harvester/releases/tag/v1.0.0;
- JAR `harvester-b1.7.3-1.0.0.jar`, SHA-256
  `15d5de139fa02b8b4a96b7c1716a322ec833e0602014645f3d207cb6bbe686ef`;
- licença `0BSD` para o código próprio, autorizada pelo proprietário
  (`docs/decisions/0004-ownership-and-0bsd-authorization.md`);
- `v1.0.0-beta.1` (tag e prerelease) preservada sem alteração.

Nenhum item do backlog obrigatório abaixo permanece pendente. As
proibições de push/tag/release desta seção que se referiam
especificamente a essa `1.0.0` pendente estão satisfeitas por esta
publicação, explicitamente autorizada pelo proprietário para esta tarefa
— isso não generaliza para pushes, tags, ou releases futuras sem nova
autorização explícita.

## Harvester 1.0.0 — designação de release final `SUPERSEDED`; agora `1.0.0-beta.1` (histórico, ver seção acima)

A entrada anterior desta seção ("Harvester atingiu sua primeira versão
estável `1.0.0`... o próximo trabalho do programa pode avançar para
outro mod") está **`SUPERSEDED`**. A versão `1.0.0` não é mais
considerada final. A tag local `v1.0.0` (nunca publicada remotamente) foi
removida; o estado atual foi republicado como **`1.0.0-beta.1`**
(`minecraft-b1.7.3-harvester` tag `v1.0.0-beta.1`, commit
`e71d9b849ebb279600d81ba596df69d727da6753`; JAR
`harvester-b1.7.3-1.0.0-beta.1.jar`, SHA-256
`7a2dd72e286cd64acc10ef36979015f9e4e35029654e247fa914da80ada78e61`), na
mesma sessão em que foi publicada no GitHub como pre-release.

Não superado por esta reabertura: os 221 testes automatizados, a
evidência técnica (`CLM-0030`/`EXP-0012`, tranche 3), e a ADR 0002
(`Accepted`, Revision 5) — todos permanecem válidos. Superado
exclusivamente: a conclusão de que essa era a versão **final/estável** e
de que o programa poderia avançar para outro mod. Ver
`minecraft-b1.7.3-harvester/docs/PRE_RELEASE_HANDOFF.md` para o backlog
completo de ajustes obrigatórios antes de uma versão `1.0.0` final —
resumido em "## Próxima etapa técnica" abaixo.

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
- **Harvester 1.0.0 lançado localmente** (designação de release final
  posteriormente `SUPERSEDED` — ver seção no topo deste documento):
  commit `338b36f5ac19678d404117cb4a20f99ad0625d94`, tag local `v1.0.0`
  (removida), JAR `harvester-b1.7.3-1.0.0.jar` (SHA-256
  `9a6a58825619ca5d2053c121836f27f97a866c65f31274e7535468a2f3c22fb7`);
- **Harvester republicado e publicado no GitHub como `1.0.0-beta.1`**:
  commit `e71d9b849ebb279600d81ba596df69d727da6753`, tag `v1.0.0-beta.1`,
  JAR `harvester-b1.7.3-1.0.0-beta.1.jar` (SHA-256
  `7a2dd72e286cd64acc10ef36979015f9e4e35029654e247fa914da80ada78e61`); 221
  testes, 0 falhas; `docs/PRE_RELEASE_HANDOFF.md` criado, registrando o
  backlog obrigatório antes de uma versão `1.0.0` final.
- **Backlog obrigatório de 8 itens implementado, testado, e publicado
  como a release final `1.0.0`** (2026-07-24, ver seção no topo deste
  documento): commit final de `main`
  `932a6bfb7141a74fe70ad83461285e0310bf2a8c`, tag `v1.0.0`, JAR
  `harvester-b1.7.3-1.0.0.jar` (SHA-256
  `15d5de139fa02b8b4a96b7c1716a322ec833e0602014645f3d207cb6bbe686ef`); 279
  testes, 0 falhas; 10/10 gate de runtime manual `PASS`; licença `0BSD`
  autorizada pelo proprietário; `v1.0.0-beta.1` preservada sem alteração.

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
5. fazer commits locais; push somente mediante autorização explícita do
   proprietário para a tarefa específica em questão (ex.: a publicação
   de `1.0.0-beta.1` nesta mesma sessão foi explicitamente autorizada —
   isso não generaliza para push automático em sessões futuras).

## Próxima etapa técnica (histórico — backlog concluído em 2026-07-24)

**Este backlog de 8 itens foi concluído, testado, e publicado como a
release final `1.0.0` em 2026-07-24 (ver seção no topo deste
documento).** Lista preservada abaixo como registro histórico do
planejamento original — nenhum item permanece pendente.

Backlog obrigatório antes de uma versão `1.0.0`
final poder ser declarada (detalhe completo em
`minecraft-b1.7.3-harvester/docs/PRE_RELEASE_HANDOFF.md`; **nenhum item
abaixo está planejado em detalhe arquitetural** — cada um precisa de sua
própria decisão de design antes de qualquer implementação começar, sem
exceção):

1. investigar e implementar integração adequada com a solução de
   configuração gráfica disponível para Babric/StationAPI (ativação,
   tecla configurável, limites, categorias, configurações relevantes);
2. consolidar os drops da cadeia — combinar pilhas compatíveis, respeitar
   o tamanho máximo normal, surgir no bloco originalmente quebrado pelo
   jogador, preservando o cálculo vanilla de drop por bloco;
3. exigir ferramenta correspondente — troncos somente com machado, mão
   não ativa a cadeia de árvores;
4. permitir habilitar/desabilitar categorias e blocos específicos
   individualmente;
5. adicionar terra e cascalho subterrâneos, somente com pá — detecção de
   subsolo ainda sem decisão arquitetural;
6. adicionar folhas, somente com tesoura;
7. adicionar plantações completamente maduras, somente com enxada, nunca
   imaturas;
8. auditar outros gaps realmente relevantes antes da versão estável, sem
   expansão arbitrária de escopo.

Trabalho técnico já concluído e **não reaberto** por esta lista: as três
tranches de multiplayer opcional (`CLM-0025`, `CLM-0028`, `CLM-0030`);
ADR 0002 e ADR 0004, ambas `Accepted`. A lacuna de `STRONG_INFERENCE` em
troca de dimensão (`CLM-0029`) permanece como melhoria não bloqueadora —
pode ser fechada com observação de runtime manual direta quando
conveniente, sem bloquear os itens acima.

Lacunas pontuais que não bloqueiam nem exigem retrabalho, permanecendo em
backlog não bloqueador (distinto do backlog obrigatório acima): cadeia
multibloco de lápis, participação independente de redstone apagada, e
drops confirmados por log via assert automatizado (`CLM-0022`); servidor
dedicado em instalação limpa fora do Loom; e o achado negativo
`CLM-0026` (cliente vanilla não completa login num servidor StationAPI
atual) — dependência externa da StationAPI, fora do escopo de correção
deste repositório. O rate limit de ativação multiplayer configurável
(hoje fixo em 4/s) pode naturalmente ser resolvido junto do item 1
acima. A matriz de compatibilidade multiplayer está completa e validada
(`CLM-0025`, `CLM-0026`, `CLM-0027`) — não bloqueia nem exige retrabalho
antes do backlog acima.

## Pendências não bloqueadoras

- servidor dedicado em instalação limpa fora do Loom;
- decisão sobre `FabricMC/fabric-docs`;
- questões funcionais abertas em `OPEN_QUESTIONS.md`.

## Proibições

- sem push além do explicitamente autorizado para a tarefa específica em
  questão — cada sessão de push/release precisa da sua própria
  autorização explícita do proprietário, sem generalização automática
  para sessões futuras (a publicação de `1.0.0-beta.1` em 2026-07-22 e a
  publicação da release final `1.0.0` em 2026-07-24, incluindo branch
  `release/1.0.0`, PR, squash merge em `main`, e tag `v1.0.0`, foram cada
  uma explicitamente autorizadas para aquela sessão específica);
- **correção (2026-07-24)**: a proibição anterior de "nunca recriar a tag
  `v1.0.0`" está superada — aplicava-se à tag local de uma release ainda
  não publicada remotamente; a tag `v1.0.0` foi legitimamente criada e
  publicada em 2026-07-24, sob autorização explícita do proprietário,
  como a versão final real (backlog completo, 279 testes, gate manual
  10/10). Não recriar nem mover `v1.0.0` novamente sem nova causa
  documentada; `v1.0.0-beta.1` permanece intocada;
- sem force-push, sem rebase/amend;
- o backlog obrigatório antigo listado em "## Próxima etapa técnica"
  (integração de configuração gráfica, consolidação de drops, gate de
  ferramenta para troncos, toggles por categoria/bloco, terra/cascalho,
  folhas, plantações maduras) foi implementado e publicado em `1.0.0`
  (2026-07-24) — esta proibição não se aplica mais a esses itens
  especificamente; continua válida para qualquer gameplay **novo**, além
  do já implementado e validado, sem nova aprovação explícita;
- sem gameplay além do que já está implementado e validado (mineração em
  veios singleplayer, e multiplayer opcional completo — tranches 1–3)
  sem nova aprovação explícita;
- sem workaround de código para o NPE de autenticação vanilla sob
  `online-mode=true` (`CLM-0024`) ou para a lacuna de compatibilidade
  vanilla-cliente identificada em `CLM-0026` — ambos são comportamento
  pré-existente fora do escopo do Harvester;
- sem bootstrap manual de MixinExtras sem falha reproduzida.
