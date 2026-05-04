#!/usr/bin/env bash

headers=(
"strict-transport-security"
"x-frame-options"
"content-security-policy"
"x-content-type-options"
"permissions-policy"
"referrer-policy"
)

while read url; do
  echo "=== $url ==="

  response=$(curl -s -I "$url")

  for h in "${headers[@]}"; do
    if echo "$response" | grep -iq "$h"; then
      echo "[✔] $h present"
    else
      echo "[✘] $h missing"
    fi
  done

  echo ""
done < "$1"
