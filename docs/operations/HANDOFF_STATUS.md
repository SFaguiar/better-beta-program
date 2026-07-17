# Handoff Status

## Metadata
- Data: 2026-07-16
- Agente: Antigravity
- Workspace: %USERPROFILE%\Software\minecraft_modding
- Objetivo: Criar uma memória operacional persistente, concisa e versionável, resistente a compactações e trocas de agente, sem armazenar chain of thought ou material sensível.

## Estado inicial deste checkpoint
- Repositório do Harvester no HEAD `f901a746f4271bb91fb5d4ca48d36e7e9cb993f1`,
  working tree limpa.
- Repositório `better-beta-program` no HEAD
  `1b27cea805f6718cecf1f1abf28782d33075ba06`, working tree limpa, ahead of
  `origin/main` por 12 commits.
- Bundle moderno do Harvester desatualizado (não incluía o commit de evidência
  do Dev Test).

## Trabalho realizado
1. **Busca somente-leitura de evidência local**: localizados os logs de
   cliente reais da instância `b1.7.3 - Harvester Dev Test` no MultiMC
   (não localizados anteriormente). Confirmadas via log: versões de mod,
   entrypoints comum e cliente, e dois dos quatro warnings originalmente
   reportados (`Shift.BY` Mixin, metadata não SemVer de `unsafeevents`).
   Dois warnings (JInput/Windows 11; tentativa de acesso a S3) não foram
   encontrados nos logs capturados — reclassificados `INCONCLUSIVE`, não
   refutados.
2. **Evidência sanitizada complementada**: atualizado
   `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`
   distinguindo `PROVEN` (log) de `PROVEN — confirmação direta do operador`
   (fato visual). Hashes dos logs brutos registrados; logs brutos não
   versionados.
3. **Build revalidado**: `clean check build` no novo HEAD do Harvester
   (`f8190a8`), hash do JAR idêntico.
4. **Bundle recriado**: `harvester-full.bundle` recriado e verificado,
   incluindo o commit de evidência; hash anterior preservado como
   `SUPERSEDED` no novo worklog.
5. **Memória operacional atualizada**: `CURRENT_STATE.md` e este
   `HANDOFF_STATUS.md` atualizados com HEADs finais e hash final do bundle.
6. **Novo worklog**: criado
   `better-beta-program/docs/worklog/2026-07-16-harvester-dev-test-evidence-completion.md`.
7. **Fase B (pesquisa do hook de quebra de bloco)**: iniciada nesta sessão —
   ver seção "Próxima ação exata" e o worklog/documento de recomendação
   correspondentes, se já criados no momento da leitura deste handoff.

## Comandos relevantes
```powershell
$env:JAVA_HOME="C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot"
.\gradlew.bat clean check build
git bundle create harvester-full.bundle --all
git bundle verify harvester-full.bundle
```

## Arquivos criados neste checkpoint
- `better-beta-program\docs\worklog\2026-07-16-harvester-dev-test-evidence-completion.md`

## Arquivos modificados neste checkpoint
- `minecraft-b1.7.3-harvester\docs\test-evidence\2026-07-16-harvester-dev-test-multimc.md`
- `better-beta-program\docs\operations\CURRENT_STATE.md`
- `better-beta-program\docs\operations\HANDOFF_STATUS.md` (este arquivo)
- `HANDOFF_STATUS.md` (raiz local, fora do Git)
- `_legacy\harvester-backups\harvester-full.bundle` (recriado)

## Arquivos removidos
Nenhum.

## Git

### better-beta-program
- Branch: `main`
- Estado observado antes deste checkpoint:
  HEAD: `1b27cea805f6718cecf1f1abf28782d33075ba06`
  Para consultar o HEAD atual: `git rev-parse HEAD`
  (este documento é versionado no próprio repositório; o commit que o grava
  necessariamente avança o HEAD para além do valor acima — não declarar um HEAD
  definitivo aqui.)
- Working tree antes deste checkpoint: Limpa
- Commits locais deste checkpoint:
  - `45b5ced42957044364ec3f415e5c91f40a5d17e9` (`docs: record Harvester Dev Test evidence completion and bundle recreation`)

### minecraft-b1.7.3-harvester
- Branch: `port/stationapi-v2`
- HEAD: `f8190a80fd438274023a842a294c3b5fb7963482` (repositório externo a este
  documento — não sofre do problema de autorreferência)
- Working tree: Limpa
- Commit local deste checkpoint:
  - `f8190a80fd438274023a842a294c3b5fb7963482` (`docs: complement Harvester Dev Test evidence with real client logs`)
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`

## Build
- Revalidado offline com Java 17 Temurin no commit HEAD `f8190a8`.
- Tempo de compilação: 13s.
- Resultado: Sucesso (`BUILD SUCCESSFUL`).
- SHA-256 do JAR idêntico ao de builds anteriores — reprodutibilidade
  reconfirmada neste terceiro HEAD.

## Testes
- **Compilação e Verificação Gate**: Passou via Gradle Wrapper, revalidado no
  HEAD `f8190a8`.
- **Runtime no Jogo / MultiMC**:
  - `b1.7.3 - Babric Clean`: **PROVEN** (confirmação direta do operador — menu
    alcançado, sem falha bloqueadora de loader; sem log de cliente
    preservado).
  - `b1.7.3 - StationAPI Baseline`: **PROVEN** (confirmação direta do operador —
    menu alcançado, sem falha bloqueadora de Mixin/metadata; sem log de
    cliente preservado).
  - `b1.7.3 - Harvester Dev Test` (client): **PROVEN**, agora com log de
    cliente real localizado e hasheado (não versionado) — common/client
    entrypoints, versões de mod, e dois dos quatro warnings confirmados por
    linha de log; dedicated-server entrypoint ausente como esperado; ver
    `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`.
  - Ciclo de vida do mundo (criação, salvamento, reabertura na mesma sessão e
    após reinício) e mensagem exata de exit code: **PROVEN — confirmação
    direta do operador** (fatos visuais, não narrados pelo texto do log;
    corroborados por timestamps do diretório de save).
  - Warnings JInput/Windows 11 e tentativa de acesso a S3: **INCONCLUSIVE**
    (relatados pelo operador, não encontrados nos logs de cliente capturados).
  - Servidor dedicado via Gradle/Loom `runServer`: **PROVEN** (ver
    `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - Servidor dedicado em instalação limpa fora do Loom: **PENDENTE** (não
    bloqueador para a próxima etapa técnica).

## Artefatos e hashes
- Artefato compilado: `harvester-b1.7.3-2.0.0-alpha.1.jar`
  - SHA-256: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67` (4.793 bytes).

## Backups
Arquivos em `%USERPROFILE%\Software\minecraft_modding\_legacy\harvester-backups` e seus hashes SHA-256:
- `harvester-full.bundle`: `32C9F351196C8373452745CE084E26042B998F74597011196F4F0D66D68A94B9`
  (recriado neste checkpoint para incluir o commit de evidência com logs reais
  do Harvester Dev Test; `git bundle verify` confirmou histórico completo, 5
  refs. Hash anterior —
  `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1` —
  `SUPERSEDED`; hashes ainda mais antigos —
  `43E60382E3CAD369BDFB977ADF4BF57ED669246EB9AA04FA066EF7E0745394C5` e
  `9E32924F950371C4A96FE97DB8B0A1C6C8B42C6E437B30B47BA344927EE37787` —
  também `SUPERSEDED`; ver worklogs de correção anteriores.)
- `harvester-precommit-staged.patch`: `E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855` (patch vazio)
- `harvester-precommit-status.txt`: `6947902608552EB8854725ABAC4AD7DCAF3FBADAAFF70966FDAE484162B2EFCB`
- `harvester-precommit-working-tree.patch`: `1A14E405FB1081AA68961A75C492FD43897E468844AD09B0B3125D2BC7384F76`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle`: `36229A16C9B430B954FB5934AA474C4AEBAD43689B268C3B8AD223ACF6E4A05A`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle.sha256`: `2991748BD91745B9CAE70942D5A3E2D4E9AE2D6949703FE8C2BD3E7BDC3EE3B2`
- `README.md`: `1A02CBB06E243EE611DE58AFA19D3CF5E9E3D9FB40905ABA8D7B5F8EF0858152`

## Evidências
- O build do Gradle é offline, reprodutivo e gera o mesmo hash em execuções
  sucessivas, agora reconfirmado em três HEADs distintos.
- Verificação do Git bundle legado foi efetuada e passou com sucesso; o
  bundle moderno foi recriado e reverificado neste checkpoint.
- Logs de cliente reais do MultiMC localizados via busca somente-leitura,
  hasheados localmente, não versionados.

## Conclusões
- **PROVEN**: O build do mod compila com sucesso a partir do HEAD commitado
  `f8190a80fd438274023a842a294c3b5fb7963482` com a working tree limpa,
  produzindo o mesmo JAR (mesmo SHA-256) que builds anteriores.
- **PROVEN**: A integridade do backup do histórico legado (ModLoader `v1.0.0`) está garantida por meio do bundle privado verificado.
- **STRONG_INFERENCE**: A substituição do facade SLF4J pelo Log4j impede warnings de inicialização de log em servidores dedicados e clientes.
- **PROVEN**: mod versions, entrypoints comum e cliente, e dois dos quatro
  warnings do `Harvester Dev Test` confirmados por log real de cliente.
- **PROVEN** (confirmação direta do operador): `Babric Clean` e
  `StationAPI Baseline` chegaram ao menu; ciclo de vida do mundo do
  `Harvester Dev Test` e mensagem exata de exit code (fatos visuais).
- **INCONCLUSIVE**: dois dos quatro warnings do `Harvester Dev Test`
  (JInput/Windows 11; tentativa de acesso a S3) não encontrados no log
  capturado — não refutados; ausência completa de warnings em `Babric
  Clean`/`StationAPI Baseline` permanece sem log para checar.
- **PROVEN**: o servidor de desenvolvimento via Gradle/Loom `runServer` carregou
  StationAPI e os entrypoints comum/servidor do Harvester, atingiu `Done`,
  processou `stop`, salvou chunks e encerrou normalmente.
- **PENDING**: o comportamento do servidor dedicado em instalação limpa fora
  do Loom permanece pendente (não bloqueador); a compatibilidade profunda com
  saves e mods de terceiros também permanece pendente.
- **Não iniciado**: funcionalidades de gameplay do Harvester.

## Riscos
- Risco de conflito de Mixins não detectado em tempo de compilação — ver
  matriz de candidatos da Fase B para riscos concretos identificados contra
  Mixins já existentes na StationAPI.
- Risco de discrepância de log e dependências em servidor dedicado fora do
  Loom (ainda não testado).

## Ações humanas pendentes
- Autenticação de credenciais via `gh auth login`.
- Qualificação do servidor dedicado em instalação limpa fora do Loom (não
  bloqueador para a próxima etapa técnica).
- Aprovação humana da recomendação arquitetural da Fase B antes de qualquer
  implementação de hook.

## Próxima ação exata
A Fase A (preservação do checkpoint) está concluída. A Fase B (investigação
do hook de quebra de bloco, Stage 0) foi realizada nesta mesma sessão — ver
o worklog e documento de recomendação da Fase B para a matriz de candidatos,
recomendação arquitetural, riscos e plano do experimento mínimo. **Nenhuma
implementação de Mixin ou gameplay foi realizada.** A próxima ação depende de
aprovação humana da recomendação antes de qualquer código.

## Proibições para o próximo agente
- **PROIBIDO** fazer push para repositórios remotos.
- **PROIBIDO** criar ou publicar releases oficiais.
- **PROIBIDO** implementar mecânicas de gameplay do Harvester nesta etapa —
  apenas pesquisa e seleção do hook.
- **PROIBIDO** utilizar Prism Launcher.
