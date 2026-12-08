#!/bin/sh
# Prints the engineering standards as context for the hook event named in $1.
# TODO(standards-inline): delete this hook and hooks/hooks.json once cruiso,
# keelboard, keelson and innovestrum-infrastructure carry the standards in their
# own AGENTS.md (skills/create-a-repo). Until then it keeps them covered.
# JSON, not plain stdout: Claude Code drops plain stdout on SubagentStart,
# and a raw tab or CR would make the JSON unparseable, which drops it silently.
export LC_ALL=C
root=${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}

printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"' "$1"
tr -d '\r' <"$root/skills/create-a-repo/standards.md" | tr '\t' ' ' |
  sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' |
  awk '{ printf "%s\\n", $0 }'
printf '"}}\n'
