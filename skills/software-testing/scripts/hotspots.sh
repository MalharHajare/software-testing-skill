#!/usr/bin/env bash
# hotspots.sh: find defect-cluster candidates (Pareto 80/20 principle).
# Ranks source files by git churn (number of commits touching them), size (lines),
# and how many "fix"/"bug" commits touched them. Read-only: changes nothing.
#
# Usage: bash hotspots.sh [repo-dir] [top-N]
set -euo pipefail

REPO="${1:-.}"
TOP="${2:-15}"
cd "$REPO"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Not a git repository: falling back to largest source files (no churn data)."
  find . -type f \( -name '*.py' -o -name '*.js' -o -name '*.ts' -o -name '*.tsx' -o -name '*.jsx' \
    -o -name '*.go' -o -name '*.rs' -o -name '*.java' -o -name '*.kt' -o -name '*.swift' -o -name '*.c' \
    -o -name '*.cpp' -o -name '*.cs' -o -name '*.rb' -o -name '*.php' \) \
    -not -path '*/node_modules/*' -not -path '*/.venv/*' -not -path '*/venv/*' -not -path '*/dist/*' \
    -not -path '*/build/*' -not -path '*/.git/*' -print0 \
    | xargs -0 wc -l 2>/dev/null | grep -v ' total$' | sort -rn | head -n "$TOP"
  exit 0
fi

SRC_RE='\.(py|js|ts|tsx|jsx|go|rs|java|kt|swift|c|cc|cpp|h|hpp|cs|rb|php|scala|dart|vue|svelte)$'
EXCL_RE='(^|/)(node_modules|vendor|dist|build|\.venv|venv|third_party)/|(test|spec)s?[/_.]|_test\.|\.test\.|\.spec\.'

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

git log --pretty=format: --name-only | grep -E "$SRC_RE" | grep -Ev "$EXCL_RE" \
  | sort | uniq -c | awk '{print $2"\t"$1}' > "$tmp/churn"
git log -i -E --grep='fix|bug|hotfix|patch|regress' --pretty=format: --name-only \
  | grep -E "$SRC_RE" | grep -Ev "$EXCL_RE" | sort | uniq -c | awk '{print $2"\t"$1}' > "$tmp/fixes"

printf "%-60s %7s %7s %7s %9s\n" "FILE" "COMMITS" "FIXES" "LINES" "SCORE"
while IFS=$'\t' read -r file commits; do
  [ -f "$file" ] || continue
  lines=$(wc -l < "$file" | tr -d ' ')
  fixes=$(awk -F'\t' -v f="$file" '$1==f{print $2}' "$tmp/fixes")
  fixes=${fixes:-0}
  # score: churn x size, with bug-fix history weighted x3
  score=$(( (commits + 3 * fixes) * (lines / 50 + 1) ))
  printf "%s\t%s\t%s\t%s\t%s\n" "$file" "$commits" "$fixes" "$lines" "$score"
done < "$tmp/churn" | sort -t$'\t' -k5 -rn | head -n "$TOP" \
  | awk -F'\t' '{printf "%-60s %7s %7s %7s %9s\n", $1, $2, $3, $4, $5}'

echo
echo "Higher SCORE = more likely defect cluster. Test these files deepest."
