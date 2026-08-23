#!/usr/bin/env bash
# Install the GTM Brain skills into any project or user profile, and wire them into
# whichever agent you run.
#
#   curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash
#
# Flags (pass after `bash -s --`):
#
#   Where the skill files go
#     --project        ./.claude/skills            this project only (default)
#     --user           ~/.claude/skills            every project on this machine
#     --dir <path>     an explicit directory, for example .agents/skills
#
#   Which agent to wire it into (repeatable)
#     --codex          AGENTS.md block, plus ~/.codex/prompts/gtm-brain.md
#     --agents         AGENTS.md block only (Codex, Zed, opencode, Jules, Cursor)
#     --cursor         .cursor/rules/go-to-market-brain.mdc
#     --windsurf       .windsurf/rules/go-to-market-brain.md
#     --copilot        .github/copilot-instructions.md block
#     --gemini         GEMINI.md block
#     --all            every adapter above
#     --bundle         gtm-brain.bundle.md, one file to paste into a chat model
#
#   Other
#     --dry-run        list every path that would be written, write nothing
#     --help
#
# Claude Code needs no adapter. It finds skills in .claude/skills by itself.
# Full per-tool recipes, including Grok, custom GPTs, and your own framework:
#   https://github.com/alielshenawy1/Ali-GTM-Brain-Skill/blob/main/PORTING.md
#
# Works without git. Needs curl and tar. Set GTM_BRAIN_SRC=/path/to/checkout to
# install from a local clone instead of downloading.

set -euo pipefail

REPO="alielshenawy1/Ali-GTM-Brain-Skill"
BRANCH="main"
PRIMARY="go-to-market-brain"
SCOPE="project"
DEST=""
DRY="no"
BUNDLE="no"
ADAPTERS=""
MARK_BEGIN="<!-- gtm-brain:begin -->"

usage() {
  cat <<'USAGE'
Install the GTM Brain skills, and wire them into whichever agent you run.

Where the skill files go
  --project        ./.claude/skills            this project only (default)
  --user           ~/.claude/skills            every project on this machine
  --dir <path>     an explicit directory, for example .agents/skills

Which agent to wire it into (repeatable)
  --codex          AGENTS.md block, plus ~/.codex/prompts/gtm-brain.md
  --agents         AGENTS.md block only (Codex, Zed, opencode, Jules, Cursor)
  --cursor         .cursor/rules/go-to-market-brain.mdc
  --windsurf       .windsurf/rules/go-to-market-brain.md
  --copilot        .github/copilot-instructions.md block
  --gemini         GEMINI.md block
  --all            every adapter above
  --bundle         gtm-brain.bundle.md, one file to paste into a chat model

Other
  --dry-run        list every path that would be written, write nothing
  --help

Claude Code needs no adapter. It finds skills in .claude/skills by itself.
Recipes for Grok, custom GPTs, agent frameworks, and everything else:
  https://github.com/alielshenawy1/Ali-GTM-Brain-Skill/blob/main/PORTING.md
USAGE
  exit "${1:-0}"
}

want() { case " $ADAPTERS " in *" $1 "*) return 0 ;; *) return 1 ;; esac; }
pick() { want "$1" || ADAPTERS="$ADAPTERS $1"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --user)      SCOPE="user" ;;
    --project)   SCOPE="project" ;;
    --dir)       shift; [ $# -gt 0 ] || { echo "--dir needs a path" >&2; exit 2; }; DEST="$1" ;;
    --dir=*)     DEST="${1#--dir=}" ;;
    --codex)     pick codex; pick agents ;;
    --agents)    pick agents ;;
    --cursor)    pick cursor ;;
    --windsurf)  pick windsurf ;;
    --copilot)   pick copilot ;;
    --gemini)    pick gemini ;;
    --all)       for a in codex agents cursor windsurf copilot gemini; do pick "$a"; done ;;
    --bundle)    BUNDLE="yes" ;;
    --dry-run)   DRY="yes" ;;
    -h|--help)   usage 0 ;;
    *) echo "unknown flag: $1" >&2; echo "try --help" >&2; exit 2 ;;
  esac
  shift
done

if [ -z "$DEST" ]; then
  if [ "$SCOPE" = "user" ]; then DEST="$HOME/.claude/skills"; else DEST="$(pwd)/.claude/skills"; fi
fi
case "$DEST" in /*) ;; *) DEST="$(pwd)/$DEST" ;; esac

# Pointer files read better, and survive being moved between machines, when the path
# they name is relative to the project they sit in.
case "$DEST" in
  "$(pwd)"/*) SKILLS_REF="${DEST#"$(pwd)"/}" ;;
  *)          SKILLS_REF="$DEST" ;;
esac
SKILL_REF="$SKILLS_REF/$PRIMARY"

CODEX_PROMPT="$HOME/.codex/prompts/gtm-brain.md"
if [ "$SCOPE" = "user" ]; then AGENTS_FILE="$HOME/.codex/AGENTS.md"; else AGENTS_FILE="$(pwd)/AGENTS.md"; fi
if [ "$SCOPE" = "user" ]; then GEMINI_FILE="$HOME/.gemini/GEMINI.md"; else GEMINI_FILE="$(pwd)/GEMINI.md"; fi
CURSOR_FILE="$(pwd)/.cursor/rules/$PRIMARY.mdc"
WINDSURF_FILE="$(pwd)/.windsurf/rules/$PRIMARY.md"
COPILOT_FILE="$(pwd)/.github/copilot-instructions.md"
BUNDLE_FILE="$(pwd)/gtm-brain.bundle.md"

# The Codex prompts directory is outside the project, so only write there when the user
# asked for a machine-wide install or Codex is already set up on this machine.
write_codex_prompt="no"
if want codex && { [ "$SCOPE" = "user" ] || [ -d "$HOME/.codex" ]; }; then write_codex_prompt="yes"; fi

if [ "$DRY" = "yes" ]; then
  echo "Dry run. Nothing will be written."
  echo
  echo "  skills          $DEST/$PRIMARY"
  echo "                  $DEST/gtm-slop-filter"
  want agents    && echo "  AGENTS.md       $AGENTS_FILE (marked block)"
  [ "$write_codex_prompt" = "yes" ] && echo "  codex prompt    $CODEX_PROMPT"
  want codex && [ "$write_codex_prompt" = "no" ] && echo "  codex prompt    skipped, no ~/.codex on this machine"
  want cursor    && echo "  cursor rule     $CURSOR_FILE"
  want windsurf  && echo "  windsurf rule   $WINDSURF_FILE"
  want copilot   && echo "  copilot         $COPILOT_FILE (marked block)"
  want gemini    && echo "  gemini          $GEMINI_FILE (marked block)"
  [ "$BUNDLE" = "yes" ] && echo "  bundle          $BUNDLE_FILE"
  [ -z "$ADAPTERS" ] && [ "$BUNDLE" = "no" ] && echo "  (no adapters selected, Claude Code needs none)"
  exit 0
fi

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v tar  >/dev/null || { echo "tar is required" >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -n "${GTM_BRAIN_SRC:-}" ]; then
  echo "Using local source ${GTM_BRAIN_SRC} ..."
  cp -R "${GTM_BRAIN_SRC%/}/." "$TMP/"
else
  echo "Fetching $REPO@$BRANCH ..."
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH" \
    | tar -xz --strip-components=1 -C "$TMP"
fi

[ -d "$TMP/skills/$PRIMARY" ] || { echo "skill not found in archive" >&2; exit 1; }

mkdir -p "$DEST"
for src in "$TMP/skills/"*/; do
  name="$(basename "$src")"
  rm -rf "${DEST:?}/$name"
  cp -R "$src" "$DEST/$name"
  chmod +x "$DEST/$name/scripts/"*.py 2>/dev/null || true
  echo "Installed $name to $DEST/$name"
done

TEMPLATES="$DEST/$PRIMARY/adapters/skill"

render() {  # render <template-name>, path tokens substituted, to stdout
  if [ ! -f "$TEMPLATES/$1" ]; then
    echo "adapter template missing: $TEMPLATES/$1" >&2
    return 1
  fi
  # {{SKILL_ABS}} is for files that live outside the project, such as the Codex prompt
  # directory, where a project-relative path would resolve against the wrong root.
  sed -e "s|{{SKILL_PATH}}|$SKILL_REF|g" \
      -e "s|{{SKILLS_DIR}}|$SKILLS_REF|g" \
      -e "s|{{SKILL_ABS}}|$DEST/$PRIMARY|g" "$TEMPLATES/$1"
}

write_file() {  # write_file <template> <destination>
  mkdir -p "$(dirname "$2")"
  render "$1" > "$2"
  echo "Wrote $2"
}

write_block() {  # write_block <template> <destination>, replacing any block already there
  local dest="$2" tmp
  mkdir -p "$(dirname "$dest")"
  tmp="$(mktemp)"
  if [ -f "$dest" ]; then
    # Drop a previous block, markers included, so re-running never stacks copies.
    awk '/<!-- gtm-brain:begin -->/{skip=1} !skip{print} /<!-- gtm-brain:end -->/{skip=0}' "$dest" \
      | awk '{ if ($0 ~ /^[[:space:]]*$/) { blank++ } else { while (blank-- > 0) print ""; blank=0; print } }' \
      > "$tmp"
    [ -s "$tmp" ] && printf '\n' >> "$tmp"
  fi
  render "$1" >> "$tmp"
  mv "$tmp" "$dest"
  chmod 644 "$dest"
  if grep -q "$MARK_BEGIN" "$dest"; then echo "Wrote $dest (marked block)"; fi
}

want agents   && write_block AGENTS.block.md "$AGENTS_FILE"
want cursor   && write_file  cursor.mdc "$CURSOR_FILE"
want windsurf && write_file  windsurf.md "$WINDSURF_FILE"
want copilot  && write_block copilot-instructions.block.md "$COPILOT_FILE"
want gemini   && write_block GEMINI.block.md "$GEMINI_FILE"
[ "$write_codex_prompt" = "yes" ] && write_file codex-prompt.md "$CODEX_PROMPT"

if want codex && [ "$write_codex_prompt" = "no" ]; then
  echo "Skipped $CODEX_PROMPT, no ~/.codex on this machine. Re-run with --user once Codex is installed."
fi

if [ "$BUNDLE" = "yes" ]; then
  if command -v python3 >/dev/null; then
    python3 "$DEST/$PRIMARY/scripts/bundle_skill.py" --mode compact --out "$BUNDLE_FILE" 2>/dev/null \
      && echo "Wrote $BUNDLE_FILE"
  else
    {
      echo "# GTM Brain, single-file bundle"
      echo
      echo "Each section below was a separate file. Read the procedure first, then only the"
      echo "section it points you at."
      echo
      for f in "$DEST/$PRIMARY/SKILL.md" "$DEST/$PRIMARY/reference/"*.md \
               "$DEST/$PRIMARY/adapters/skill/system-prompt.md"; do
        [ -f "$f" ] || continue
        echo; echo "---"; echo; echo "## ${f#"$DEST/$PRIMARY/"}"; echo; cat "$f"
      done
    } > "$BUNDLE_FILE"
    echo "Wrote $BUNDLE_FILE (python3 not found, used the plain concatenation)"
  fi
fi

echo
echo "Next: start a new session so the files are picked up, then either"
echo
if want codex; then
  echo "  /gtm-brain            in Codex, if your version reads ~/.codex/prompts"
fi
echo "  /go-to-market-brain   in Claude Code"
echo
echo "or just describe the job, for example"
echo
echo "  Build a Go-to-Market Brain from ./dashboards"
echo "  Log this in the signal log: [paste a call note]. Does it change our positioning?"
if [ "$BUNDLE" = "yes" ]; then
  echo
  echo "For a chat model with no file access, paste $BUNDLE_FILE into the conversation,"
  echo "or into the custom instructions field if the interface has one."
fi
if [ -z "$ADAPTERS" ] && [ "$BUNDLE" = "no" ]; then
  echo
  echo "Not using Claude Code? Wire it into your agent with --codex, --cursor, --windsurf,"
  echo "--copilot, --gemini, --agents, or --bundle. Recipes for every other tool:"
  echo "  https://github.com/$REPO/blob/main/PORTING.md"
fi
