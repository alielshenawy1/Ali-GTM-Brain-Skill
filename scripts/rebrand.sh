#!/usr/bin/env bash
# Point every link in this repo at a new home, in one command.
#
# Run it after renaming the repo on GitHub, after moving it to an org, or after
# pointing a custom domain at GitHub Pages. It rewrites the repo slug everywhere,
# writes docs/CNAME when a domain is given, and regenerates the QR code and the
# share cards so the printed link matches the live one.
#
#   scripts/rebrand.sh <owner>/<repo> [custom-domain]
#
#   scripts/rebrand.sh alielshenawy1/gtm-brain
#   scripts/rebrand.sh alielshenawy1/gtm-brain gtmbrain.com
#
# Review the diff before committing. Nothing is pushed.

set -euo pipefail
cd "$(dirname "$0")/.."

# Read the current slug out of the homepage URL, so the script stays correct
# after it has been run once.
OLD_SLUG="$(grep -oE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' .claude-plugin/plugin.json \
             | head -1 | sed 's#^github\.com/##' || true)"
OLD_SLUG="${OLD_SLUG:-alielshenawy1/Ali-GTM-Brain-Skill}"

NEW_SLUG="${1:-}"
DOMAIN="${2:-}"

if [ -z "$NEW_SLUG" ] || [ "${NEW_SLUG#*/}" = "$NEW_SLUG" ]; then
  echo "usage: scripts/rebrand.sh <owner>/<repo> [custom-domain]" >&2
  echo "current slug: $OLD_SLUG" >&2
  exit 2
fi

echo "slug:   $OLD_SLUG  ->  $NEW_SLUG"
[ -n "$DOMAIN" ] && echo "domain: $DOMAIN"

FILES=$(git ls-files -- '*.md' '*.mdc' '*.txt' '*.html' '*.json' '*.sh' '*.py' | grep -v '^scripts/rebrand.sh$' || true)

for f in $FILES; do
  # BSD and GNU sed disagree about -i, so write through a temp file
  sed "s|$OLD_SLUG|$NEW_SLUG|g" "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done
echo "rewrote slug in $(echo "$FILES" | wc -w | tr -d ' ') files"

if [ -n "$DOMAIN" ]; then
  printf '%s\n' "$DOMAIN" > docs/CNAME
  echo "wrote docs/CNAME"
  LINK="https://$DOMAIN"
  SHOWN="$DOMAIN"
else
  LINK="https://github.com/$NEW_SLUG"
  SHOWN="github.com/$NEW_SLUG"
fi

if python3 -c "import segno" 2>/dev/null; then
  python3 docs/brand/make-qr.py "$LINK"
  python3 docs/brand/make-cards.py "$LINK" "$SHOWN"
else
  echo "segno not installed, skipping QR and cards. pip install segno, then:" >&2
  echo "  python3 docs/brand/make-qr.py '$LINK'" >&2
  echo "  python3 docs/brand/make-cards.py '$LINK' '$SHOWN'" >&2
fi

echo
echo "Done. Review with: git diff --stat"
[ -n "$DOMAIN" ] && cat <<NOTE

One more step for the domain. At your DNS provider, for $DOMAIN:
  A     @   185.199.108.153
  A     @   185.199.109.153
  A     @   185.199.110.153
  A     @   185.199.111.153
  CNAME www ${NEW_SLUG%%/*}.github.io

Then GitHub: Settings -> Pages -> Custom domain -> $DOMAIN -> Enforce HTTPS.
NOTE
exit 0
