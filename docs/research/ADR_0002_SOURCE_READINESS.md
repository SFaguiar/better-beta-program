# ADR 0002 — Source readiness report

Status of this report: **updated 2026-07-17.** The review this report
originally called for has now happened — see
`docs/decisions/0002-block-break-hook-selection.md`, "Revision 3 note", for
the full source-grounded re-verification. ADR 0002 remains
`Status: Proposed (Revision 3)` — this report's job was only to establish
readiness for that review, and now to record that the review is done;
approving the ADR (`Proposed` → `Accepted`) is still exclusively the
repository owner's decision, not automated by this report.

## Fontes necessárias para revisar a ADR 0002

Para revisar com confiança as afirmações da ADR 0002 (dois adaptadores de
Mixin — singleplayer client-only, multiplayer/servidor dedicado
server-only — chamando um serviço de domínio comum), a revisão precisa de:

1. Mappings Biny na versão exata pinada, para confirmar nomes de
   classe/método/descriptor.
2. Código-fonte da StationAPI na versão exata pinada, para confirmar quais
   Mixins já existem nos métodos-alvo e seus pontos de injeção exatos.
3. Fonte do Sponge Mixin na versão compatível, para confirmar semântica
   precisa de `@Inject`, `@Redirect`, `@At("RETURN")`, prioridade de Mixin,
   e captura de retorno (`CallbackInfoReturnable`).
4. Fonte do MixinExtras na versão usada, para confirmar a API de `@Local`
   citada na ADR como forma de capturar variáveis locais sem depender de
   campos privados da StationAPI.
5. Fonte do Fabric Loader oficial na versão exata pinada, para confirmar
   como entrypoints/Mixins são carregados e aplicados por lado
   (client/server), e se há alguma diferença de comportamento entre
   singleplayer e o carregamento client de fato usado.
6. Documentação/wiki da StationAPI e do Mixin, para descoberta adicional de
   qualquer evento ou API pública que possa ter sido adicionada desde a
   pesquisa original (StationAPI expõe módulos ativamente desenvolvidos).
7. Bytecode real dos métodos-alvo (`SingleplayerInteractionManager.breakBlock`,
   `ServerPlayerInteractionManager.tryBreakBlock`), para confirmar
   disponibilidade de variáveis locais nos pontos de injeção exatos — a ADR
   já registra isso como pendente de validação empírica, não como fato.
8. Fonte da extensão Loom da Babric na versão exata pinada, para confirmar
   se ela introduz alguma diferença na forma como Mixins client/server são
   aplicados neste toolchain específico (relevante porque a distinção
   singleplayer/multiplayer desta ADR depende de como o Loom separa os
   ambientes de execução).

## Fontes agora disponíveis (adquiridas nesta tarefa)

| # | Fonte necessária | Status | Caminho local |
| --- | --- | --- | --- |
| 1 | Mappings Biny (versão pinada) | **Disponível** | `_reference/mappings/biny-mappings-pinned` |
| 2 | StationAPI (versão pinada) | **Disponível** (corrigido nesta tarefa — antes só havia `develop`) | `_reference/platform/stationapi-release` |
| 3 | Sponge Mixin (versão compatível) | **Disponível** (novo) | `_reference/platform/mixin` |
| 4 | MixinExtras (versão usada) | **Disponível** (novo) | `_reference/platform/mixinextras` |
| 5 | Fabric Loader oficial (versão pinada) | **Disponível** (novo; corrige a presunção de fork da Babric) | `_reference/platform/fabric-loader` |
| 6 | Documentação/wiki StationAPI e Mixin | **Disponível** (novo, com uma página ausente por limitação de Windows) | `_reference/docs/stationapi-wiki`, `_reference/docs/mixin-wiki` |
| 7 | Bytecode real dos métodos-alvo | **Ausente** — não gerado nesta tarefa (fora de escopo: geração de bytecode/fontes mapeadas é build, não aquisição de referência) | `_reference/local-generated/bytecode/` (scaffolding vazio) |
| 8 | Extensão Loom da Babric (versão pinada) | **Disponível** (corrigido nesta tarefa — antes o checkout estava no branch errado, `dev/1.11` em vez de `dev/1.10`) | `_reference/platform/babric-loom-plugin-1.10` |

## Fontes ainda ausentes

- **Bytecode real** dos dois métodos-alvo da ADR. A ADR já classifica a
  disponibilidade de variáveis locais no ponto de injeção como
  `STRONG_INFERENCE`/pendente de validação — isso permanece verdadeiro até
  que o item 7 acima seja gerado (via `javap` ou geração de fontes mapeadas
  pelo Loom) e revisado.
- **Documentação oficial do Fabric** (`FabricMC/fabric-docs`) — pausada por
  licença CC BY-NC-SA 4.0, aguardando decisão humana. Não bloqueia a revisão
  da ADR diretamente (a ADR já não se apoia em documentação Fabric moderna
  sem validação, por desenho), mas seria útil para confirmar terminologia
  geral de entrypoints/sides caso surjam dúvidas durante a revisão.

## Afirmações revalidadas (2026-07-17 — as 5 abaixo, todas resolvidas)

Cada uma das 5 afirmações listadas nesta seção foi revalidada por três
agentes de pesquisa somente-leitura contra os checkouts corretamente
pinados. Nenhuma contradição foi encontrada; os detalhes exatos estão na
seção "Revision 3 note" de `docs/decisions/0002-block-break-hook-selection.md`.
Resumo:

1. `stationapi_clearCache` — **PROVEN**, reconfirmado em ambos os métodos
   contra `_reference/platform/stationapi-release` (tag `2.0.0-alpha.6.2`).
2. `x, y, z` como parâmetros dos dois métodos-alvo — **PROVEN**, descriptors
   exatos confirmados (`breakBlock(IIII)Z` herdado de `InteractionManager`;
   `tryBreakBlock(III)Z` declarado em `ServerPlayerInteractionManager`).
3. MixinExtras `@Local` qualificada como dependência — **PROVEN**, e além
   disso agora com evidência de runtime real (logs de cliente e servidor
   mostrando `MixinExtrasServiceImpl(version=0.5.0)` inicializado
   automaticamente via Fabric Loader, sem necessidade de bootstrap manual).
4. `PacketHelper.send(Packet)` — **PROVEN**, citação exata reconfirmada
   contra a versão pinada de `station-networking-v0`.
5. Extensão Loom da Babric não introduz suposição de servidor integrado —
   **PROVEN** (ausência de tal suposição confirmada no Fabric Loader/Loom
   pinados; nenhuma evidência em contrário).

## Afirmações atuais da ADR que precisam ser revalidadas com o corpus agora disponível (histórico — já resolvido acima)

1. **"Ambos os pontos de injeção já carregam um `@Inject(at = @At("RETURN"))` da
   StationAPI"** — a ADR cita isso como `PROVEN` por leitura de código na
   pesquisa original. Com o código agora disponível na versão *exata*
   pinada (antes estava em `develop`, divergente), esta afirmação deve ser
   re-lida contra `_reference/platform/stationapi-release` para confirmar
   que o Mixin `stationapi_clearCache` (ou equivalente) ainda existe
   exatamente como descrito — a versão de `develop` usada na pesquisa
   original pode ter descrito um estado diferente do que existe na tag
   `2.0.0-alpha.6.2` real.
2. **"`x, y, z` são parâmetros do método em ambos os alvos"** — mesma
   ressalva: confirmar contra a assinatura exata na versão pinada, não em
   `develop`.
3. **"MixinExtras `@Local` está disponível como dependência já qualificada"**
   — agora verificável diretamente contra `_reference/platform/mixinextras`
   na tag `0.5.0` exata, em vez de presumido a partir de logs de runtime.
4. **"`PacketHelper.send(Packet)` resolve a dualidade singleplayer/multiplayer
   no transporte"** — citação já feita a partir do código-fonte da
   StationAPI, mas lida no checkout `develop` durante a pesquisa original.
   Confirmar que a classe/método existem de forma idêntica na tag pinada.
5. **A extensão Loom da Babric não introduz nenhuma diferença relevante na
   separação client/server de Mixins** — esta é uma premissa **implícita**
   da ADR, nunca verificada diretamente porque o checkout correto
   (`dev/1.10`) não estava disponível durante a pesquisa original. Deve ser
   revisada agora que está disponível.

## Premissas modernas potencialmente incompatíveis com Beta 1.7.3 (checklist de vigilância)

- **Já identificada e corrigida**: a suposição de servidor integrado em
  singleplayer (não existe antes da Java Edition 1.3.1) — este foi o erro
  que originou a Revisão 2 da ADR.
- **A verificar durante a revisão**: qualquer suposição sobre ordem de
  carregamento de Mixin, prioridade padrão, ou comportamento de
  `@At("RETURN")` com múltiplos injectors deve ser confirmada contra a
  versão exata do Sponge Mixin (`0.17.0+mixin.0.8.7`, agora disponível em
  `_reference/platform/mixin`), não contra conhecimento geral de versões
  modernas do Mixin — a API de Mixin evolui entre versões.
- **A verificar durante a revisão**: se a documentação do Fabric Loader
  oficial (agora disponível na versão pinada) descreve algum comportamento
  específico de "dedicated server" que pressupõe um cliente integrado
  moderno — isso deve ser lido com o mesmo ceticismo que motivou a Revisão 2
  da ADR, não presumido compatível apenas por ser a versão oficial.

## Readiness

**`READY_FOR_APPROVAL`** (superseded from `PARTIALLY_READY`, 2026-07-17)

Justificativa: a revisão textual completa foi executada — todas as 5
afirmações pendentes foram revalidadas contra os checkouts corretamente
pinados, sem contradição, apenas refinamentos (ver seção acima e a
"Revision 3 note" da ADR). O que ainda falta continua sendo puramente
empírico: bytecode/fontes mapeadas geradas localmente para confirmar
disponibilidade de variáveis locais nos pontos de injeção exatos, e a
documentação Fabric oficial (ainda pausada por licença — ver
`FABRIC_DOCS_ACQUISITION_DECISION.md` — não crítica para esta ADR). Esses
dois itens continuam sem bloquear a aprovação da **arquitetura** da ADR
(dois adaptadores + serviço de domínio comum) pelo proprietário — eles
bloqueiam apenas a confirmação empírica final de detalhes de injeção
específicos, que a própria ADR já atribui aos dois experimentos mínimos,
não a esta revisão textual. Por isso a ADR distingue explicitamente
`READY_FOR_APPROVAL` (arquitetura) de `PROVISIONAL UNTIL EXPERIMENT`
(pontos de injeção, prioridades, captura de estado, `@Local`).

## Próxima ação exata

Aprovação humana explícita da ADR 0002 (mudança de `Status: Proposed` para
`Accepted`), seguida — somente após essa aprovação — pela execução de um
dos dois experimentos mínimos independentes já desenhados (singleplayer ou
multiplayer). Nenhum dos dois experimentos foi executado nesta tarefa.
