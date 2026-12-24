#!/usr/bin/env bash
# Clones the design-skill repos the council members argue from into
# design/council/vendor/<folder>/. Run from the project root. Safe to run
# again: existing folders are left alone.
set -uo pipefail
DEST="design/council/vendor"
mkdir -p "$DEST"
fetch() {  # fetch <folder> <repo url>
  if [[ -d "$DEST/$1" ]]; then echo "have   $1"; return; fi
  git clone -q --depth 1 "$2" "$DEST/$1" && echo "cloned $1" || echo "FAILED $1 ($2)"
}
fetch emilkowalski    https://github.com/emilkowalski/skills           # Nils
fetch conardli-garden https://github.com/ConardLi/garden-skills        # Wren
fetch elaya           https://github.com/elayadesign/ai-design-skills  # Sol
fetch mengto          https://github.com/MengTo/Skills                 # Ravi
fetch jakubkrehel     https://github.com/jakubkrehel/skills            # Plumb
fetch tastemaker      https://github.com/codeswithroh/tastemaker       # Indigo
fetch owl-listener    https://github.com/Owl-Listener/designer-skills  # Fovea
grep -qsx "design/council/vendor/" .gitignore || echo "design/council/vendor/" >> .gitignore
