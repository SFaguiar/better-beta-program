# 2026-07-16 — Fechamento formal do gate `b1.7.3 - Harvester Dev Test`

## Objetivo

Registrar o fechamento do gate de runtime de cliente MultiMC para o Harvester,
o último dos três testado manualmente conforme
`MULTIMC_MANUAL_SETUP.md`, e desbloquear formalmente a próxima etapa técnica:
investigação e seleção do hook de quebra de bloco (Stage 0).

---

## Estado inicial deste checkpoint

- `minecraft-b1.7.3-harvester`: HEAD `36e4f510368afc3b76fb6dfa69ac5aa621ac6f75`,
  working tree limpa.
- `better-beta-program`: HEAD `80d1cf6b910d47b42080a9b26671aa503dfe3abb`,
  working tree limpa, ahead of `origin/main` por 9 commits.

---

## Evidência reportada pelo operador (2026-07-16)

Ambiente: MultiMC `0.7.0-4268`, Temurin `17.0.19`, Fabric Loader `0.18.4`,
StationAPI `2.0.0-alpha.6.2`, Harvester `2.0.0-alpha.1`.

Observações diretas do operador (sem log de cliente sanitizado preservado):

- Cliente chegou ao menu.
- Common entrypoint executado: `Harvester StationAPI foundation loaded;
  gameplay features are not enabled.`
- Client entrypoint executado: `Harvester client entrypoint loaded.`
- Dedicated-server entrypoint não apareceu no cliente — esperado, conforme o
  checklist por contexto já documentado em `MULTIMC_MANUAL_SETUP.md`.
- Mundo descartável criado, salvo e reaberto na mesma sessão.
- Mundo reaberto após encerramento e reinício completo do Minecraft.
- Encerramento final limpo: `Process exited with exit code 0 (0x0).`

Warnings não bloqueadores observados: `Shift.BY` em módulos Mixin da
StationAPI; metadata não SemVer de `unsafeevents`; JInput reportando Windows 11
como versão desconhecida; tentativa legada de acesso a
`http://s3.amazonaws.com/MinecraftResources/` (comportamento vanilla de Beta
anterior à migração de contas Mojang, não introduzido pelo Harvester/StationAPI).

Evidência sanitizada preservada em
`minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`,
commitada em `f901a746f4271bb91fb5d4ca48d36e7e9cb993f1`. Nenhum log bruto foi
capturado ou versionado — o relatório se baseia na observação direta do
operador, não em artefato hasheável.

## Classificação

- **`PROVEN`**: carregamento do Harvester no cliente MultiMC.
- **`PROVEN`**: common e client entrypoints.
- **`PROVEN`**: criação, salvamento e reabertura de mundo (mesma sessão e após
  reinício completo).
- **`PROVEN`**: encerramento limpo com exit code 0.
- **`INCONCLUSIVE`**: ausência completa de warnings — warnings não
  bloqueadores foram de fato observados e estão listados acima.
- **`PENDING`**: servidor dedicado em instalação limpa fora do Loom (distinto
  do `runServer` de desenvolvimento, já `PROVEN`).
- **Não iniciado**: funcionalidades de gameplay do Harvester.

## O que este checkpoint fecha

As três instâncias MultiMC definidas em `MULTIMC_MANUAL_SETUP.md` (`Babric
Clean`, `StationAPI Baseline`, `Harvester Dev Test`) estão todas `PROVEN` por
confirmação direta do operador. Combinado ao servidor de desenvolvimento
`runServer` (já `PROVEN`), o gate de runtime de cliente e de desenvolvimento
está fechado. A única pendência de runtime remanescente — servidor dedicado em
instalação limpa fora do Loom — foi classificada pelo operador como não
bloqueadora para a próxima etapa técnica.

## Documentos atualizados neste checkpoint

- `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md` (novo)
- `better-beta-program/docs/operations/NEXT_ACTIONS.md`
- `better-beta-program/docs/operations/CURRENT_STATE.md`
- `better-beta-program/docs/operations/PROJECT_MEMORY.md` (canônico)
- `PROJECT_MEMORY.md` (raiz local, mantido semanticamente idêntico)
- `HANDOFF_STATUS.md` (versionado e raiz local)

## Regra anti-autorreferência aplicada

`CURRENT_STATE.md` e `HANDOFF_STATUS.md` (versionados em `better-beta-program`)
continuam registrando o HEAD do próprio repositório como "estado observado
antes deste checkpoint", nunca como valor definitivo do commit que os contém.
O HEAD do Harvester (repositório externo) é registrado normalmente.

## Próxima ação exata

Investigação e seleção do hook de quebra de bloco (Stage 0), seguindo a ordem
obrigatória do `AGENTS.md` (API pública da StationAPI → evento → callback/
extensão estável → access widener → Mixin mínimo), com documentação de alvo,
lado, ponto de injeção, motivo, alternativas avaliadas, risco de conflito,
invariantes e comportamento de falha antes de qualquer implementação. Nenhuma
mecânica de gameplay deve ser implementada nesta etapa — apenas pesquisa e
decisão.

## Pendência não bloqueadora registrada

Qualificação do servidor dedicado em instalação limpa fora do ambiente Loom —
deve ser fechada antes de qualquer release, mas não bloqueia o início da
pesquisa do hook.
