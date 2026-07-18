# Project Memory — Better Beta Program (Template version)

Esta é a memória operacional curta e canônica do programa. Serve de índice executivo e fotografia do estado vigente para qualquer agente ou humano iniciando tarefas no workspace.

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
- **Launcher**: MultiMC — ambiente oficial atual para desenvolvimento,
  qualificação e evidências. Prism Launcher não está sendo usado
  atualmente pelo projeto; é apenas uma possível alternativa opcional,
  sujeita a validação separada (nunca dependência, requisito, ou
  substituto dos procedimentos MultiMC documentados — ver
  `docs/decisions/0003-module-autonomy-and-optional-companion.md`)
- **Plataforma Moderna**: Babric + Fabric Loader + StationAPI (versão `2.0.0-alpha.6.2`)
- **Build Toolchain**: Java 17 (Temurin `17.0.19+10`), Gradle Wrapper `8.12.1` e Loom `1.10.5`
- **Ambiente de Java**:
  - **Java 8**: Reservado apenas para manutenção da compatibilidade legada (ModLoader/MCP).
  - **Java 17**: Utilizado por projetos modernos, configurações do Gradle e instâncias de teste.
  - **Java Global (Java 21)**: Mantido sem alteração no sistema global e `JAVA_HOME`.

---

## 3. Repositórios e Estado do Harvester

O workspace contém dois repositórios ativos:
1. **better-beta-program**: Contém governança, catalogação dos 39 módulos operacionais e histórico de operações.
2. **minecraft-b1.7.3-harvester**: Repositório piloto (Harvester 2.0).

### Estado do Harvester
- A base da fundação de build está qualificada (**Build foundation qualified**).
- Gameplay e lógica de quebra de blocos estão desativados.
- Testes de runtime no MultiMC e servidor dedicado estão pendentes (**Runtime qualification pending**).

---

## 4. Estrutura de Documentação Canônica

Links relativos no workspace para detalhes de engenharia e estado:
- **Regras Gerais**: `AGENTS.md`
- **Status de Handoff**: `HANDOFF_STATUS.md`
- **Configuração de Ambiente**: `better-beta-program/docs/operations/ENVIRONMENT_SETUP.md`
- **Fotografia do Estado Atual**: `better-beta-program/docs/operations/CURRENT_STATE.md`
- **Fila de Ações Imediatas**: `better-beta-program/docs/operations/NEXT_ACTIONS.md`
- **Questões em Aberto**: `better-beta-program/docs/operations/OPEN_QUESTIONS.md`
- **Política de Memória**: `better-beta-program/docs/operations/MEMORY_POLICY.md`
- **Worklog**: `better-beta-program/docs/worklog/`

---

## 5. Restrições Éticas e Jurídicas Essenciais

- **Sem código decompilado**: É estritamente proibido copiar código vanilla ou de terceiros sem licença compatível (0BSD para código novo, CC0-1.0 para assets próprios).
- **Sem pushes diretos ou force push**: O trabalho utiliza branches curtas, revisão por PR e commits locais. Não faça push sem aprovação humana.
- **Modelo de Privacidade**: Sem telemetria, sem IP, caminhos de usuário pessoais redigidos como `%USERPROFILE%`.
