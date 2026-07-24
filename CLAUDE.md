# better-beta-program — Claude Code

@AGENTS.md

Repositório de governança, pesquisa e memória do Better Beta Program.
Não contém código Java nem binários do Minecraft.

## Documentos canônicos (leia sob demanda, não pré-carregados)

- Estado atual: `docs/operations/CURRENT_STATE.md`
- Próximas ações: `docs/operations/NEXT_ACTIONS.md`
- Questões conceituais: `docs/operations/OPEN_QUESTIONS.md`
- Memória do programa: `docs/operations/PROJECT_MEMORY.md`
- Política de memória: `docs/operations/MEMORY_POLICY.md`
- Pesquisa técnica: `docs/sources/TECHNICAL_REFERENCE_INDEX.md`,
  `docs/sources/TECHNICAL_RESEARCH_PROTOCOL.md`,
  `docs/sources/MAPPING_GUIDE.md`
- Conhecimento experimental: `docs/knowledge/CLAIM_INDEX.md`

Consulte o documento relevante antes de afirmar estado, propor pesquisa
técnica, ou reutilizar uma claim — nunca assuma pela memória da
conversa.

## Estado real

Não repita gates já concluídos sem uma causa de regressão documentada.

- Gameplay singleplayer iniciado no Harvester: keybinding de ativação,
  observador de quebra, descoberta BFS (`BlockTags.LOGS`, 26 vizinhos), e
  cadeia completa de candidatos — implementados e validados por build e
  testes automatizados (40 testes).
- Pendentes de validação manual: runtime real da cadeia completa, drops,
  durabilidade.
- Não implementados: multiplayer, servidor dedicado.
- ADR 0002 (hook de quebra): permanece `Proposed (Revision 4)`, **não
  aceita** — os dois experimentos mínimos controlados ainda não foram
  executados.
- ADR 0003 (autonomia de módulos e Companion opcional): `Accepted`.

## Regras de documentação

Ao editar documentos de governança/operações, seguem
`.claude/rules/governance-docs.md` na raiz do workspace, carregado
automaticamente para arquivos deste repositório. Nunca eleve o status de
uma claim além do que a evidência permite; nunca apague histórico —
marque decisões antigas como `SUPERSEDED`.
