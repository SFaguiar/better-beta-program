# Next Actions — Better Beta Program

Fila operacional imediata para o próximo agente ou execução.

---

## Ações Concluídas (confirmação direta do operador — 2026-07-16)

- **`b1.7.3 - Babric Clean`**: **PROVEN**. O jogo inicializou e chegou à tela
  principal sem falha bloqueadora de loader observada. Nenhum log de cliente
  sanitizado foi preservado; a ausência completa de warnings permanece
  `INCONCLUSIVE`.
- **`b1.7.3 - StationAPI Baseline`**: **PROVEN**. A StationAPI inicializou e
  chegou à tela principal sem falha bloqueadora de Mixin/metadata observada.
  Mesma ressalva de log não preservado acima.
- **`b1.7.3 - Harvester Dev Test`**: **PROVEN**. Common entrypoint (`Harvester
  StationAPI foundation loaded; gameplay features are not enabled.`) e client
  entrypoint (`Harvester client entrypoint loaded.`) executados; dedicated-server
  entrypoint não apareceu no cliente, como esperado. Mundo descartável criado,
  salvo, reaberto na mesma sessão e reaberto após reinício completo do
  Minecraft — todos **PROVEN**. Encerramento limpo com exit code 0 — **PROVEN**.
  Warnings não bloqueadores foram observados (Mixin `Shift.BY`, metadata não
  SemVer de `unsafeevents`, JInput/Windows 11, tentativa legada de acesso a
  `s3.amazonaws.com/MinecraftResources/`) — a ausência completa de warnings
  permanece `INCONCLUSIVE`. Ver
  `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-harvester-dev-test-multimc.md`.

Isso fecha a validação manual das três instâncias MultiMC definidas em
`MULTIMC_MANUAL_SETUP.md`, somada ao servidor de desenvolvimento via
Gradle/Loom `runServer` (já `PROVEN`). Gameplay do Harvester **não iniciado**.

## Próxima Ação Exata

1. **Investigação e seleção do hook de quebra de bloco (Stage 0)**:
   - **Pré-condição**: gate de runtime do cliente MultiMC fechado (ver acima).
   - **Ação**: seguir a ordem obrigatória do `AGENTS.md` (API pública da
     StationAPI → evento → callback/extensão estável → access widener → Mixin
     mínimo). Identificar o ponto de interoperação para quebra de bloco,
     avaliar alternativas antes de qualquer Mixin, e documentar alvo, lado,
     ponto de injeção, motivo, alternativas avaliadas, risco de conflito,
     invariantes e comportamento de falha, conforme `docs/MODDING_STANDARDS.md`
     seção 4.
   - **Critério de Conclusão**: decisão registrada (API/evento/Mixin) com
     justificativa e riscos, sem implementação de gameplay ainda.

---

## Pendências não bloqueadoras

- **Qualificação do Servidor Dedicado em Runtime (instalação limpa fora do
  Loom)**: ainda **PENDENTE**. Distinto do `runServer` de desenvolvimento
  (já `PROVEN`). Por decisão explícita do operador em 2026-07-16, esta
  pendência não bloqueia o início da investigação do hook de quebra de bloco,
  mas deve ser fechada antes de qualquer release.

---

## Proibições para esta Etapa

- **NÃO** fazer pushes remotos para os repositórios do GitHub.
- **NÃO** criar ou publicar releases.
- **NÃO** implementar mecânicas de gameplay do Harvester (flood-fill, tree-felling, durability, tiers, etc.) — a etapa atual é apenas pesquisa e seleção do hook, não implementação.
- **NÃO** utilizar Prism Launcher.
- **NÃO** alterar as tags ou reescrever históricos Git.
