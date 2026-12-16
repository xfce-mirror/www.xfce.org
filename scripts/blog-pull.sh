#!/bin/bash
# Pull the blog feed the homepage is built from and commit it when it changed

set -euo pipefail

FEED=assets/blogfeed.xml

curl -sf "https://blog.xfce.org/feed/" -o "$FEED"

if git diff --quiet -- "$FEED"; then
  echo "No blog changes"
  exit 0
fi

git -c user.name="Blog Bot" -c user.email="noreply@xfce.org" \
  commit --quiet -m "Blog: Update latest posts." -- "$FEED"
