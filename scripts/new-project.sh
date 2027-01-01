#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 \"Project title\" \"One-line description\"" >&2
  exit 1
fi

TITLE="$1"
DESCRIPTION="$2"
FILE="site/index.html"

if [ ! -f "$FILE" ]; then
  echo "Error: $FILE not found. Run this from the root of the repo." >&2
  exit 1
fi

CARD="        <article class=\"card\">\n          <h3>${TITLE}</h3>\n          <p>${DESCRIPTION}</p>\n        </article>"

sed -i "/PROJECTS:END/i\\
        <article class=\"card\">\\
          <h3>${TITLE}</h3>\\
          <p>${DESCRIPTION}</p>\\
        </article>" "$FILE"

echo "Added project: ${TITLE}"