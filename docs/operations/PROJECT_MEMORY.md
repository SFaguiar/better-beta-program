# Project Memory — Better Beta Program (Canonical version)

> [!NOTE]
> Esta é a versão oficial, canônica e versionada da memória do projeto. 
> Ela serve de índice executivo e fotografia do estado vigente para qualquer agente ou humano iniciando tarefas no workspace.

---

## 1. Propósito e Diretrizes

O programa **Better Beta** existe para preservar e melhorar a experiência de jogo do **Minecraft Java Edition Beta 1.7.3**, corrigindo bugs, melhorando acessibilidade e implementando melhorias de qualidade de vida (QoL) e backports de mecânicas modernas de forma estritamente isolada e opcional.

### Classificação de Módulos
- **Preservation**: Correções de estabilidade, sincronização, iluminação e performance (perfil original de preservação).
- **QoL**: Otimizações de usabilidade (ex: organizador de inventário, comfort crafting) desativadas por padrão.
- **Backports**: Recursos de versões mais recentes (ex: LAN, resource packs novos) totalmente opcionais.

---

## 2. Plataforma e Ambiente

- **Jogo-Alvo**: Minecraft Java Edition Beta 1.7.3
- **Launcher**: MultiMC (uso do Prism Launcher é explicitamente rejeitado)
- **Plataforma Moderna**: Babric + Fabric Loader + StationAPI (versão `2.0.0-alpha.6.2`)
- **Build Toolchain**: Java 17 (Temurin `17.0.19+10`), Gradle Wrapper `8.12.1` e Loom `1.10.5`
- **Ambiente de Java**:
  - **Java 8**: Reservado apenas para manutenção da compatibilidade legada (ModLoader/MCP).
  - **Java 17**: Utilizado por projetos modernos, configurações do Gradle e instâncias de teste.
  - **Java Global (Java 21)**: Mantido sem alteração no sistema global e `JAVA_HOME`.

---

## 3. Repositórios e Estado do Harvester

O workspace contém dois repositórios ativos:
1. **[better-beta-program](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program)**: Contém governança, catalogação dos 39 módulos operacionais e histórico de operações.
2. **[minecraft-b1.7.3-harvester](file:///C:/Users/Samuel/Software/minecraft_modding/minecraft-b1.7.3-harvester)**: Repositório piloto (Harvester 2.0).

### Estado do Harvester
- A base da fundação de build está qualificada (**Build foundation qualified**).
- Runtime de cliente MultiMC qualificado nas três instâncias (`Babric Clean`,
  `StationAPI Baseline`, `Harvester Dev Test`) por confirmação direta do
  operador em 2026-07-16, incluindo ciclo de vida completo de mundo
  (criação, salvamento, reabertura e persistência após reinício).
- Servidor de desenvolvimento via Gradle/Loom `runServer` qualificado.
- Servidor dedicado em instalação limpa fora do Loom permanece pendente (não
  bloqueador para a próxima etapa).
- Gameplay e lógica de quebra de blocos ainda não implementados. A
  investigação do hook de quebra de bloco (Stage 0) foi realizada e revisada
  (correção de premissa: Beta 1.7.3 não tem servidor integrado em
  singleplayer), e depois revisada novamente contra o corpus técnico
  corretamente pinado (Revisão 3, 2026-07-17). ADR 0002 (dois adaptadores de
  Mixin) permanece **Proposed**, com readiness `READY_FOR_APPROVAL` para a
  arquitetura e `PROVISIONAL UNTIL EXPERIMENT` para detalhes de injeção —
  ver `docs/decisions/0002-block-break-hook-selection.md` e
  `docs/research/ADR_0002_SOURCE_READINESS.md`. Nenhum Mixin foi
  implementado.

---

## 4. Estrutura de Documentação Canônica

Links absolutos no workspace para detalhes de engenharia e estado:
- **Regras Gerais**: [AGENTS.md](file:///C:/Users/Samuel/Software/minecraft_modding/AGENTS.md)
- **Status de Handoff**: [HANDOFF_STATUS.md](file:///C:/Users/Samuel/Software/minecraft_modding/HANDOFF_STATUS.md)
- **Configuração de Ambiente**: [ENVIRONMENT_SETUP.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/ENVIRONMENT_SETUP.md)
- **Fotografia do Estado Atual**: [CURRENT_STATE.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/CURRENT_STATE.md)
- **Fila de Ações Imediatas**: [NEXT_ACTIONS.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/NEXT_ACTIONS.md)
- **Questões em Aberto**: [OPEN_QUESTIONS.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/OPEN_QUESTIONS.md)
- **Política de Memória**: [MEMORY_POLICY.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/MEMORY_POLICY.md)
- **Worklog**: [Worklog Directory](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog)
- **Corpus Técnico de Referência** (2026-07-16): índice canônico de todo
  código-fonte, wikis e mappings fixados nas versões exatas do projeto, em
  [TECHNICAL_REFERENCE_INDEX.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md).
  Consulte antes de inferir comportamento de Minecraft/Babric/StationAPI/
  Fabric Loader/Mixin — referências modernas (ex.: documentação Fabric
  atual) sempre exigem validação contra o código mapeado da versão exata do
  Beta 1.7.3, nunca extrapolação direta.

---

## 5. Restrições Éticas e Jurídicas Essenciais

- **Sem código decompilado**: É estritamente proibido copiar código vanilla ou de terceiros sem licença compatível (0BSD para código novo, CC0-1.0 para assets próprios).
- **Sem pushes diretos ou force push**: O trabalho utiliza branches curtas, revisão por PR e commits locais. Não faça push sem aprovação humana.
- **Modelo de Privacidade**: Sem telemetria, sem IP, caminhos de usuário pessoais redigidos como `%USERPROFILE%`.
