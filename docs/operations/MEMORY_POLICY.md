# Memory Policy — Better Beta Program

Esta política regulamenta a escrita e manutenção do sistema de memória persistente do programa.

---

## 1. Precedência Geral e Precedência Técnica

### Precedência Geral do Programa
Ao resolver ambiguidades ou conflitos, siga rigorosamente esta hierarquia de autoridade:
1. Leis, contratos e políticas da plataforma (EULA da Mojang, Usage Guidelines, etc.);
2. Ética;
3. Licenciamento e jurídico;
4. Segurança;
5. [AGENTS.md](file:///C:/Users/Samuel/Software/minecraft_modding/AGENTS.md) global do workspace;
6. `AGENTS.md` específico do repositório;
7. Registro de Decisões de Arquitetura (ADRs) e documentação técnica;
8. Memória persistente e estado operacional;
9. Instruções da tarefa atual.

### Precedência para o Estado Técnico
Para determinar o estado real da engenharia, utilize a seguinte precedência:
1. **Git e arquivos reais**: O código-fonte na árvore de trabalho é a fonte de verdade do estado implementado (não uma fonte de verdade absoluta e teórica);
2. **Evidências reproduzíveis**: logs gerados, hashes de arquivos e builds qualificantes;
3. **Documentação canônica**: especificações e diagramas;
4. **Memória e worklogs**: histórico de avanços e notas operacionais.

---

## 2. Eventos que Exigem Atualização da Memória

A memória persistente deve ser atualizada apenas quando um destes eventos ocorrer:
- uma decisão durável for tomada (arquitetural, de produto, ou de escopo);
- evidência reutilizável for produzida (execução controlada, revisão retrospectiva, ou descoberta que outra tarefa vá reaproveitar);
- houver mudança de fase (uma etapa de desenvolvimento for concluída ou substituída por outra);
- um commit local for criado; ou
- um handoff for explicitamente solicitado.

Não existe obrigação de atualizar todos os documentos ao final de cada tarefa. Uma tarefa que não produzir nenhum dos eventos acima não precisa tocar a memória persistente.

---

## 3. Regras de Escrita

- **Sem Chain of Thought**: Não registre raciocínios privados, monólogos internos ou discussões de prompt. Registre apenas fatos.
- **Sem Credenciais**: Tokens, chaves e credenciais de sessão do launcher devem ser excluídos.
- **Sem Caminhos Pessoais**: Use o formato de variável de ambiente genérica (ex: `%USERPROFILE%`) em documentos públicos. Absolutos locais devem residir apenas em `.local/` (não versionado).
- **Sem Propaganda**: Evite adjetivos ou narrativas autoelogiosas. Escreva de forma puramente técnica e vinculada a evidências verificáveis.
- **Classificação Estrita de Evidência**: Use apenas os termos `PROVEN`, `STRONG_INFERENCE`, `INCONCLUSIVE`, `REFUTED` ou `SUPERSEDED` para qualificar conclusões.

---

## 4. Auditoria de Hashes após Operações de Risco

Qualquer operação do Git que possa alterar, remover ou reescrever hashes de commits ou bundles exige uma auditoria obrigatória em todos os documentos mutáveis para identificar e corrigir hashes obsoletos.
As operações críticas incluem:
- **Amend** (`git commit --amend`)
- **Rebase** (`git rebase`)
- **Cherry-pick** (`git cherry-pick`)
- **Reset** (`git reset`)
- **Mudança de branch**
- **Recriação de bundle** (`git bundle create`)

Após a conclusão de qualquer uma das ações acima, verifique e atualize as referências a hashes em:
- [PROJECT_MEMORY.md](file:///C:/Users/Samuel/Software/minecraft_modding/PROJECT_MEMORY.md)
- [HANDOFF_STATUS.md](file:///C:/Users/Samuel/Software/minecraft_modding/HANDOFF_STATUS.md)
- [CURRENT_STATE.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/CURRENT_STATE.md)
- [NEXT_ACTIONS.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/operations/NEXT_ACTIONS.md)
