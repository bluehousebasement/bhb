#!/usr/bin/env bash
# upload_session.sh: upload one studio session as one Internet Archive item.
# One-time setup:  pip install internetarchive && ia configure
# Usage:           ./upload_session.sh <identifier> <folder> "<title>"
# The identifier becomes part of the URL and can't be renamed later, so choose it carefully
# (letters, numbers, dashes; e.g. basement-sessions-2026-12-05-example-artist).
set -euo pipefail   # stop on any error, unset variable, or failed pipe

[ "$#" -eq 3 ] || { echo "Usage: $0 <identifier> <folder> \"<title>\""; exit 1; }
ID="$1"; DIR="$2"; TITLE="$3"
[ -d "$DIR" ] || { echo "Folder not found: $DIR"; exit 1; }

# --checksum: compares MD5 hashes of local files with the server's copies and skips matches,
#   so re-running after a dropped connection only sends what is missing (cheap resume).
# --retries:  retries transient server errors automatically.
ia upload "$ID" "$DIR"/* \
  --metadata="mediatype:audio" \
  --metadata="title:$TITLE" \
  --metadata="creator:Your Studio Name" \
  --checksum \
  --retries=5

# Archive processing (making streaming versions) can take a while after upload finishes.
echo
echo "Uploaded. Paste this into the session's front matter:"
echo "ia: \"$ID\""

