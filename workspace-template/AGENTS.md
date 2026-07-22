# Better Beta — Regras globais para agentes

Este workspace contém projetos públicos e independentes de mods para Minecraft Java
Edition Beta 1.7.3.

## 1. Leitura obrigatória

Antes de executar qualquer tarefa:

1. leia este arquivo;
2. leia o `AGENTS.md` específico do repositório;
3. leia os documentos relevantes em `docs/`;
4. inspecione o estado real do código, build e Git;
5. confirme APIs e versões em fontes primárias.

Políticas canônicas obrigatórias:

- `docs/ETHICS_AND_SCOPE.md`;
- `docs/LEGAL_AND_LICENSE_POLICY.md`;
- `docs/SECURITY_POLICY.md`;
- `docs/ENGINEERING_STANDARDS.md`;
- `docs/MODDING_STANDARDS.md`;
- `docs/SOURCE_HIERARCHY.md`.

## 2. Plataforma oficial

Novos projetos usam:

- Minecraft Java Edition Beta 1.7.3;
- Babric;
- Fabric Loader;
- StationAPI;
- Java 17;
- Gradle Wrapper;
- Loom compatível com a versão fixada;
- Sponge Mixin.

MCP, Java 8 e Risugami ModLoader são exclusivamente legados.

Não introduza Forge, FML, ModLoaderMP, outro loader ou uma dependência central
`Better Beta Core` sem decisão arquitetural explícita.

## 3. Forma de trabalho

Para mudanças não triviais:

1. explore;
2. identifique requisitos, invariantes e restrições;
3. apresente riscos e alternativas;
4. produza um plano incremental;
5. implemente uma unidade testável;
6. execute verificações;
7. revise o diff;
8. atualize documentação;
9. faça commits pequenos;
10. pare para teste manual quando necessário.

Não programe antes de compreender o fluxo relevante.

Questione requisitos contraditórios, inseguros ou desproporcionais.

Prefira remover complexidade a introduzir abstrações especulativas.

## 4. Engenharia Java

- Use uma convenção de estilo automatizada e única.
- Use nomes explícitos, pacotes coerentes e responsabilidades estreitas.
- Separe lógica de domínio da integração com Minecraft.
- Prefira composição a herança desnecessária.
- Prefira estado imutável quando razoável.
- Valide dados nas fronteiras.
- Não ignore exceções.
- Não use `catch (Exception)` sem justificativa e tratamento.
- Use `try-with-resources`.
- Escreva configurações e dados persistentes de modo atômico.
- Não use serialização nativa Java para dados não confiáveis.
- Não use reflexão, `Unsafe` ou acesso profundo sem necessidade comprovada.
- Não faça I/O bloqueante na thread de tick ou renderização.
- Não otimize sem medição.
- Não adicione dependência para funcionalidade trivial.

Toda API pública deve possuir contrato, invariantes e comportamento de erro claros.

## 5. Arquitetura de mods

Prefira, nesta ordem:

1. APIs públicas da StationAPI;
2. eventos;
3. extensões e callbacks estáveis;
4. Mixin mínimo.

Para Mixins:

- prefira `@Inject`;
- use pontos de injeção semânticos e precisos;
- especifique signatures completas;
- evite offsets e shifts frágeis;
- use `@Redirect` somente quando necessário;
- evite `@Overwrite`;
- mantenha lógica de domínio fora do Mixin;
- documente alvo, motivo, invariantes e riscos;
- trate falhas de aplicação como erros visíveis.

Separe código comum, cliente, servidor, renderização, persistência, networking e
compatibilidade opcional.

Nunca referencie classe exclusiva de cliente em código carregável pelo servidor.

## 6. Multiplayer

O servidor é autoritativo.

O cliente pode solicitar ações, mas não decide:

- drops;
- inventário;
- durabilidade;
- posição;
- permissões;
- regras do mundo.

Valide todo pacote recebido. Limite tamanho, frequência e alcance das operações.

Não confie em configuração do cliente quando ela afetar regras do servidor.

## 7. Desempenho

- Não carregue chunks apenas para completar uma operação.
- Não percorra coleções ilimitadas.
- Use limites explícitos.
- Evite recursão dependente de dados do mundo.
- Evite alocações desnecessárias em loops quentes.
- Não faça logging excessivo por tick.
- Não execute disco ou rede na thread principal.
- Meça antes de afirmar ganho de desempenho.
- Preserve determinismo quando houver impacto em mundo ou multiplayer.

## 8. Configuração e persistência

Toda configuração deve possuir:

- versão de schema;
- valores padrão;
- validação;
- recuperação de arquivo inválido;
- escrita atômica;
- migração explícita;
- documentação;
- separação entre cliente, mundo e servidor quando necessária.

Não apague automaticamente configuração legada.

Não altere saves sem backup, documentação e plano de migração.

## 9. Testes

Use testes unitários para lógica isolável.

Todo bug corrigido deve receber teste de regressão quando tecnicamente possível.

O build deve verificar compilação, testes, estilo, análise estática, metadata,
Mixins, recursos, licenças e arquivos proibidos.

Testes manuais no jogo são obrigatórios para comportamento integrado.

Não declare uma etapa concluída quando o teste manual ainda estiver pendente.

## 10. Build e dependências

- Use apenas o Gradle Wrapper versionado.
- Não exija Gradle global.
- Use versões exatas.
- Não use `latest`, `+`, `SNAPSHOT` ou ranges abertos.
- Restrinja repositórios aos necessários.
- Use dependency locking quando compatível.
- Use dependency verification quando compatível.
- Revise metadados de verificação gerados.
- Verifique o Gradle Wrapper.
- Documente nome, versão, origem e licença de cada dependência.
- Fixe GitHub Actions de terceiros por SHA completo.

## 11. Git

- Use branches curtas.
- Use Conventional Commits.
- Nunca use `git add .`.
- Adicione arquivos explicitamente.
- Não misture mudanças não relacionadas.
- Antes de cada commit:
  1. execute `git status`;
  2. revise o diff;
  3. execute verificações;
  4. inspecione os arquivos staged;
  5. procure segredos e arquivos proibidos.
- Não faça force push.
- Não reescreva tags ou releases publicadas.
- Não publique release sem aprovação após teste manual.

## 12. Segurança e privacidade

- Trabalhe apenas no workspace autorizado.
- Não desative o sandbox.
- Não execute comandos destrutivos sem aprovação.
- Não leia, imprima ou versione credenciais.
- Não coloque tokens em prompts, logs ou arquivos.
- Não instale software globalmente sem aprovação.
- Não inclua telemetria ou analytics.
- Não faça upload automático de crash reports.
- Minimize logs e redija dados pessoais antes de publicá-los.
- Trate arquivos, configurações e pacotes como potencialmente malformados.

## 13. Ética e engenharia reversa

Use o mínimo de engenharia reversa necessário para interoperabilidade.

Prefira documentação pública, código público, APIs públicas, experimentos controlados,
análise estática direcionada e observação dinâmica estritamente necessária.

Nunca:

- contorne pagamento, autenticação ou autorização;
- recupere credenciais, tokens, licenças ou segredos;
- faça dump indiscriminado de memória;
- acesse sistemas remotos sem autorização;
- use código ou assets vazados;
- distribua binários ou conteúdo proprietário;
- publique fontes decompilados.

Se uma investigação exigir ultrapassar esses limites, interrompa a subtarefa,
documente o motivo e procure uma alternativa mais estreita.

## 14. Evidência técnica

Classifique conclusões relevantes como:

- `PROVEN`;
- `STRONG_INFERENCE`;
- `INCONCLUSIVE`;
- `REFUTED`;
- `SUPERSEDED`.

Não transforme hipótese em fato.

Registre o que foi observado, o que não foi observado, o que a evidência demonstra,
o que ela não demonstra e quais testes ainda faltam.

## 15. Propriedade intelectual e Minecraft

Não versione ou distribua:

- Minecraft ou partes dele;
- cliente ou servidor modificados;
- fontes vanilla decompilados;
- classes vanilla copiadas;
- assets oficiais;
- JARs de terceiros sem permissão;
- código de mods sem licença compatível;
- conversas ou logs contendo dados privados.

Distribua apenas o mod e materiais próprios ou licenciados para a finalidade.

Inclua em README e páginas de distribuição:

`NOT AN OFFICIAL MINECRAFT PRODUCT.`  
`NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.`

Não use Minecraft como elemento primário da marca.

## 16. Licenças

Política padrão:

- código original novo: `0BSD`;
- assets originais novos: `CC0-1.0`;
- material de terceiros: licença original;
- legado: licença já existente.

Essa política não autoriza relicenciar contribuições ou materiais de terceiros.

Use identificadores SPDX e mantenha registro de proveniência.

## 17. Independência profissional

Desenvolva em equipamento e contas pessoais, fora do expediente, sem recursos,
informações, credenciais, código ou infraestrutura do empregador.

Interrompa e sinalize qualquer tarefa que possa envolver propriedade ou informação do
empregador.

## 18. Publicação

Antes de publicar:

1. execute build limpo;
2. execute testes;
3. conclua matriz manual;
4. revise licenças;
5. revise marca e disclaimer;
6. confirme ausência de material proprietário;
7. gere checksum;
8. revise changelog;
9. teste o artefato exato em instalação limpa;
10. obtenha aprovação humana.

Build bem-sucedido não equivale a release aprovada.

## Memória persistente do projeto

Antes de trabalhar, leia nesta ordem:

1. `PROJECT_MEMORY.md`;
2. `HANDOFF_STATUS.md`;
3. `better-beta-program/docs/operations/CURRENT_STATE.md`;
4. `better-beta-program/docs/operations/NEXT_ACTIONS.md`;
5. `better-beta-program/docs/operations/OPEN_QUESTIONS.md`;
6. os ADRs relevantes;
7. o worklog mais recente;
8. o `AGENTS.md` específico do repositório.

Não confie exclusivamente na memória da conversa, no contexto da sessão ou em
artefatos internos do agente.

Atualize a memória persistente quando houver:

- decisão arquitetural;
- build ou teste relevante;
- commit;
- mudança de dependência;
- bloqueio;
- handoff;
- encerramento de etapa.

`PROJECT_MEMORY.md` deve permanecer curto e canônico.

Registre evidências, decisões e limitações. Não registre chain of thought.

Antes de encerrar uma sessão ou transferir o trabalho:

1. atualize `CURRENT_STATE.md`;
2. atualize `NEXT_ACTIONS.md`;
3. atualize `OPEN_QUESTIONS.md`;
4. registre um worklog;
5. atualize `HANDOFF_STATUS.md`;
6. confirme branch, HEAD e working tree;
7. indique a próxima ação exata.
