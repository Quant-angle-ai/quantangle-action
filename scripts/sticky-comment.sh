#!/usr/bin/env bash
# Create or update the single "quantangle-architecture-diff" comment on a pull request (needs GH_TOKEN, REPO, PR).
set -euo pipefail
body_file="$1"
marker='<!-- quantangle-architecture-diff -->'
id=$(gh api --paginate "repos/$REPO/issues/$PR/comments?per_page=100" --jq ".[] | select(.body | contains(\"$marker\")) | .id" | head -n1 || true)
if [ -n "$id" ]; then
  gh api -X PATCH "repos/$REPO/issues/comments/$id" -F "body=@$body_file" >/dev/null
  echo "Updated comment $id"
else
  gh api -X POST "repos/$REPO/issues/$PR/comments" -F "body=@$body_file" >/dev/null
  echo "Posted comment"
fi
