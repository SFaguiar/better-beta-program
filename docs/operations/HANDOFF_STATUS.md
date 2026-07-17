# Handoff Status

## Metadata
- Data: 2026-07-17
- Agente: Claude Code
- Workspace: %USERPROFILE%\Software\minecraft_modding
- Objetivo: (1) Fechar as últimas lacunas de integridade do corpus técnico
  de referência sinalizadas pela auditoria do checkpoint anterior (página
  wiki do Mixin não recuperável no NTFS, divergências de manifesto, um bug
  de documentação em `MAPPING_GUIDE.md`, parecer pendente sobre
  `FabricMC/fabric-docs`); (2) reler tecnicamente a ADR 0002 (hook de
  quebra de bloco, dois adaptadores de Mixin) contra o corpus agora
  corretamente pinado. Nenhum gameplay, Mixin, ou mudança de comportamento
  do Harvester foi implementada. A ADR 0002 não foi aprovada — permanece
  `Status: Proposed (Revision 3)`; a decisão de `Accepted` continua
  exclusiva do proprietário.

## Estado inicial deste checkpoint
- Repositório do Harvester no HEAD `ee127c06c4377114dad54fcb9431a80fb6bf04a1`,
  working tree limpa.
- Repositório `better-beta-program` no HEAD
  `7eb4757f723fe1f67e7b91c3100ac3b32f1e570b`, working tree limpa, ahead of
  `origin/main` por 25 commits.
- Auditoria inicial (`audit-reference-corpus.ps1 -Detailed`) confirmou 15
  checkouts, todos os 9 `APLICÁVEL DIRETAMENTE` corretamente pinados,
  nenhum JAR/cache/credencial. Três achados adicionais motivaram a Fase A
  desta tarefa: `docs/mixin-wiki` "dirty" com a exclusão esperada da página
  não representável em NTFS; `REFERENCE_MANIFEST.md` listando dois
  checkouts (`babric/prism-instance`, `researched-mods`) sem entrada
  correspondente em `TECHNICAL_REFERENCE_INDEX.md`; um bug real em
  `MAPPING_GUIDE.md` (citava um arquivo de mappings que não existe no
  commit pinado).

## Trabalho realizado

### Fase A — saneamento do corpus

1. **Mirror bare do Mixin wiki**: criado via `git clone --mirror` a partir
   do checkout local já existente (sem nova aquisição de rede), em
   `_reference/docs/mixin-wiki.mirror.git`. Sem working tree, não sofre da
   restrição de nome de arquivo do NTFS — é agora a referência canônica de
   integridade; o checkout de trabalho normal vira cópia de conveniência
   não-canônica. Verificado: HEAD idêntico ao checkout original
   (`b2a73a7af...`), blob da página problemática presente e íntegro (425
   linhas).
2. **Página recuperada**: exportada do mirror para
   `_reference/docs/mixin-wiki-recovered-pages/Flippin-Mixins-how-do-they-work.md`
   (SHA-256 confirmado idêntico ao blob original), com proveniência
   completa ao lado. **Fora de qualquer repositório Git** — a documentação
   versionada registra a proveniência e o procedimento de reconstrução,
   não o conteúdo bruto.
3. **`audit-reference-corpus.ps1` atualizado**: agora detecta mirrors bare
   separadamente e reporta o emparelhamento com o checkout de trabalho
   correspondente no resumo final. Testado com sucesso.
4. **`MAPPING_GUIDE.md` corrigido**: o commit pinado dos mappings Biny usa
   arquivos Enigma por classe (`mappings/net/...`), não um `b1.7.3.tiny`
   único (esse formato só existe no checkout de desenvolvimento, HEAD
   posterior) — confirmado por busca direta no disco.
5. **`TECHNICAL_REFERENCE_INDEX.md`**: seção da wiki do Mixin reestruturada
   em três artefatos (mirror/checkout/página recuperada); nova entrada para
   `babric/prism-instance` (config MultiMC/Babric, não uso de Prism
   Launcher). `researched-mods` **não** adicionado ao índice canônico por
   permanecer vazio — registrado apenas em `REFERENCE_MANIFEST.md`/
   `_reference/README.md` como `RESERVED SCAFFOLDING`.
6. **`FABRIC_DOCS_ACQUISITION_DECISION.md`** criado: seis modos de uso
   classificados (URL = `ALLOWED_BY_PROJECT_POLICY`; clone/snapshot local =
   `REQUIRES_EXPLICIT_OWNER_DECISION`; incorporar/redistribuir =
   `DISALLOWED_BY_PROJECT_POLICY`; material derivado = `INCONCLUSIVE`).
   Nenhuma mudança de estado para `fabric-docs` (continua pausado).

### Fase B — revisão source-grounded da ADR 0002 (Revisão 3)

Três agentes de pesquisa somente-leitura, cada um contra os checkouts
**corretamente pinados** (não `develop`/`dev/1.11`):

1. **Mixins da StationAPI**: reconfirmou `stationapi_clearCache` em ambos
   os métodos-alvo; **corrigiu** que `finishMining` não é um alvo de Mixin
   independente (é chamado de dentro de `tryBreakBlock`); encontrou três
   eventos StationAPI não mapeados antes (cobrem cálculo de dureza/
   velocidade/alcance, não a decisão de quebra).
2. **Semântica Sponge Mixin 0.8.7 / MixinExtras 0.5.0**: citou com precisão
   o mecanismo de ordenação de injectors (prioridade + ordem de registro do
   config); confirmou que `harvester.mixins.json` **já** tem
   `"injectors": {"defaultRequire": 1}` configurado; confirmou o mecanismo
   exato de conflito de `@Redirect` (perdedor silenciosamente ignorado).
3. **Fabric Loader 0.18.4 / extensão Loom da Babric (`dev/1.10`)**: `EnvType`
   tem só `CLIENT`/`SERVER`, sem conceito de servidor integrado; seleção de
   Mixin config por lado é exclusiva antes mesmo do Mixin processar
   qualquer coisa — nenhuma suposição moderna de servidor integrado
   encontrada no toolchain.

**Correção adicional por evidência de runtime real** (não apenas leitura de
código): logs já existentes localmente (não versionados, de sessões de
teste manuais anteriores) confirmam, idêntica em cliente
(`MultiMC Harvester Dev Test`) e servidor (três logs de daemon Gradle de
`runServer`), a linha `Initializing MixinExtras via
com.llamalad7.mixinextras.service.MixinExtrasServiceImpl(version=0.5.0)`.
MixinExtras `@Local` inicializa automaticamente em ambos os lados via
Fabric Loader — reclassificado de `INCONCLUSIVE` para `PROVEN`. Nenhum
bootstrap manual (`IMixinConfigPlugin`/`MixinExtrasBootstrap.init()`) é
proposto, por não haver falha reproduzida que demonstre necessidade.

ADR 0002 atualizada para **Revisão 3**: readiness `READY_FOR_APPROVAL` para
a arquitetura de dois adaptadores + serviço de domínio comum,
`PROVISIONAL UNTIL EXPERIMENT` para detalhes de injeção que dependem de
bytecode/runtime (pontos exatos, prioridades, captura de estado, `@Local`).
`ADR_0002_SOURCE_READINESS.md` atualizado de `PARTIALLY_READY` para
`READY_FOR_APPROVAL`.

### Fase C — questões de paridade

`OPEN_QUESTIONS.md`: Q0002 e Q0003 reclassificadas para `PROVEN` quanto ao
fato de comportamento legado (limite inclui o bloco original; espécies de
tronco diferentes encadeiam juntas), deixando claro que só a decisão de
adoção/divergência (Alternativa B, não levantada ativamente) permanece do
proprietário. Q0007 (Unbreaking) já estava `NOT_APPLICABLE`. Nenhuma outra
questão foi tocada.

## Comandos relevantes
```bash
git clone --mirror _reference/docs/mixin-wiki _reference/docs/mixin-wiki.mirror.git
git --git-dir=_reference/docs/mixin-wiki.mirror.git cat-file -p <blob> > <arquivo-recuperado>
powershell -File better-beta-program/tools/audit-reference-corpus.ps1 [-Detailed]
```

## Arquivos criados neste checkpoint
- `better-beta-program\docs\research\FABRIC_DOCS_ACQUISITION_DECISION.md`
- `better-beta-program\docs\worklog\2026-07-17-adr-0002-source-grounded-review.md`
- `_reference\docs\mixin-wiki.mirror.git\` (mirror bare, fora de qualquer repositório Git)
- `_reference\docs\mixin-wiki-recovered-pages\Flippin-Mixins-how-do-they-work.md`
  e `.PROVENANCE.md` (fora de qualquer repositório Git)

## Arquivos modificados neste checkpoint
- `better-beta-program\tools\audit-reference-corpus.ps1` (detecção de
  mirrors bare)
- `better-beta-program\docs\sources\TECHNICAL_REFERENCE_INDEX.md`
- `better-beta-program\docs\sources\REFERENCE_MANIFEST.md`
- `better-beta-program\docs\sources\MAPPING_GUIDE.md`
- `_reference\README.md` (fora de qualquer repositório Git)
- `better-beta-program\docs\decisions\0002-block-break-hook-selection.md`
  (Revisão 3)
- `better-beta-program\docs\research\ADR_0002_SOURCE_READINESS.md`
  (`PARTIALLY_READY` → `READY_FOR_APPROVAL`)
- `better-beta-program\docs\operations\OPEN_QUESTIONS.md` (Q0002/Q0003)
- `better-beta-program\docs\operations\CURRENT_STATE.md`
- `better-beta-program\docs\operations\NEXT_ACTIONS.md`
- `better-beta-program\docs\operations\HANDOFF_STATUS.md` (este arquivo)
- `PROJECT_MEMORY.md` (raiz e canônico)
- `HANDOFF_STATUS.md` (raiz local, fora do Git)

## Arquivos removidos
Nenhum.

## Git

### better-beta-program
- Branch: `main`
- Estado observado antes deste checkpoint:
  HEAD: `7eb4757f723fe1f67e7b91c3100ac3b32f1e570b`
  Para consultar o HEAD atual: `git rev-parse HEAD`
  (este documento é versionado no próprio repositório; o commit que o grava
  necessariamente avança o HEAD para além do valor acima — não declarar um
  HEAD definitivo aqui.)
- Working tree antes deste checkpoint: Limpa
- Commits locais deste checkpoint: ver a seção "Commits locais" no
  `HANDOFF_STATUS.md` da raiz (não versionado), preenchida após todos os
  commits serem criados.

### minecraft-b1.7.3-harvester
- Branch: `port/stationapi-v2`
- HEAD: `ee127c06c4377114dad54fcb9431a80fb6bf04a1` (repositório externo a
  este documento — **inalterado** nesta tarefa; nenhum commit foi feito no
  Harvester).
- Working tree: Limpa.
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`

## Build
Nenhum build foi executado nesta tarefa (sem mudança de código do
Harvester). Último build revalidado permanece o do checkpoint anterior, HEAD
`f8190a8`, hash do JAR `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`.

## Testes
Nenhum teste de runtime foi executado nesta tarefa. O script de auditoria
atualizado foi executado como teste funcional de si mesmo (modo padrão),
confirmando a detecção correta do mirror bare e seu emparelhamento com o
checkout de trabalho.

## Artefatos e hashes
Nenhum artefato do Harvester foi recompilado nesta tarefa. Hash do JAR
vigente inalterado.

## Backups
Nenhuma mudança — `harvester-full.bundle` permanece no estado do checkpoint
anterior (HEAD do Harvester inalterado).

## Evidências
- Blob da página wiki recuperada: `4b966a7bc1e6b66970167c8ec171f8191a91497a`,
  SHA-256 `73b99ea011a37019064e34da836166df70d53ff222c42ef7aca939ceaa416f1c`
  (idêntico antes/depois da exportação).
- MixinExtras auto-init confirmado por log real: cliente
  (`%USERPROFILE%\Software\MultiMC\instances\b1.7.3 - Harvester Dev Test\.minecraft\logs\latest.log`,
  linha 59) e servidor (três logs de daemon Gradle distintos em
  `_downloads\gradle-home\daemon\8.12.1\`, cada um confirmado como execução
  `runServer` real).
- Cada afirmação da ADR revisada cita arquivo/linha exatos dentro dos
  checkouts pinados (`_reference/platform/...`), não `develop`/`dev/1.11`.

## Conclusões
- **PROVEN**: as 5 afirmações da ADR listadas como pendentes de
  revalidação foram todas reconfirmadas contra os checkouts corretamente
  pinados, sem contradição.
- **PROVEN**: `finishMining` é subordinado a `tryBreakBlock`, não um alvo
  independente (correção da matriz anterior).
- **PROVEN**: MixinExtras `@Local` inicializa automaticamente em ambos os
  lados (evidência de log real, cliente e servidor).
- **PROVEN**: `harvester.mixins.json` já tem `defaultRequire: 1` e os
  arrays `client`/`server` separados.
- **REFUTED** (reafirmado): premissa de que um único hook servidor cobre
  singleplayer e multiplayer/servidor dedicado.
- **Não iniciado**: qualquer implementação de gameplay ou Mixin.

## Riscos
- Bytecode/fontes mapeadas reais dos dois métodos-alvo continuam não
  gerados (`_reference/local-generated/` vazio) — pré-condição já atribuída
  aos experimentos mínimos, não a esta revisão textual.
- `FabricMC/fabric-docs` continua pausado, aguardando decisão do
  proprietário.
- Separação exata de tasks Gradle `runClient`/`runServer` não citável linha
  a linha (vive no binário do Loom) — não afeta a conclusão de separação de
  lado, já `PROVEN` pelo Fabric Loader/Mixin.

## Ações humanas pendentes
- Aprovação explícita da ADR 0002 (`Status: Proposed` → `Accepted`).
- Decisão sobre adquirir `FabricMC/fabric-docs` (modos 2/3 de
  `FABRIC_DOCS_ACQUISITION_DECISION.md`).
- Autenticação de credenciais via `gh auth login` (pendência anterior).
- Qualificação do servidor dedicado em instalação limpa fora do Loom
  (pendência anterior, não bloqueadora).

## Próxima ação exata
Aprovação humana explícita da ADR 0002. Só então a execução de um dos dois
experimentos mínimos independentes (singleplayer ou multiplayer) — nenhum
executado nesta tarefa.

## Proibições para o próximo agente
- **PROIBIDO** fazer push para repositórios remotos.
- **PROIBIDO** criar ou publicar releases oficiais.
- **PROIBIDO** implementar gameplay ou qualquer Mixin do Harvester.
- **PROIBIDO** mudar `Status:` da ADR 0002 para `Accepted` sem aprovação
  humana explícita.
- **PROIBIDO** clonar `FabricMC/fabric-docs` sem decisão humana explícita
  sobre a licença CC BY-NC-SA 4.0.
- **PROIBIDO** utilizar Prism Launcher.
