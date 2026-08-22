#!/usr/bin/env bash
# Install the GTM Brain skills into any project or user profile.
#
#   curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash
#
# Flags (pass after `bash -s --`):
#   --user     install to ~/.claude/skills   (every project on this machine)
#   --project  install to ./.claude/skills   (this project only, default)
#   --cursor   also write .cursor/rules/go-to-market-brain.mdc
#
# Works without git. Needs curl and tar.

set -euo pipefail

REPO="alielshenawy1/Ali-GTM-Brain-Skill"
BRANCH="main"
PRIMARY="go-to-market-brain"
SCOPE="project"
CURSOR="no"

for arg in "$@"; do
  case "$arg" in
    --user)    SCOPE="user" ;;
    --project) SCOPE="project" ;;
    --cursor)  CURSOR="yes" ;;
    *) echo "unknown flag: $arg" >&2; exit 2 ;;
  esac
done

if [ "$SCOPE" = "user" ]; then
  DEST="$HOME/.claude/skills"
else
  DEST="$(pwd)/.claude/skills"
fi

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v tar  >/dev/null || { echo "tar is required" >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Fetching $REPO@$BRANCH ..."
curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH" \
  | tar -xz --strip-components=1 -C "$TMP"

[ -d "$TMP/skills/$PRIMARY" ] || { echo "skill not found in archive" >&2; exit 1; }

mkdir -p "$DEST"
for src in "$TMP/skills/"*/; do
  name="$(basename "$src")"
  rm -rf "${DEST:?}/$name"
  cp -R "$src" "$DEST/$name"
  chmod +x "$DEST/$name/scripts/"*.py 2>/dev/null || true
  echo "Installed $name to $DEST/$name"
done

if [ "$CURSOR" = "yes" ]; then
  RULES="$(pwd)/.cursor/rules"
  mkdir -p "$RULES"
  REL=".claude/skills/$PRIMARY"
  [ "$SCOPE" = "user" ] && REL="$HOME/.claude/skills/$PRIMARY"
  cat > "$RULES/$PRIMARY.mdc" <<RULE
---
description: Go-to-Market Brain, build and operate a governed GTM context repository
globs:
alwaysApply: false
---

When the task involves building a go-to-market context repository, distilling GTM
dashboards or strategy documents into a repo, logging a market signal, taking a
periodic snapshot, or producing or checking customer-facing copy against a brain,
read \`$REL/SKILL.md\` first and follow its procedure.

It routes to three modes: BUILD a new brain, UPDATE one from a signal or snapshot,
or OPERATE it to produce and QA an asset. Load the reference file that SKILL.md
names for the mode you are in rather than improvising the method.
RULE
  echo "Wrote $RULES/$PRIMARY.mdc"
fi

cat <<'DONE'

Next: start a new Claude Code session, then either

  /go-to-market-brain

or just describe the job, for example

  Build a Go-to-Market Brain from ./dashboards

DONE
