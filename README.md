# .agents

Configurações globais da destaque-dev para agentes de código.

- `AGENTS.md`: as regras globais da destaque-dev para agentes de código.

## Plugins (`.claude-plugin`)

A pasta `.claude-plugin` faz deste repositório o marketplace de plugins do Claude Code da
organização. O `marketplace.json` dela lista os plugins e a pasta de cada um, dentro de
`plugins/`. O claude.ai sincroniza o marketplace a partir do branch padrão: o que chega a ele
chega a todos os membros.

Cada plugin explica o que faz no `README.md` da própria pasta.

## Mudar as regras

Edite o `AGENTS.md` da raiz e aumente o `version` em
`plugins/destaque-rules/.claude-plugin/plugin.json` no mesmo pull request. Mantenha o arquivo
dentro do tamanho que `plugins/destaque-rules/hooks/org-rules.sh` imprime por inteiro.
