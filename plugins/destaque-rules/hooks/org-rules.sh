#!/usr/bin/env bash
# Prints the plugin's AGENTS.md as session context when the project is a destaque-dev repository.
remotes=$(git -C "${CLAUDE_PROJECT_DIR:-.}" remote -v 2>/dev/null)
echo "$remotes" | grep -qi 'github\.com[:/]destaque-dev/' || exit 0
# Skips the .agents repository, whose own root AGENTS.md is these rules.
echo "$remotes" | grep -qiE 'github\.com[:/]destaque-dev/\.agents(\.git)?[[:space:]]' && exit 0

rules="${CLAUDE_PLUGIN_ROOT}/AGENTS.md"
# AGENTS.md is a symbolic link: without symlink support it is a text file holding the target path.
if [ ! -f "$rules" ] || [ "$(head -c 2 "$rules")" != "# " ]; then
  echo "The destaque-dev rules for coding agents are missing: $rules is not the rules file."
  echo "Before editing anything, tell the developer that the organization rules are not loaded."
elif [ "$(wc -c < "$rules")" -gt 9500 ]; then
  # Points to the file instead: hook output this long reaches the model only as a short preview.
  echo "Read $rules in full before editing anything: it holds the destaque-dev rules for this repository."
else
  echo "destaque-dev rules for coding agents, which apply to this repository:"
  echo
  cat "$rules"
fi
