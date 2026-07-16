# Memory Policy — Better Beta Program

Esta política regulamenta a escrita e manutenção do sistema de memória persistente do programa.

---

## 1. Arquivos Canônicos e Precedência

O sistema de memória é estruturado nos seguintes níveis de responsabilidade:

1. **[PROJECT_MEMORY.md](file:///C:/Users/Samuel/Software/minecraft_modding/PROJECT_MEMORY.md)** (Memória Curta): Índice e fotografia executiva de alto nível (100–200 linhas).
2. **[CURRENT_STATE.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/CURRENT_STATE.md)** (Fotografia Operacional): Estado real das branches, commits, hashes e compilações atualizado a cada checkpoint.
3. **[HANDOFF_STATUS.md](file:///C:/Users/Samuel/Software/minecraft_modding/HANDOFF_STATUS.md)** (Relatório de Transferência): Checkpoint exato da última troca de agente.
4. **[NEXT_ACTIONS.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/NEXT_ACTIONS.md)** (Fila Imediata): Próximos passos operacionais e proibições vigentes.
5. **[OPEN_QUESTIONS.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/OPEN_QUESTIONS.md)** (Questões em Aberto): Questões pendentes classificadas e estruturadas.
6. **[docs/worklog/](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/worklog)** (Histórico Permanente): Entradas append-only a cada avanço significativo.
7. **[docs/decisions/](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/decisions)** (Registro de Decisões): ADRs arquiteturais detalhados.
8. **Git Repositories**: Fonte primária e incontestável de verdade para o código-fonte.
9. **Evidências de Teste**: Fonte primária de verdade para validação de estabilidade e compatibilidade.

---

## 2. Eventos que Exigem Atualização da Memória

A memória persistente deve ser obrigatoriamente atualizada quando:
- O build for modificado ou novas dependências integradas.
- Testes de runtime forem executados e produzirem evidências.
- Commits locais forem criados.
- Novas decisões arquiteturais forem aceitas (gerando ADR correspondente).
- Ocorrer um bloqueio técnico (adicionando a `OPEN_QUESTIONS.md`).
- A etapa de desenvolvimento atual for encerrada ou transferida para outro agente (handoff).
- Antes de qualquer operação de risco ou compactação de contexto previsível.

---

## 3. Regras de Escrita

- **Sem Chain of Thought**: Não registre raciocínios privados, monólogos internos ou discussões de prompt. Registre apenas fatos.
- **Sem Credenciais**: Tokens, chaves e credenciais de sessão do launcher devem ser excluídos.
- **Sem Caminhos Pessoais**: Use o formato de variável de ambiente genérica (ex: `%USERPROFILE%`) em documentos públicos. Absolutos locais devem residir apenas em `.local/` (não versionado).
- **Sem Propaganda**: Evite adjetivos ou narrativas autoelogiosas. Escreva de forma puramente técnica e vinculada a evidências verificáveis.
- **Classificação Estrita de Evidência**: Use apenas os termos `PROVEN`, `STRONG_INFERENCE`, `INCONCLUSIVE`, `REFUTED` ou `SUPERSEDED` para qualificar conclusões.
