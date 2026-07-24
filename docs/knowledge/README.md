# Knowledge ledger — Better Beta

Status: **MANDATORY** para quem adicionar, citar ou promover uma afirmação
técnica reutilizável sobre Minecraft Beta 1.7.3, Babric, StationAPI, Fabric
Loader, Mixin, Loom/Ploceus, Gradle ou MultiMC neste programa.

## Princípio central

> A nota não é a evidência.
> A nota é um índice auditável que aponta para a evidência.

O ledger não é uma documentação oficial paralela. Ele registra conclusões
derivadas com escopo, limitações, evidência contrária e condições de revisão.
Uma claim nunca deve ser mais categórica que a evidência que a sustenta.

## Três camadas distintas

1. **Referências externas** — código da versão exata, documentação, wikis,
   mappings, issues, exemplos e bytecode. Índice:
   [`../sources/TECHNICAL_REFERENCE_INDEX.md`](../sources/TECHNICAL_REFERENCE_INDEX.md).
2. **Evidência primária local** — logs, hashes, comandos, builds, screenshots
   confirmadas, dumps de bytecode, diffs e resultados de testes.
3. **Conhecimento derivado** — claims, registros empíricos e discrepâncias
   deste diretório.

Nunca cite a camada 3 como substituta da camada 1 ou 2.

## Estrutura

```text
docs/knowledge/
├── README.md
├── CLAIM_INDEX.md
├── claims/
├── experiments/
├── discrepancies/
└── templates/
```

A pasta `experiments/` preserva a estrutura histórica do projeto e contém
**registros empíricos** de dois tipos obrigatoriamente declarados:

- `CONTROLLED_EXPERIMENT`: execução nova, planejada e controlada;
- `RETROSPECTIVE_EVIDENCE_REVIEW`: releitura de artefatos já existentes.

Um registro retrospectivo não deve ser descrito como experimento executado,
não promove automaticamente uma claim a `REPRODUCED` e deve registrar quando
os artefatos não foram hasheados ou preservados de forma durável.

## Vocabulário de status das claims

- `OBSERVED_ONCE`: uma observação direta, ainda sem repetição adequada.
- `REPRODUCED`: repetição independente nas condições declaradas, com
  resultados equivalentes.
- `PROVEN_WITHIN_SCOPE`: evidência positiva suficiente dentro de um escopo
  explicitamente limitado; normalmente combina fonte exata, bytecode ou
  teste controlado conforme a natureza da afirmação.
- `STRONG_INFERENCE`: conclusão bem sustentada, mas ainda dependente de
  inferência ou sem observação decisiva.
- `INCONCLUSIVE`: evidência insuficiente ou conflitante.
- `REFUTED`: evidência positiva contradiz a afirmação.
- `SUPERSEDED`: uma claim posterior substitui a anterior.
- `NOT_APPLICABLE`: fora do escopo da versão ou do problema.

Nunca use `PROVEN` sem `WITHIN_SCOPE`.

## Disciplina de linguagem

Não escreva “não existe” quando o resultado foi “não encontrado no universo
pesquisado”. Não escreva “sempre” quando apenas um fluxo foi inspecionado.
Não transforme uma classe escolhida pela StationAPI em prova automática de
que todo caminho vanilla passa por ela.

Exemplo adequado:

> `STRONG_INFERENCE`: no checkout pinado, a StationAPI trata
> `SingleplayerInteractionManager.breakBlock(IIII)Z` como ponto de resolução
> relevante da quebra local. A unicidade e a cobertura de todo caminho de
> runtime ainda dependem de bytecode e experimento instrumentado.

## Evidência negativa

- “não encontrei” não significa “não existe”;
- “não ocorreu em um teste” não significa “nunca ocorre”;
- “build passou” não significa “runtime funciona”;
- cliente, singleplayer e servidor são escopos distintos;
- `exit code 0` não prova propriedades funcionais não observadas;
- código de Mixin mostra o que a API modifica, não necessariamente todo o
  fluxo vanilla ou todos os call paths.

## Promoção de confiança

Aumente o status somente com evidência nova. Quando uma claim mudar:

1. preserve o status anterior no histórico;
2. registre a nova evidência;
3. explique por que o status mudou;
4. mantenha limitações e contraprovas;
5. use relações de substituição quando necessário.

## Relação com outros documentos

- ADR: decisão arquitetural;
- claim: afirmação técnica;
- registro empírico: observação ou revisão de evidência;
- worklog: sequência de trabalho.

Aprovar uma ADR não promove automaticamente suas premissas a fatos.

## Privacidade e propriedade intelectual

Não registre tokens, profile IDs, caminhos pessoais completos, fontes
vanilla decompiladas, JARs proprietários ou conteúdo integral sem licença.
Use caminhos relativos ou variáveis como `%USERPROFILE%`, hashes e trechos
mínimos.

## Auditoria

Execute:

```powershell
.\better-beta-program\tools\audit-knowledge-ledger.ps1 -Detailed
```

O auditor verifica estrutura e coerência documental. A mensagem
`No structural issues found` significa apenas que nenhuma violação coberta
pelas regras atuais foi detectada. Ela não certifica a veracidade de uma
claim, a existência real de toda evidência externa nem a correção de uma
arquitetura.
