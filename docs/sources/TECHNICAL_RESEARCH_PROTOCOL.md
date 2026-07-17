# Technical research protocol

Fluxo obrigatório antes de propor arquitetura ou escrever código que dependa
de Minecraft Beta 1.7.3, Babric, StationAPI, Fabric Loader, Loom/Ploceus,
mappings ou Mixin.

Consulte `TECHNICAL_REFERENCE_INDEX.md` para localizar fontes pinadas e
`MAPPING_GUIDE.md` para resolver nomes e descriptors.

## Regra operacional

Documentação ajuda a descobrir.
Código da versão exata sustenta afirmações estáticas.
Bytecode sustenta injection points.
Execução controlada sustenta comportamento de runtime.
Revisão retrospectiva sustenta apenas o que os artefatos preservados mostram.

## Fluxo obrigatório

1. **Identificar versão.** Leia as versões reais em `gradle.properties`,
   `build.gradle.kts` e metadata resolvida.
2. **Identificar lado.** Declare separadamente:
   - client;
   - singleplayer local;
   - multiplayer client;
   - dedicated server.
3. **Consultar API/Javadoc da versão exata.**
4. **Consultar wiki oficial**, classificada como descoberta, não prova.
5. **Procurar uso dentro da própria implementação** pinada.
6. **Consultar exemplo recomendado**, sem tratá-lo como especificação.
7. **Resolver mappings e descriptors** no commit pinado.
8. **Inspecionar bytecode** quando a conclusão depender de call graph,
   retorno, locais, opcode ou injection point.
9. **Procurar issues/PRs de mantenedores**.
10. **Consultar o ledger** como índice de pesquisa anterior, abrindo sempre
    a evidência primária e verificando escopo e limitações.
11. **Consultar exemplos comunitários** apenas como fonte de baixa
    autoridade.
12. **Escolher o tipo de verificação empírica**:
    - `CONTROLLED_EXPERIMENT` para uma execução nova, planejada e controlada;
    - `RETROSPECTIVE_EVIDENCE_REVIEW` para releitura de logs ou artefatos
      existentes.
13. **Registrar evidência e classificação** antes de informar ADR ou código.

## Campos mínimos por conclusão

- versão exata;
- commit da fonte consultada;
- arquivo;
- classe;
- método;
- descriptor JVM, quando relevante;
- lado;
- observação;
- inferência separada;
- limitações;
- condição de refutação;
- classificação epistemológica.

Use as classificações do ledger:

- `OBSERVED_ONCE`;
- `REPRODUCED`;
- `PROVEN_WITHIN_SCOPE`;
- `STRONG_INFERENCE`;
- `INCONCLUSIVE`;
- `REFUTED`;
- `SUPERSEDED`;
- `NOT_APPLICABLE`.

Não use `PROVEN` sem `WITHIN_SCOPE`.

## Regras para afirmações de ausência

Use `NOT_FOUND_IN_SEARCH_SCOPE` no texto da afirmação e registre:

- módulos;
- namespaces;
- queries;
- commits;
- arquivos ou wikis não examinados.

“Não encontrado” não é “inexistente”.

## Experimento controlado

Um `CONTROLLED_EXPERIMENT` deve registrar previamente:

- pergunta;
- hipótese e alternativa;
- ambiente e hashes;
- procedimento;
- resultado esperado;
- critérios de sucesso/falha;
- resultado observado;
- artefatos e hashes;
- rollback.

Uma execução controlada pode sustentar comportamento de runtime apenas no
escopo efetivamente testado.

## Revisão retrospectiva

Uma `RETROSPECTIVE_EVIDENCE_REVIEW` deve declarar explicitamente:

- que nenhuma nova execução ocorreu;
- quando os artefatos foram produzidos;
- se os hashes não foram registrados;
- se o commit/JAR executado é apenas inferido;
- quais claims são sustentadas apenas como `OBSERVED_ONCE` ou `REPRODUCED`.

Não chame revisão retrospectiva de experimento executado.

## Aprovação arquitetural

Para ADRs dependentes de injection points:

1. pesquisa estática seleciona candidatos;
2. bytecode e experimento mínimo validam os pontos;
3. somente depois a ADR pode ser aceita como decisão de implementação
   definitiva, salvo decisão humana explícita em contrário.

Aprovar a execução de um experimento não equivale a aceitar a ADR.

## Páginas web sem repositório clonável

Registre:

```md
- URL:
- título:
- data de acesso:
- finalidade:
- resumo próprio:
- necessita confirmação no código?:
```

Não copie a página integralmente.

## Alerta sobre documentação moderna

Documentação moderna do Fabric e conhecimento geral de Minecraft atual não
descrevem automaticamente Beta 1.7.3. Classifique-os como
`CONCEITUAL APENAS` até validação no código, bytecode ou runtime da versão
alvo.
