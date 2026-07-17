# Handoff Status

## Metadata
- Data: 2026-07-16
- Agente: Antigravity
- Workspace: %USERPROFILE%\Software\minecraft_modding
- Objetivo: Criar uma memória operacional persistente, concisa e versionável, resistente a compactações e trocas de agente, sem armazenar chain of thought ou material sensível.

## Estado inicial
- Repositório do Harvester com build qualificado e sem gameplay, no HEAD `465218d`.
- Repositório `better-beta-program` no HEAD `ac0050f`.

## Trabalho realizado
1. **Verificação de build a partir do HEAD**: Reexecutado `./gradlew.bat clean check build` com Java 17 Temurin a partir do HEAD commitado no Harvester (`7889f61`). O build passou com sucesso em 14s, produzindo o JAR idêntico com SHA-256 `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`.
2. **Cálculo de SHA-256 de Backups**: Calculados e registrados os hashes de todos os arquivos sob `_legacy\harvester-backups\`.
3. **Memória Persistente**: Criados os arquivos `PROJECT_MEMORY.md`, `.local\README.md` (e exclusão no `.gitignore`), `MEMORY_POLICY.md`, `OPEN_QUESTIONS.md`, `NEXT_ACTIONS.md`, `CURRENT_STATE.md` e a primeira entrada do `worklog/`.
4. **Comits Locais**: Comitadas as alterações de `.gitignore` no Harvester e as atualizações de memória persistente no `better-beta-program` em commits isolados.
5. **Recriação do Bundle**: Recreado e verificado `harvester-full.bundle` para conter o histórico atualizado de commits.

## Comandos relevantes
```powershell
$env:JAVA_HOME="C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot"
.\gradlew.bat clean check build
git bundle create harvester-full.bundle --all
git bundle verify harvester-full.bundle
```

## Arquivos criados
- `PROJECT_MEMORY.md` (no workspace root)
- `.local\README.md` (no workspace root)
- `better-beta-program\docs\operations\CURRENT_STATE.md`
- `better-beta-program\docs\operations\MEMORY_POLICY.md`
- `better-beta-program\docs\operations\NEXT_ACTIONS.md`
- `better-beta-program\docs\operations\OPEN_QUESTIONS.md`
- `better-beta-program\docs\worklog\2026-07-16-foundation-qualification.md`
- `better-beta-program\workspace-template\AGENTS.md`
- `better-beta-program\workspace-template\PROJECT_MEMORY.md`
- `better-beta-program\workspace-template\.local\README.md`

## Arquivos modificados
- `AGENTS.md` (no workspace root)
- `minecraft-b1.7.3-harvester\.gitignore`
- `better-beta-program\.gitignore`

## Arquivos removidos
Nenhum.

## Git

### better-beta-program
- Branch: `main`
- Estado observado antes deste checkpoint:
  HEAD: `48361f13ebca548c710750456c26ea4e7ba0c666`
  Para consultar o HEAD atual: `git rev-parse HEAD`
  (este documento é versionado no próprio repositório; o commit que o grava
  necessariamente avança o HEAD para além do valor acima — não declarar um HEAD
  definitivo aqui.)
- Working tree antes deste checkpoint: Limpa
- Commits locais conhecidos até este checkpoint:
  - `ac0050fa7b7cab05ecca8e976c9d5773904290b8` (`docs: qualify reference register and platform dependencies`)
  - `46632f852f9e6b029f064ac03f6614fb13e9d9ce` (`docs: preserve environment and handoff records`)
  - `f1c61cd673e4499d63cdca6164f9b8c0678d8a70` (`docs: establish persistent project memory`)
  - `5a579e1cc2ff708661839d1eca3c5c03d02c6d62` (`docs: record current foundation checkpoint`)
  - `48361f13ebca548c710750456c26ea4e7ba0c666` (`docs: harden persistent memory consistency`)
- Remote: `https://github.com/SFaguiar/better-beta-program.git`

### minecraft-b1.7.3-harvester
- Branch: `port/stationapi-v2`
- HEAD: `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75` (repositório externo a este
  documento — não sofre do problema de autorreferência)
- Working tree: Limpa
- Commits locais:
  - `b4c969892ca8c4b73815c96a0385ff48eaeeaeed` (`build: pin loader and align logging dependencies`)
  - `319c21c6ec36aa9c324e80edec05b200da577029` (`refactor: use the qualified logging facade`)
  - `465218d0ee68d4d5d2a1e439c5d4af0101030306` (`docs: record qualified foundation evidence`)
  - `9fa3fd3d5337bd71a9a3b556612e60dfd4b8cb22` (`docs: confirm build executed from committed HEAD`)
  - `7889f61b3a83bfb19c2882f4a12b050f8ead4611` (`chore: ignore local memory folders and files`)
  - `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75` (`docs: preserve sanitized runServer runtime evidence`)
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`

## Build
- Qualificado e verificado offline com Java 17 Temurin, revalidado no commit HEAD
  `36e4f51` (posterior ao commit de evidência do `runServer`).
- Tempo de compilação: 35s.
- Resultado: Sucesso (`BUILD SUCCESSFUL`).

## Testes
- **Compilação e Verificação Gate**: Passou via Gradle Wrapper.
- **Runtime no Jogo / MultiMC**:
  - `b1.7.3 - Babric Clean`: **PROVEN** (confirmação direta do operador — menu
    alcançado, sem falha bloqueadora de loader).
  - `b1.7.3 - StationAPI Baseline`: **PROVEN** (confirmação direta do operador —
    menu alcançado, sem falha bloqueadora de Mixin/metadata).
  - Ausência completa de warnings/erros não fatais nesses dois testes:
    **INCONCLUSIVE** (nenhum log de cliente sanitizado foi preservado).
  - `b1.7.3 - Harvester Dev Test` (client): **Pendente**.
  - Servidor dedicado via Gradle/Loom `runServer`: **PROVEN** (ver
    `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`).
  - Servidor dedicado em instalação limpa fora do Loom: **INCONCLUSIVE/Pendente**.

## Artefatos e hashes
- Artefato compilado: `harvester-b1.7.3-2.0.0-alpha.1.jar`
  - SHA-256: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67` (4.793 bytes).

## Backups
Arquivos em `%USERPROFILE%\Software\minecraft_modding\_legacy\harvester-backups` e seus hashes SHA-256:
- `harvester-full.bundle`: `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`
  (recriado neste checkpoint para incluir o commit de evidência do `runServer`;
  `git bundle verify` confirmou histórico completo, 5 refs. Hashes anteriores —
  `43E60382E3CAD369BDFB977ADF4BF57ED669246EB9AA04FA066EF7E0745394C5` e
  `9E32924F950371C4A96FE97DB8B0A1C6C8B42C6E437B30B47BA344927EE37787` —
  `SUPERSEDED`; ver worklog de correção deste checkpoint.)
- `harvester-precommit-staged.patch`: `E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855` (patch vazio)
- `harvester-precommit-status.txt`: `6947902608552EB8854725ABAC4AD7DCAF3FBADAAFF70966FDAE484162B2EFCB`
- `harvester-precommit-working-tree.patch`: `1A14E405FB1081AA68961A75C492FD43897E468844AD09B0B3125D2BC7384F76`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle`: `36229A16C9B430B954FB5934AA474C4AEBAD43689B268C3B8AD223ACF6E4A05A`
- `minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle.sha256`: `2991748BD91745B9CAE70942D5A3E2D4E9AE2D6949703FE8C2BD3E7BDC3EE3B2`
- `README.md`: `1A02CBB06E243EE611DE58AFA19D3CF5E9E3D9FB40905ABA8D7B5F8EF0858152`

## Evidências
- O build do Gradle é offline, reprodutivo e gera o mesmo hash em execuções sucessivas.
- Verificação do Git bundle legado foi efetuada e passou com sucesso.

## Conclusões
- **PROVEN**: O build do mod compilou com sucesso a partir do HEAD commitado `7889f61b3a83bfb19c2882f4a12b050f8ead4611` com a working tree limpa.
- **PROVEN**: A integridade do backup do histórico legado (ModLoader `v1.0.0`) está garantida por meio do bundle privado verificado.
- **STRONG_INFERENCE**: A substituição do facade SLF4J pelo Log4j impede warnings de inicialização de log em servidores dedicados e clientes.
- **PROVEN** (confirmação direta do operador): `Babric Clean` e
  `StationAPI Baseline` chegaram ao menu em MultiMC sem falha bloqueadora.
- **INCONCLUSIVE**: ausência completa de warnings/erros não fatais nesses dois
  testes de cliente, por falta de log sanitizado preservado.
- **PROVEN**: o servidor de desenvolvimento via Gradle/Loom `runServer` carregou
  StationAPI e os entrypoints comum/servidor do Harvester, atingiu `Done`,
  processou `stop`, salvou chunks e encerrou normalmente.
- **INCONCLUSIVE**: o carregamento do Harvester client em MultiMC, a criação de
  mundo com o artefato instalado, o comportamento do servidor dedicado em
  instalação limpa fora do Loom, e a compatibilidade profunda com saves
  permanecem inconclusivos até a execução integrada.

## Riscos
- Risco de conflito de Mixins não detectado em tempo de compilação.
- Risco de discrepância de log e dependências no runtime do cliente.

## Ações humanas pendentes
- Autenticação de credenciais via `gh auth login`.
- Execução do checklist do MultiMC para validar o runtime da instância
  `b1.7.3 - Harvester Dev Test`.
- Instalação e teste manual do JAR gerado nessa instância.

## Próxima ação exata
1. Copiar a instância `b1.7.3 - StationAPI Baseline` (já qualificada) e renomear
   para `b1.7.3 - Harvester Dev Test`.
2. Adicionar `harvester-b1.7.3-2.0.0-alpha.1.jar` em **Loader mods**.
3. Lançar e inspecionar os logs: esperar common entrypoint e client entrypoint;
   dedicated-server entrypoint não é esperado neste contexto.

## Proibições para o próximo agente
- **PROIBIDO** fazer push para repositórios remotos.
- **PROIBIDO** criar ou publicar releases oficiais.
- **PROIBIDO** implementar mecânicas de gameplay do Harvester.
- **PROIBIDO** utilizar Prism Launcher.
