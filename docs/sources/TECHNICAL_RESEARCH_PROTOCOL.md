# Technical research protocol

Mandatory flow before proposing architecture or writing code that touches
Minecraft Beta 1.7.3, Babric, StationAPI, Fabric Loader, Loom/Ploceus,
mappings, or Mixin. See `TECHNICAL_REFERENCE_INDEX.md` for where each source
actually lives and `MAPPING_GUIDE.md` for name resolution.

## Regra operacional

Documentação descobre.
Código da versão exata confirma.
Bytecode confirma injection points.
Experimento mínimo prova o comportamento.

## The 13-step flow

1. **Identificar versão.** Confirm the exact pinned version from
   `minecraft-b1.7.3-harvester/gradle.properties` (or `build.gradle.kts` for
   plugin versions) — never assume the version from memory or from a
   differently-versioned checkout that happens to exist locally.
2. **Identificar lado.** Determine which of these four contexts the question
   is actually about, explicitly — they are not interchangeable in Beta
   1.7.3 (see the ADR 0002 revision worklog for why this distinction is load
   bearing, not academic):
   - client (rendering/input, no world authority)
   - singleplayer local (client process resolves world state directly — Beta
     1.7.3 has **no integrated server**; that architecture starts at Java
     Edition 1.3.1)
   - multiplayer client (sends intent, waits for server confirmation)
   - dedicated server (or any real server the multiplayer client connects
     to — authoritative)
3. **Consultar API ou Javadoc da versão exata.** Read the pinned-version
   checkout (`TECHNICAL_REFERENCE_INDEX.md` tells you which path is the
   pinned one vs. a development-tracking checkout) — not whichever checkout
   is more convenient.
4. **Consultar wiki oficial.** Wikis discover intent and architecture; they
   are not proof of current behavior (`APLICÁVEL COM VALIDAÇÃO` at best).
5. **Procurar uso dentro da própria implementação.** Search the pinned
   StationAPI/Loader/Mixin source for how it already uses the class/method
   in question — existing Mixins are strong, direct evidence of both
   behavior and conflict risk (see the block-break hook research for a
   worked example: every candidate Mixin target already had a StationAPI
   Mixin on it, confirmed by reading source, not assumed).
6. **Consultar exemplo recomendado.** `stationapi-example-mod` shows the
   idiomatic subscription pattern — useful as a template, never as a
   specification.
7. **Inspecionar código mapeado do Minecraft.** Use the pinned Biny mapping
   (`MAPPING_GUIDE.md`) to resolve real class/method names and descriptors.
   If mapped sources need to be generated locally (via the Loom toolchain),
   they belong only in `_reference/local-generated/minecraft-sources/` —
   **never** in either project repository, and never redistributed (Mojang
   material — see `docs/LEGAL_AND_LICENSE_POLICY.md` section 4).
8. **Inspecionar bytecode se depender de injection point.** Use `javap` or
   equivalent against the pinned artifact/local build output when a Mixin's
   correctness depends on exact bytecode shape (local variable slots,
   instruction shift targets). Store any such dump under
   `_reference/local-generated/bytecode/`, never in a project repository.
9. **Procurar issue ou PR dos mantenedores.** Confirms known bugs, intended
   behavior, or rejected approaches — cite the issue/PR URL and date
   accessed, do not paste its full content.
10. **Consultar o ledger de conhecimento.** After working through the
    primary-source steps above (1-9), check
    `better-beta-program/docs/knowledge/CLAIM_INDEX.md` before starting any
    new investigation from scratch — a claim may already cover this exact
    question. **The ledger avoids repeating research; it never substitutes
    for verification.** Before relying on a claim: confirm its status,
    confirm its scope (version, side, commit range) actually matches the
    current task, open the primary evidence it cites, and check its
    contrary-evidence/limitations sections — a claim whose scope doesn't
    match, or that is `INCONCLUSIVE`/`SUPERSEDED`, is a pointer to keep
    researching, not an answer. See
    `better-beta-program/docs/knowledge/README.md` for the full discipline
    (status vocabulary, negative-evidence rules, update policy).
11. **Consultar exemplos comunitários.** Lowest-authority source in this
    list — useful for spotting patterns, never sufficient alone to justify
    an architectural decision.
12. **Criar experimento mínimo.** Before committing to an architecture,
    build the smallest possible probe that proves or refutes the specific
    claim in question (see the block-break hook ADR's minimal-experiment
    plans for the shape this should take: observe-and-log-once, no
    side effects). Register it as `EXP-XXXX` in the knowledge ledger once
    executed — see `docs/knowledge/templates/EXPERIMENT_TEMPLATE.md`.
13. **Registrar evidência.** Every conclusion that will inform an ADR,
    worklog, or code change must record the fields in the next section —
    not just a narrative summary. If the conclusion is reusable beyond this
    task, create or update the corresponding `CLM-XXXX` claim in the
    knowledge ledger rather than only leaving it in a worklog.

## Required evidence fields per conclusion

- Versão (exata, do `gradle.properties`/`build.gradle.kts`, não de memória)
- Commit (do `_reference` checkout usado, não da branch em geral)
- Arquivo
- Classe
- Método
- Descriptor (quando relevante — obrigatório para Mixins)
- Lado (client / singleplayer local / multiplayer client / dedicated
  server)
- Evidência (trecho citado, com caminho e linha, ou referência ao commit)
- Limitações (o que a evidência **não** prova)
- Classificação:
  - `PROVEN` — lido diretamente no código/mapping/bytecode da versão exata,
    ou confirmado por experimento mínimo executado.
  - `STRONG_INFERENCE` — convergência de evidências indiretas (nome, papel,
    padrão arquitetural conhecido), sem leitura direta do corpo do método
    ou teste que o confirme.
  - `INCONCLUSIVE` — evidência insuficiente ou conflitante.
  - `REFUTED` — evidência direta contradiz a hipótese.
  - `SUPERSEDED` — conclusão anterior substituída por evidência mais nova ou
    mudança de versão.

## Web sources without a clonable repository (section 2.4 of the task rules)

For pages that cannot be cloned (a wiki-less doc site, a forum post, a blog):

```md
- URL:
- Título:
- Data de acesso:
- Finalidade:
- Resumo próprio (curto, nunca a página integral):
- Necessita confirmação no código? (sim/não)
```

Never copy the full page. Never reproduce more than a short quote with
attribution, consistent with `docs/LEGAL_AND_LICENSE_POLICY.md`.

## Explicit warning — do not extrapolate modern Fabric/Minecraft documentation

Fabric's official documentation (and general Minecraft-modding community
knowledge) describes **modern** Minecraft, which has structurally different
architecture in ways that matter for Beta 1.7.3 — the integrated server
being the concrete example already found and corrected in this project (ADR
0002, Revision 2: Beta 1.7.3 singleplayer has no integrated server; that
architecture starts at Java Edition 1.3.1). Any claim sourced from modern
Fabric documentation or general modern-Minecraft knowledge must be validated
against the actual mapped Beta 1.7.3 code before being treated as fact for
this project. Classify such sources `CONCEITUAL APENAS` until validated, per
`TECHNICAL_REFERENCE_INDEX.md`.
