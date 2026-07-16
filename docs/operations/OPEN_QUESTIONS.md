# Open Questions — Better Beta Program

Registro de pendências conceituais, decisões arquiteturais ou legais em aberto para o programa.

---

## Questão Q0001: Licença definitiva do Harvester 2.x

- **Identificador**: `Q0001`
- **Pergunta**: Qual será a licença definitiva aplicada ao repositório público de `minecraft-b1.7.3-harvester`?
- **Contexto**: O mod Harvester 2.x foi reiniciado do zero em uma linhagem Git limpa (clean-room) para conter e isolar material proprietário e base-edits do ModLoader legado (preservado em bundle privado). O repositório moderno está atualmente sem licença comitada, pendente de auditoria de autoria completa.
- **Impacto**: Impede a publicação de releases oficiais e empacotamento até que a proveniência e o direito de redistribuição estejam juridicamente estabelecidos.
- **Evidência Disponível**:
  - [HARVESTER_AUDIT.md](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/research/HARVESTER_AUDIT.md)
  - [LEGACY_CONTAINMENT.md](file:///C:/Users/Samuel/Software/minecraft_modding/minecraft-b1.7.3-harvester/docs/LEGACY_CONTAINMENT.md)
- **Alternativas**:
  - **Alternativa A**: Aplicar a licença padrão `0BSD` para todo o código novo (alinhado com o Better Beta).
  - **Alternativa B**: Aplicar outra licença permissiva (ex: `MIT` ou `Apache-2.0`) se exigido para compatibilidade.
- **Quem pode decidir**: Samuel Aguiar (Proprietário do repositório).
- **Condição de Fechamento**: Conclusão da auditoria de autoria e comitação do arquivo `LICENSE` no repositório modernizado.
- **Estado**: `OPEN`
