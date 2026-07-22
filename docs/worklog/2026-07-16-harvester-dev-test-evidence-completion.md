# 2026-07-16 — Complemento da evidência do Harvester Dev Test e recriação do bundle

## Objetivo

Fechar a preservação do checkpoint anterior antes de iniciar a investigação do
hook de quebra de bloco: buscar evidência local real (log de cliente) para o
gate `b1.7.3 - Harvester Dev Test`, complementar o relatório sanitizado
existente sem inventar artefato, revalidar o build no HEAD resultante, e
recriar/reverificar o bundle moderno do Harvester.

---

## Estado inicial deste checkpoint

- `minecraft-b1.7.3-harvester`: HEAD `f901a746f4271bb91fb5d4ca48d36e7e9cb993f1`,
  working tree limpa.
- `better-beta-program`: HEAD `1b27cea805f6718cecf1f1abf28782d33075ba06`,
  working tree limpa, ahead of `origin/main` por 12 commits.
- `harvester-full.bundle` desatualizado (não incluía o commit de evidência do
  Dev Test).

---

## A1 — Busca de evidência local

Busca somente-leitura, sem ampliar para diretórios pessoais desnecessários,
limitada à instalação do MultiMC e à instância `b1.7.3 - Harvester Dev Test`.

Encontrado: `MultiMC\instances\b1.7.3 - Harvester Dev Test\.minecraft\logs\`
contendo `2026-07-16-2.log.gz`, `debug-2.log.gz`, `latest.log`, `debug.log`, e
um log anterior (`2026-07-16-1.log.gz`, 19:01) que **não** faz parte da
evidência do Harvester — seu mod list não inclui `harvester` (48 mods, sem o
JAR do Harvester, que só foi adicionado à pasta `mods/` às 21:20).

Duas sessões relevantes identificadas (cada launch do MultiMC gera um arquivo
de log novo, então dois arquivos = dois processos JVM distintos):
- Sessão A (`2026-07-16-2.log.gz`, início `21:21:37`): primeira sessão com o
  Harvester carregado.
- Sessão B (`latest.log`, início `21:24:56`): segunda sessão, processo
  separado — consistente com o relato do operador de reinício completo entre
  as sessões.

Confirmado nos logs (linhas mínimas decisivas, ver o relatório de evidência
para as citações exatas):
- `Loading Minecraft Beta 1.7.3 with Fabric Loader 0.18.4` (ambas as sessões).
- `harvester 2.0.0-alpha.1` e `stationapi 2.0.0-alpha.6.2` na lista de mods
  (ambas as sessões).
- `Harvester StationAPI foundation loaded; gameplay features are not
  enabled.` (common entrypoint, ambas as sessões).
- `Harvester client entrypoint loaded.` (client entrypoint, ambas as sessões).
- Ausência de qualquer linha de dedicated-server entrypoint em ambos os logs
  de cliente — esperado.
- Warnings `Shift.BY` de Mixin e metadata não SemVer de `unsafeevents`
  confirmados em ambas as sessões.

**Não confirmados nos logs capturados** (originalmente reportados pelo
operador): o warning de JInput/Windows 11 e a tentativa legada de acesso a
`s3.amazonaws.com/MinecraftResources/`. Buscados em INFO e DEBUG em ambas as
sessões e não encontrados — reclassificados como `INCONCLUSIVE` (não
refutados; podem ter ocorrido em um stream não capturado pelo log baseado em
log4j).

A string exata "Process exited with exit code 0 (0x0)" também não foi
encontrada em nenhum log de console do MultiMC disponível localmente — o
console do MultiMC registrou a conclusão da tarefa de lançamento sem status de
erro, o que é consistente com, mas não prova idêntica a, essa mensagem
relatada pelo operador (possivelmente uma notificação apenas de UI, não
persistida em texto).

O diretório de save da instância (`saves/Harvester Test - Disposable/`) contém
`level.dat`, `level.dat_old`, `session.lock` e arquivos de região com
timestamps entre `21:23` e `21:26`, cobrindo ambas as sessões — evidência de
sistema de arquivos consistente com o relato de criação, salvamento e
reabertura do mundo, embora o texto do log não narre esses eventos
explicitamente (sem linhas "Preparing spawn area" em nenhuma das duas
sessões — diferente do log do `runServer`, essas mensagens não aparecem no
fluxo integrado/cliente de criação de mundo neste nível de log).

SHA-256 dos logs brutos locais (não versionados):
- `2026-07-16-2.log.gz`: `09d2f7830b9f68e86570aa87c46c6f27a454940422d0cc0a2dec54620d1a1bb0`
- `debug-2.log.gz`: `626c0ba1354ec74748b487c0d120d67f520b87624aabcfaa3ad60a1e0f9add3c`
- `latest.log`: `563c1a14783dc9a444af0c60bf78420fe97c2d81e138fd098291d5dbc1269bf9`
- `debug.log`: `3d79d8abe67bced31d9ce4bfc5046e57117fddf77e31209a0245719395c2e395`

Redação aplicada: o log bruto continha ao menos uma linha com caminho pessoal
(classpath de biblioteca nativa) e o console do MultiMC continha um profile ID
de conta offline — nenhum dos dois foi reproduzido no relatório de evidência
nem neste worklog.

## A1 (continuação) — Relatório atualizado

`minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`
foi reescrito para classificar cada afirmação individualmente:
`PROVEN` (respaldado por linha de log), `PROVEN — confirmação direta do
operador` (fato visual não presente no texto do log, ex.: chegar ao menu,
ciclo de vida do mundo, mensagem exata de exit code), ou `INCONCLUSIVE` (sem
evidência suficiente). Nenhum artefato foi inventado; os dois warnings não
confirmados permanecem registrados como relatados pelo operador, não como
refutados.

## A2 — Commit e build

Commit: `f8190a80fd438274023a842a294c3b5fb7963482`
(`docs: complement Harvester Dev Test evidence with real client logs`).

Build no HEAD `f8190a8`, `JAVA_HOME` = Temurin 17.0.19:
- Working tree limpa antes e depois.
- `BUILD SUCCESSFUL` em 13s.
- SHA-256 do JAR: `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`
  — **idêntico** ao esperado e a builds anteriores. Reprodutibilidade
  reconfirmada.

## A3 — Bundle recriado

`git bundle create harvester-full.bundle --all` no HEAD `f8190a8`, seguido de
`git bundle verify`: **okay**, 5 refs, histórico completo.

- Hash anterior `DFA539911A1F4FD3BEF9C00E65708EF1D5B1AC25424AB2730355A8200567FBF1`:
  **`SUPERSEDED`** — correspondia ao bundle antes deste checkpoint, sem o
  commit de evidência com logs reais.
- Hash final vigente:
  **`32C9F351196C8373452745CE084E26042B998F74597011196F4F0D66D68A94B9`**.

## Documentos atualizados neste checkpoint

- `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`
- `better-beta-program/docs/operations/CURRENT_STATE.md`
- `better-beta-program/docs/operations/HANDOFF_STATUS.md` (versionado)
- `HANDOFF_STATUS.md` (raiz local, fora do Git)
- Este worklog (novo)

## Regra anti-autorreferência aplicada

`CURRENT_STATE.md` e `HANDOFF_STATUS.md` (versionados em `better-beta-program`)
registram o HEAD do próprio repositório como "estado observado antes deste
checkpoint", nunca como valor definitivo do commit que os contém. O HEAD do
Harvester (repositório externo) é registrado normalmente.

## Conclusões

- **PROVEN**: reprodutibilidade do build do Harvester confirmada em um
  terceiro HEAD (`f8190a8`), mesmo hash de JAR.
- **PROVEN**: mod versions, entrypoints comum e cliente, e dois dos quatro
  warnings originalmente reportados, todos respaldados por log real de
  cliente MultiMC.
- **INCONCLUSIVE**: dois warnings (JInput/Windows 11; tentativa de acesso a
  S3) não encontrados nos logs capturados — não refutados, apenas sem
  confirmação direta nesta busca.
- **PROVEN**: bundle moderno recriado e verificado, incluindo o commit de
  evidência.

## Próxima ação exata

Encerrada a preservação deste checkpoint. Prossegue a Fase B: investigação e
seleção do hook de quebra de bloco (Stage 0) — ver
`2026-07-16-block-break-hook-research.md` e a recomendação arquitetural
correspondente. Nenhuma implementação de gameplay ou Mixin foi realizada nesta
sessão.
