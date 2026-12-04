# destaque-rules

Carrega as regras da destaque-dev para agentes de código em toda sessão do Claude Code aberta
num repositório da destaque-dev.

Um hook `SessionStart` (`hooks/org-rules.sh`) imprime o `AGENTS.md` deste plugin como contexto da
sessão quando o projeto tem um remote do GitHub em `destaque-dev/`. No próprio repositório
`.agents` ele não imprime nada, porque o `AGENTS.md` da raiz já são essas regras. Quando o arquivo
do plugin não traz as regras, o hook avisa que elas não foram carregadas.
