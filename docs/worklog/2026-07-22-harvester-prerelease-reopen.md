# 2026-07-22 — Harvester: reabertura do marco de release final, republicação como `1.0.0-beta.1`, arquivamento e publicação no GitHub

Status: **reabertura administrativa de um marco de release, não trabalho
técnico novo**. A sessão anterior no mesmo dia
(`docs/worklog/2026-07-22-harvester-1.0.0-release.md`) concluiu o
Harvester como versão estável final `1.0.0`. Esta sessão, imediatamente
seguinte, reverte exclusivamente essa designação de **release final** —
não o trabalho técnico subjacente, não as claims do ledger, não as ADRs
aceitas — porque `v1.0.0` nunca foi publicada remotamente e há ajustes
funcionais/UX planejados antes de uma versão final real. Esta é a última
tarefa da sessão: arquivar o contexto de forma durável nos repositórios
(sem depender do histórico de conversa) e publicar o estado atual como
pré-release no GitHub.

## Pré-voo

```text
minecraft-b1.7.3-harvester: branch port/stationapi-v2, HEAD (antes)
338b36f5ac19678d404117cb4a20f99ad0625d94, working tree limpa, tag local
v1.0.0 (nunca publicada), sem tag v1.0.0-beta.1.
better-beta-program: branch main, HEAD (antes)
dec0fba7020a9e343f50911bb855ef90ba5c215d, working tree limpa, 45 commits
locais à frente do remoto.
```

Remotes confirmados: `origin` do Harvester aponta para
`https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`; `origin` da
governança aponta para
`https://github.com/SFaguiar/better-beta-program.git`. `gh auth status`:
autenticado como `SFaguiar`, escopos incluindo `repo`. Fetch somente
leitura em ambos os repositórios antes de qualquer decisão de push:

- Harvester: remoto expõe apenas `origin/main` e uma branch órfã
  `origin/agent/record-repository-recreation`; **nenhuma tag remota
  existe** (confirma que `v1.0.0` nunca foi publicada); `port/stationapi-v2`
  não existe remotamente ainda (push será criação de branch nova, não
  sobrescrita); `origin/main` é ancestral do HEAD local de
  `port/stationapi-v2` (histórias relacionadas, sem risco de não
  fast-forward).
- Governança: remoto expõe `origin/main`; `origin/main` é ancestral direto
  do HEAD local (`git merge-base --is-ancestor` confirma) — push será
  fast-forward puro.

JDK 17 pinado confirmado (`java -version` via
`C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot`). Nenhum
processo Java/Minecraft residual.

Nenhuma condição de parada do roteiro foi acionada: HEAD não divergiu,
working tree limpa em ambos, `v1.0.0` nunca publicada remotamente, sem
divergência não-fast-forward, remotes configurados e inequívocos.

## Correção da designação de versão

- Tag local `v1.0.0` removida (`git tag -d v1.0.0`) — nenhum commit
  alterado ou apagado.
- `gradle.properties`: `mod_version` alterado de `1.0.0` para
  `1.0.0-beta.1` (única fonte canônica; `fabric.mod.json` continua
  expandindo `${version}` via `build.gradle.kts`, sem duplicação).
- `README.md`: bloco de aviso adicionado logo após o título, deixando
  explícito que é pré-release, não é a versão final, lista os ajustes
  planejados (integração com configuração gráfica, consolidação de
  drops, gate de ferramenta, categorias, novos blocos), recomenda backup
  de mundos, e pede feedback/testes.
- `CHANGELOG.md`: entrada renomeada de `## 1.0.0` para
  `## 1.0.0-beta.1`, com o mesmo aviso de pré-release.
- `docs/PRE_RELEASE_HANDOFF.md` (novo, canônico): documento único de
  handoff cobrindo estado técnico atual (branch, commit, versão, Java,
  comandos de build/teste, 221 testes, localização do JAR, arquitetura
  singleplayer/multiplayer, defaults seguros, compatibilidade,
  limitações), funcionalidades já existentes, e os 8 ajustes
  obrigatórios antes da versão final — cada um explicitamente marcado
  como carecendo de decisão de design própria, não pronto para
  implementação.

## Validação

`./gradlew.bat clean test classes --console=plain` (JDK 17 pinado): 221
testes, 0 falhas, 0 erros. `git diff --check` limpo.
`scripts/check-prohibited-files.ps1`: 138 arquivos candidatos aprovados.
`./gradlew.bat build`: JAR de produção
`build/libs/harvester-b1.7.3-1.0.0-beta.1.jar` (mais `-sources.jar`, e
`-dev.jar` em `build/devlibs`, corretamente separados); inspeção de
conteúdo confirmou apenas classes/recursos, sem JAR proprietário, fonte
decompilada, save, log, ou config local; metadata do JAR confirma
`"version": "1.0.0-beta.1"`.

## Commit do Harvester

Staging seletivo (`CHANGELOG.md`, `README.md`, `gradle.properties`,
`docs/PRE_RELEASE_HANDOFF.md` — nunca `git add .`/`-A`). `git diff
--cached --check` limpo. Commit
`e71d9b849ebb279600d81ba596df69d727da6753`: "chore: mark Harvester
1.0.0-beta.1 prerelease". Working tree limpa após o commit. Rebuild a
partir do commit limpo confirmou novamente 221 testes, 0 falhas, e
produziu o mesmo hash de JAR
(`build/libs/harvester-b1.7.3-1.0.0-beta.1.jar`,
SHA-256 `7a2dd72e286cd64acc10ef36979015f9e4e35029654e247fa914da80ada78e61`).
Tag anotada local `v1.0.0-beta.1` ("Harvester 1.0.0-beta.1") criada sobre
esse commit.

## Correção da governança

`docs/operations/CURRENT_STATE.md` e `docs/operations/NEXT_ACTIONS.md`:
a designação de release final `1.0.0` da sessão anterior marcada
explicitamente `SUPERSEDED` (seções dedicadas, sem apagar ou reescrever o
texto histórico daquela sessão — apenas anotado como superado, com nota
cruzada). Deixado explícito, em ambos os documentos: as claims técnicas
(`CLM-0030`/`EXP-0012`, tranche 3) e as ADRs 0002/0004 (`Accepted`)
**não** são reabertas — apenas o marco de release final. O backlog de 8
itens de `PRE_RELEASE_HANDOFF.md` foi replicado resumidamente em
"## Próxima etapa técnica" de `NEXT_ACTIONS.md`, com a mesma ressalva de
que nenhum item está planejado em detalhe arquitetural. Seção
"Proibições" atualizada para refletir que o push desta sessão é uma
autorização específica, não um precedente geral, e que a tag `v1.0.0`
nunca deve ser recriada.

`docs/knowledge/CLAIM_INDEX.md` não recebeu novas entradas — nenhuma
claim técnica nova foi criada ou refutada nesta sessão; apenas o estado
operacional (não uma claim de comportamento) foi marcado `SUPERSEDED`.

## Auditor

```powershell
.\tools\audit-knowledge-ledger.ps1 -Detailed
```

30 claims, 12 records, 2 discrepâncias, **6 erros** — exatamente os
históricos já conhecidos e aceitos (`EXP-0006`/`EXP-0007`: seção
"Resultado esperado" ausente + aviso de revisão retrospectiva ausente;
`CLM-0022`: múltiplos status em uma linha do índice) — **zero erros
novos**.

## Commit da governança

Staging seletivo (`docs/operations/CURRENT_STATE.md`,
`docs/operations/NEXT_ACTIONS.md`, este worklog — nunca `git add .`/
`-A`). Commit: "docs: reopen Harvester prerelease".

## Publicação no GitHub

Branch `port/stationapi-v2` do Harvester publicada em `origin` (criação
de branch remota nova, sem force-push); tag `v1.0.0-beta.1` publicada.
`v1.0.0` **não** foi publicada nem recriada. `main` da governança
publicada em `origin` (fast-forward puro, sem force-push). Ver relatório
final da sessão (fora deste worklog) para hashes, URLs, e confirmação de
uma eventual GitHub Release marcada como pre-release.

## Estado final

`minecraft-b1.7.3-harvester`: branch `port/stationapi-v2`, tag local e
remota `v1.0.0-beta.1`, working tree limpa. `better-beta-program`:
branch `main`, working tree limpa. Ver hashes exatos via `git rev-parse
HEAD` em cada repositório — este worklog não os declara para evitar
ficar desatualizado.
