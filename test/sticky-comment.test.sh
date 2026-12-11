#!/usr/bin/env bash
# Stubs `gh` to check the script updates an existing marker comment and creates one otherwise.
set -euo pipefail
d=$(mktemp -d); trap 'rm -rf "$d"' EXIT
mkdir "$d/bin"
cat > "$d/bin/gh" <<'STUB'
#!/usr/bin/env bash
echo "$*" >> "$STUB_LOG"
if [[ "$*" == *"--paginate"* ]]; then printf '%s' "${STUB_EXISTING:-}"; fi
STUB
chmod +x "$d/bin/gh"
echo "<!-- quantangle-architecture-diff -->hi" > "$d/body.md"
export PATH="$d/bin:$PATH" REPO=o/r PR=7 STUB_LOG="$d/log"
STUB_EXISTING="" bash "$(dirname "$0")/../scripts/sticky-comment.sh" "$d/body.md" | grep -q "Posted comment"
grep -q "POST repos/o/r/issues/7/comments" "$d/log"
: > "$d/log"
STUB_EXISTING="4242" bash "$(dirname "$0")/../scripts/sticky-comment.sh" "$d/body.md" | grep -q "Updated comment 4242"
grep -q "PATCH repos/o/r/issues/comments/4242" "$d/log"
echo "ok"
