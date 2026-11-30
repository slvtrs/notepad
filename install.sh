#!/usr/bin/env bash
# Adds notepad aliases to ~/.zshrc. Safe to run more than once.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
FILE="$DIR/notepad.html"
RC="${ZDOTDIR:-$HOME}/.zshrc"
MARK="# >>> notepad aliases >>>"
END="# <<< notepad aliases <<<"

touch "$RC"
if grep -qF "$MARK" "$RC"; then
  # Replace the existing block so a moved checkout gets the right path
  tmp="$(mktemp)"
  awk -v m="$MARK" -v e="$END" '$0==m{skip=1} !skip{print} $0==e{skip=0}' "$RC" > "$tmp"
  cat "$tmp" > "$RC"
  rm -f "$tmp"
fi

cat >> "$RC" <<EOF
$MARK
alias notepad="cmux browser open 'file://$FILE'"
alias sublnotepad="subl '$FILE'"
alias chromenotepad="'$DIR/open-in-browser.sh'"
alias webnotepad="'$DIR/open-in-browser.sh'"
$END
EOF

echo "Added notepad aliases to $RC. Run: source $RC"
