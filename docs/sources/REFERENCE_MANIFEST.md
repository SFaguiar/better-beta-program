# Reference manifest

Compact inventory of every checkout under `_reference/`. **This file is a
quick-lookup table only.** The canonical, detailed record — with
aplicabilidade, autoridade, e observações completas — is
[`TECHNICAL_REFERENCE_INDEX.md`](TECHNICAL_REFERENCE_INDEX.md). If the two
ever disagree, `TECHNICAL_REFERENCE_INDEX.md` wins.

`better-beta-program/docs/research/REFERENCE_REGISTER.md` is an earlier,
narrower manifest (StationAPI-focused acquisitions only, predating this
corpus). It remains accurate for what it covers but is superseded as the
general manifest by this file; see its own note.

| Caminho local | Remote | Ref | Commit | Licença | Classificação | Dirty | Data de aquisição | Finalidade |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `_reference/platform/stationapi-release` | ModificationStation/StationAPI | tag `2.0.0-alpha.6.2` | `2fa8169dc` | MIT | APLICÁVEL DIRETAMENTE | Não | 2026-07-16 | Código-fonte da versão pinada |
| `_reference/stationapi` | ModificationStation/StationAPI | `develop` | `12ce2d463` | MIT | CONCEITUAL APENAS | Não | 2026-06-29 | Acompanhamento de desenvolvimento |
| `_reference/docs/stationapi-wiki` | ModificationStation/StationAPI.wiki | `master` | `9a12bfc7c` | Não declarada | APLICÁVEL COM VALIDAÇÃO | Não | 2026-07-16 | Descoberta de API |
| `_reference/stationapi-example-mod` | calmilamsy/stationapi-example-mod | `master` | `45ea22e0a` | CC0-1.0 | APLICÁVEL COM VALIDAÇÃO | Não | 2026-06-04 | Template recomendado |
| `_reference/platform/fabric-loader` | FabricMC/fabric-loader | tag `0.18.4` | `088e1fe34` | Apache-2.0 | APLICÁVEL DIRETAMENTE | Não | 2026-07-16 | Loader oficial pinado |
| `_reference/platform/babric-loom-plugin-1.10` | babric/babric-loom-plugin | `dev/1.10` | `5b5eaee32` | Nenhuma | APLICÁVEL COM VALIDAÇÃO | Não | 2026-07-16 | Plugin Loom pinado |
| `_reference/babric/babric-loom-plugin` | babric/babric-loom-plugin | `dev/1.11` | `7dba08040` | Nenhuma | CONCEITUAL APENAS | Não | 2025-10-30 | Acompanhamento de linha 1.11.x |
| `_reference/babric/intermediary` | babric/intermediary | `master` | `31c6df198` | CC0-1.0 | APLICÁVEL COM VALIDAÇÃO | Não | 2023-01-25 | Mappings intermediary |
| `_reference/babric/biny-mappings` | calmilamsy/biny-mappings | `b1.7.3` | `bdae1bc94` | CC0-1.0 | APLICÁVEL COM VALIDAÇÃO | Não | 2026-02-16 | Acompanhamento de mappings |
| `_reference/mappings/biny-mappings-pinned` | calmilamsy/biny-mappings | commit `e1fe071` | `e1fe071e3` | CC0-1.0 | APLICÁVEL DIRETAMENTE | Não | 2026-07-16 | Mappings da versão pinada |
| `_reference/babric/prism-instance` | babric/prism-instance | `b1.7.3` (tag `c6d4243`) | `c6d4243476` | Nenhuma | APLICÁVEL COM VALIDAÇÃO | Não | 2026-06-17 | Config MultiMC/Babric |
| `_reference/platform/mixin` | SpongePowered/Mixin | tag `releases/0.8.7` | `4053421aa` | MIT | APLICÁVEL DIRETAMENTE | Não | 2026-07-16 | Fonte do Mixin pinado |
| `_reference/docs/mixin-wiki.mirror.git` | SpongePowered/Mixin.wiki | `master` (mirror bare) | `b2a73a7af` | Não declarada | APLICÁVEL COM VALIDAÇÃO | N/A (bare, sem working tree) | 2026-07-17 | **Referência canônica de integridade** — ver `TECHNICAL_REFERENCE_INDEX.md` |
| `_reference/docs/mixin-wiki` | SpongePowered/Mixin.wiki | `master` | `b2a73a7af` | Não declarada | APLICÁVEL COM VALIDAÇÃO | Sim* | 2026-07-16 | Cópia de conveniência para consulta (não canônica — ver mirror acima) |
| `_reference/docs/mixin-wiki-recovered-pages/` | (exportação, não é checkout Git) | — | — (blob `4b966a7bc`) | Não declarada | APLICÁVEL COM VALIDAÇÃO | N/A | 2026-07-17 | Página recuperada + proveniência (fora de qualquer repositório Git) |
| `_reference/platform/mixinextras` | LlamaLad7/MixinExtras | tag `0.5.0` | `73e5b74a5` | MIT | APLICÁVEL DIRETAMENTE | Não | 2026-07-16 | Dependência transitiva (`@Local` etc.) |
| `_reference/docs/multimc-wiki` | MultiMC/MultiMC5.wiki | `master` | `9d9d3814d` | Não declarada | APLICÁVEL COM VALIDAÇÃO | Não | 2026-07-16 | Documentação operacional |
| `_reference/researched-mods` | N/A | — | — | N/A | **RESERVED SCAFFOLDING** | Não | anterior a esta tarefa | Diretório vazio, sem conteúdo (confirmado nesta tarefa) — reservado para pesquisa futura de mods de referência; não listado em `TECHNICAL_REFERENCE_INDEX.md` enquanto permanecer vazio, para não sugerir uma fonte que não existe |

\* `mixin-wiki` tem uma exclusão staged permanente para
`Flippin'-Mixins,-how-do-they-work?.md` — o caractere `?` é inválido em nomes
de arquivo no Windows/NTFS; as demais 18 páginas foram checadas com sucesso.
A integridade do conteúdo completo (incluindo essa página) é garantida pelo
mirror bare `mixin-wiki.mirror.git` acima, não pelo checkout de trabalho.
Ver `TECHNICAL_REFERENCE_INDEX.md` para detalhe.

## Não adquiridos nesta rodada (com motivo)

| Item | Motivo |
| --- | --- |
| `babric/fabric-loader` (fork) | Não é dependência real deste toolchain — `net.fabricmc:fabric-loader` (oficial) é a dependência resolvida; ver correção em `TECHNICAL_REFERENCE_INDEX.md`. |
| `babric/babric-example-mod` | Histórico/arquivado; o próprio projeto Babric recomenda `stationapi-example-mod` em seu lugar. |
| `FabricMC/fabric-docs` | Licença CC BY-NC-SA 4.0 — pausado, aguardando decisão humana explícita (gatilho de interrupção da tarefa: licença que exige confirmação). |
| `gradle/gradle` | Monorepo completo do motor de build, desproporcional para a necessidade de apenas documentação de uso; referenciado por URL versionada em vez de clonado. |

## Auditoria de commits fixados

Nenhum item classificado `APLICÁVEL DIRETAMENTE` depende de uma branch móvel
sem commit registrado — todos têm o commit exato acima. Itens
`CONCEITUAL APENAS`/`APLICÁVEL COM VALIDAÇÃO` que acompanham uma branch móvel
(`develop`, `dev/1.11`, `b1.7.3` de mappings/intermediary) têm o commit do
momento da última verificação registrado, com a ressalva explícita de que
devem ser revalidados antes de qualquer citação de comportamento atual.
