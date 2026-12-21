#!/bin/sh
# Convert one slide image with the REST API and download the .pptx.
# Usage: LAYERUNDO_KEY=lu_live_… ./curl.sh slide.png
set -eu
: "${LAYERUNDO_KEY:?set LAYERUNDO_KEY=lu_live_…}"
api=https://layerundo.com/api/v1
auth="Authorization: Bearer $LAYERUNDO_KEY"
first() { grep -o "\"$1\":\"[^\"]*\"" | head -1 | cut -d'"' -f4; }

id=$(curl -sf -X POST "$api/conversions" -H "$auth" -F file=@"${1:-slide.png}" | first id)
while :; do
  status=$(curl -sf "$api/conversions/$id" -H "$auth" | first status)
  case "$status" in done|failed|expired) break ;; esac
  sleep 3
done
[ "$status" = done ] || { echo "conversion $id: $status" >&2; exit 1; }
curl -sfL -o slides.pptx "$api/conversions/$id/download" -H "$auth"
echo "saved slides.pptx"
