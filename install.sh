#!/bin/sh
# Links this kit into ~/.claude. Safe to run again. A real file in the way is renamed, never deleted.
set -eu
kit=$(cd "$(dirname "$0")" && pwd)
dest="$HOME/.claude"
mkdir -p "$dest/hooks" "$dest/skills"

link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    backup="$2.backup-$(date +%Y%m%d%H%M%S)"
    mv "$2" "$backup"
    echo "kept old copy: $backup"
  fi
  ln -sfn "$1" "$2"
  echo "linked: $2"
}

link "$kit/CLAUDE.md" "$dest/CLAUDE.md"
link "$kit/hooks/notify.sh" "$dest/hooks/notify.sh"
link "$kit/hooks/Claude Pop-ups.app" "$dest/hooks/Claude Pop-ups.app"
for skill in "$kit"/skills/*/; do
  [ -f "$skill/SKILL.md" ] || [ -f "$skill/.claude-plugin/plugin.json" ] || continue
  link "${skill%/}" "$dest/skills/$(basename "$skill")"
done
