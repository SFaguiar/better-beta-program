# Next Actions — Better Beta Program

Fila operacional imediata para o próximo agente ou execução.

---

## Próxima Ação Exata

1. **Validação Manual da Instância `b1.7.3 - Babric Clean`**:
   - **Pré-condição**: MultiMC instalado na máquina do usuário.
   - **Ação**: Importar o ZIP limpo do Babric, configurar o override de Java para o Temurin 17 e realizar o lançamento de teste.
   - **Critério de Conclusão**: O jogo inicializa e chega à tela principal sem erros.

---

## Próximas 5 Ações Seguintes

2. **Validação Manual da Instância `b1.7.3 - StationAPI Baseline`**:
   - Copiar a instância limpa, instalar o `StationAPI 2.0.0-alpha.6.2` como Loader Mod, lançar e verificar a integridade da inicialização da API.
3. **Validação Manual da Instância `b1.7.3 - Harvester Dev Test`**:
   - Copiar a baseline, instalar o artefato `harvester-b1.7.3-2.0.0-alpha.1.jar`, lançar e inspecionar logs de carregamento.
4. **Criação de Mundo Descartável e Log Check**:
   - Iniciar um mundo de teste na instância do Harvester, fechar e salvar normalmente, e revisar o log `latest.log` para confirmar as mensagens de inicialização do mod sem exceções.
5. **Qualificação do Servidor Dedicado em Runtime**:
   - Executar o servidor dedicado com o JAR instalado em ambiente controlado localmente.
6. **Pesquisa dos Hooks de Quebra de Bloco**:
   - Apenas após a qualificação do runtime, iniciar o estudo de Mixins ou eventos da StationAPI para a quebra de blocos (Stage 0).

---

## Proibições para esta Etapa

- **NÃO** fazer pushes remotos para os repositórios do GitHub.
- **NÃO** criar ou publicar releases.
- **NÃO** implementar mecânicas de gameplay do Harvester (flood-fill, tree-felling, durability, tiers, etc.).
- **NÃO** utilizar Prism Launcher.
- **NÃO** alterar as tags ou reescrever históricos Git.
