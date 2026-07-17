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

## Próxima Ação Exata

1. **Validação Manual da Instância `b1.7.3 - Harvester Dev Test`**:
   - **Pré-condição**: instância `b1.7.3 - StationAPI Baseline` já qualificada
     (ver acima).
   - **Ação**: copiar a baseline, instalar o artefato
     `harvester-b1.7.3-2.0.0-alpha.1.jar` como Loader Mod, lançar e inspecionar
     logs de carregamento (esperado: common entrypoint e client entrypoint;
     dedicated-server entrypoint não é esperado neste contexto).
   - **Critério de Conclusão**: os entrypoints do Harvester aplicáveis ao
     cliente carregam sem exceção.

---

## Próximas 3 Ações Seguintes

2. **Criação de Mundo Descartável e Log Check**:
   - Iniciar um mundo de teste na instância do Harvester, fechar e salvar normalmente, e revisar o log `latest.log` para confirmar as mensagens de inicialização do mod sem exceções.
3. **Qualificação do Servidor Dedicado em Runtime (instalação limpa fora do Loom)**:
   - Executar o servidor dedicado com o JAR instalado em ambiente controlado
     localmente, fora do ambiente de desenvolvimento Gradle/Loom. Uma execução
     via `./gradlew.bat runServer` já foi realizada e está documentada em
     `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`,
     mas isso é distinto de uma instalação de servidor dedicado limpa, que
     continua pendente.
4. **Pesquisa dos Hooks de Quebra de Bloco**:
   - Apenas após a qualificação do runtime, iniciar o estudo de Mixins ou eventos da StationAPI para a quebra de blocos (Stage 0).

---

## Proibições para esta Etapa

- **NÃO** fazer pushes remotos para os repositórios do GitHub.
- **NÃO** criar ou publicar releases.
- **NÃO** implementar mecânicas de gameplay do Harvester (flood-fill, tree-felling, durability, tiers, etc.).
- **NÃO** utilizar Prism Launcher.
- **NÃO** alterar as tags ou reescrever históricos Git.
