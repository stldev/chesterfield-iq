#!/usr/bin/env bash
set -euo pipefail

ROBOTS_FILE="src/robots.txt"
if [[ ! -f "$ROBOTS_FILE" ]]; then
  echo "::error::Missing $ROBOTS_FILE"
  exit 1
fi

require_rule() {
  local agent="$1"
  local directive="$2"
  if ! grep -A1 -F "User-agent: $agent" "$ROBOTS_FILE" | grep -q -F "$directive"; then
    echo "::error::Expected '$directive' directly under User-agent: $agent in $ROBOTS_FILE"
    exit 1
  fi
}

require_rule "OAI-SearchBot" "Allow: /"
require_rule "GPTBot" "Disallow: /"
require_rule "*" "Allow: /"

if ! grep -q -F "Sitemap: https://chesterfieldiq.com/sitemap.xml" "$ROBOTS_FILE"; then
  echo "::error::Canonical sitemap declaration is missing."
  exit 1
fi

echo "AI/search crawler policy checks passed."
