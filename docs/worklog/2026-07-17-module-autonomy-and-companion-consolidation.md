# 2026-07-17 — Consolidação: autonomia dos módulos e Better Beta Companion opcional

Status: **exclusivamente documental e arquitetural**. Nenhum código Java
foi alterado. Nenhuma dependência foi adicionada. Nenhum `build.gradle`/
`build.gradle.kts` foi alterado. Nenhum commit foi feito em nenhum dos
dois repositórios.

## Objetivo

Registrar a decisão do proprietário sobre a arquitetura de módulos do
Better Beta Program: cada módulo deve ser autônomo; nenhum addon gráfico
por módulo; um futuro Better Beta Companion opcional, nunca um núcleo
obrigatório; Mod Menu Babric, Glass Config API, Glass Networking, e Prism
Launcher permanecem opcionais/substituíveis, nunca requisitos.

## Estado inicial

- `minecraft-b1.7.3-harvester`: branch `port/stationapi-v2`, HEAD
  `ee127c06c4377114dad54fcb9431a80fb6bf04a1`, com exatamente as alterações
  não commitadas já conhecidas das tarefas anteriores (núcleo `core/`,
  adaptador `client/`, Mixin, testes, e `docs/PARITY_SPEC.md`/
  `harvester.mixins.json` modificados) — preservadas sem nenhuma alteração
  adicional nesta tarefa.
- `better-beta-program`: branch `main`, HEAD
  `0731d0dba912bc74efc66f824bc8b2763752fe71`, com as alterações pendentes
  já conhecidas das consolidações anteriores.

## Documentos consultados

- `better-beta-program/docs/decisions/0001-canonical-catalog-and-profiles.md`
- `better-beta-program/docs/decisions/0002-block-break-hook-selection.md`
- `better-beta-program/MODULE_CATALOG.md`
- `better-beta-program/ROADMAP.md`
- `better-beta-program/PLATFORM.md`
- `better-beta-program/DEPENDENCY_POLICY.md`
- `better-beta-program/README.md`
- `better-beta-program/workspace-template/PROJECT_MEMORY.md`
- `better-beta-program/workspace-template/AGENTS.md`
- `better-beta-program/docs/test-strategy/MULTIMC_MANUAL_SETUP.md` (lido, sem alteração)
- `better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md` (lido, sem alteração)

Buscas textuais confirmaram: nenhum arquivo do repositório
`minecraft-b1.7.3-harvester` menciona um addon gráfico separado
(`*-config-ui.jar`), Mod Menu, GCAPI, Glass Networking, ou Companion — o
exemplo do prompt (`harvester-config-ui.jar`) era hipotético/ilustrativo,
não texto existente a corrigir. Nenhuma alteração foi necessária no
repositório de implementação além do já registrado em tarefas anteriores.

## Documentos alterados

- **Novo**: `docs/decisions/0003-module-autonomy-and-optional-companion.md`
  (ADR completa — ver seção seguinte).
- `PLATFORM.md`: "Prism Launcher is unsupported for this program" →
  corrigido para ambiente opcional/recomendado, referenciando a ADR 0003.
- `workspace-template/PROJECT_MEMORY.md`: "uso do Prism Launcher é
  explicitamente rejeitado" → corrigido de forma equivalente.
- `DEPENDENCY_POLICY.md`: adicionada lista explícita de dependências que
  nenhum módulo pode declarar como obrigatórias (Companion, Mod Menu,
  GCAPI, Glass Networking, outro módulo sem necessidade funcional,
  biblioteca comum obrigatória), referenciando a ADR 0003.
- `MODULE_CATALOG.md`: nota de referência cruzada adicionada à entrada
  "Better Beta Profiles" (`S28`/`R23`), sem renomear ou alterar o escopo
  dessa entrada — mudanças de catálogo continuam exigindo uma ADR própria
  (regra da ADR 0001), respeitada aqui.
- `ROADMAP.md`: nota de referência cruzada adicionada ao Stage 5 (mesma
  entrada "Better Beta Profiles").
- `docs/operations/CURRENT_STATE.md`: nova seção "Arquitetura de módulos e
  Companion opcional (ADR 0003, `Accepted`)".

## ADR criada

`docs/decisions/0003-module-autonomy-and-optional-companion.md`, Status
`Accepted` (decisão do proprietário, não uma proposta em deliberação).
Contém: contexto; decisão; filosofia formal (citações literais); direção
de dependências; Companion não é core; configuração autônoma; interface
opcional futura (não implementada); papel de Mod Menu/GCAPI/Glass
Networking/Prism Launcher; código comum entre módulos; diferenças por
tipo de módulo; compatibilidade com mods de terceiros; distribuição;
alternativas rejeitadas (A–D); consequências; restrições; riscos;
critérios de validação; impacto no Harvester; impacto nos demais módulos;
impacto nos backports; estratégia de migração da interface do Companion;
gates antes da implementação (12 itens); registros relacionados; nota
histórica.

## Orientações anteriores substituídas

- `PLATFORM.md` e `workspace-template/PROJECT_MEMORY.md` descreviam Prism
  Launcher como não suportado/explicitamente rejeitado — substituído por
  "opcional e recomendado", conforme a decisão.
- Nenhuma outra orientação anterior propondo addon gráfico por módulo,
  Mod Menu/GCAPI/Glass Networking obrigatórios, ou um Better Beta Core
  obrigatório foi encontrada em nenhum documento consultado — `README.md`
  e `DEPENDENCY_POLICY.md` já afirmavam corretamente "nenhum Better Beta
  Core obrigatório" antes desta tarefa; a ADR 0003 torna essa posição
  formal, completa, e explícita para todos os componentes citados no
  prompt (Companion, Mod Menu, GCAPI, Glass Networking, Prism Launcher),
  não apenas para o "Core" genérico já mencionado.

## Arquitetura final (resumo)

- Plataforma obrigatória: Babric/Fabric Loader. StationAPI: obrigatória
  somente quando o módulo precisar.
- Nenhum módulo depende de Companion, Mod Menu, GCAPI, Glass Networking,
  Prism Launcher, ou biblioteca comum obrigatória.
- Companion: camada cliente opcional, futura, não implementada; nunca
  contém lógica de gameplay; direção de dependência sempre
  Companion → módulos.
- Configuração: arquivo próprio por módulo, versionado, com fallback
  seguro; GUI nunca é o único caminho.
- Mod Menu/GCAPI: opcionais, suportados apenas pelo Companion, nunca
  referenciados por Mixins/entrypoints obrigatórios/regras de gameplay.
- Glass Networking: não adotada como infraestrutura obrigatória; Harvester
  mantém StationAPI/servidor autoritativo.
- Prism Launcher: ambiente opcional e recomendado, ao lado de MultiMC e
  instalação manual.

## Impacto no Harvester

Nenhum addon gráfico separado será construído. Direção já adotada
reafirmada: networking via StationAPI, servidor autoritativo, drops
individuais (`Q0008`/`Q0009`, `DECIDED`). Nenhuma classe de Mixin,
entrypoint obrigatório, ou serviço de gameplay pode referenciar
Companion/Mod Menu/GCAPI quando o sistema de configuração do Harvester for
implementado (ainda não implementado).

## Impacto nos demais módulos

Todo módulo futuro deve ser projetado, desde o primeiro commit, para
funcionar de forma autônoma com configuração por arquivo, sem importar
classes de Companion/Mod Menu/GCAPI em Mixins, entrypoints obrigatórios,
ou serviços de gameplay.

## Impacto nos backports

Backports devem permanecer completamente independentes do Companion para
carregar e operar — o Companion pode, no máximo, oferecer conveniência de
diagnóstico/configuração, nunca uma dependência funcional.

## Alternativas rejeitadas

Registradas na ADR 0003: (A) Better Beta Core obrigatório em runtime; (B)
addon de configuração separado por mod; (C) Mod Menu/GCAPI obrigatórios;
(D) mod monolítico contendo toda a coleção. Motivos completos na ADR.

## Gates antes de implementar o Companion

Os 12 gates do prompt foram registrados integralmente na ADR 0003, seção
"Gates before implementing the Companion" — nenhum foi executado nesta
tarefa.

## Inconsistências encontradas

- `PLATFORM.md`/`workspace-template/PROJECT_MEMORY.md`: única
  inconsistência real encontrada (Prism Launcher descrito como não
  suportado/rejeitado, mais restritivo que a decisão confirmada) —
  corrigida.
- Nenhuma outra inconsistência encontrada em `MODULE_CATALOG.md`,
  `ROADMAP.md`, `README.md`, `docs/decisions/0001-...md`,
  `docs/decisions/0002-...md`, `workspace-template/AGENTS.md`, ou nos
  documentos do Harvester.

## Validação

Ver o relatório final desta tarefa para o resultado exato de:
`git diff --check`, `git status --short`, `git diff --stat`,
`git diff --name-status` (ambos os repositórios), e o auditor do
knowledge ledger.

## O que não foi feito nesta tarefa (por instrução explícita)

Nenhuma implementação do Companion. Nenhuma alteração de código. Nenhuma
dependência adicionada. Nenhuma alteração de `build.gradle`/
`build.gradle.kts`. Nenhuma release. Nenhum commit.

## Próxima ação exata

Nenhuma implementação do Companion deve começar antes dos 12 gates
registrados na ADR 0003 serem satisfeitos. Nenhum outro módulo
configurável existe ainda além do Harvester (que também não tem sistema
de configuração implementado) — a primeira ação real relacionada a esta
decisão é, portanto, distante no roadmap, não imediata.
