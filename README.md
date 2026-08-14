# Go-to-Market Brain

A Claude skill that turns any go-to-market into a governed context repository: one place holding the strategy, the rules about what may be said, the templates that produce the work, and a loop that keeps all of it current as the market talks back.

Reverse engineered from a working B2B SaaS GTM repository built out of nine strategy dashboards, then generalized so it runs on any go-to-market, in any category, whatever the source material looks like.

## Install

### Claude Code, as a plugin (recommended)

```
/plugin marketplace add alielshenawy1/Ali-GTM-Brain-Skill
/plugin install go-to-market-brain@gtm-brain
```

Two commands, once. It is then available in every project on that machine, and updates with `/plugin update go-to-market-brain`.

### Anywhere else, one command

Drops the skill into the current project. Works in locked-down environments, including Claude Code on the web, where `raw.githubusercontent.com` is often blocked by network policy.

```bash
mkdir -p .claude/skills && curl -fsSL https://codeload.github.com/alielshenawy1/Ali-GTM-Brain-Skill/tar.gz/refs/heads/main | tar -xz -C .claude/skills --strip-components=2 --wildcards '*/skills/go-to-market-brain/*'
```

For `~/.claude/skills` instead, swap both paths:

```bash
mkdir -p ~/.claude/skills && curl -fsSL https://codeload.github.com/alielshenawy1/Ali-GTM-Brain-Skill/tar.gz/refs/heads/main | tar -xz -C ~/.claude/skills --strip-components=2 --wildcards '*/skills/go-to-market-brain/*'
```

### The installer, where raw.githubusercontent.com is reachable

Same result, plus `--user` and `--cursor` handling. Use it on a normal machine or a Cursor terminal.

```bash
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash            # this project
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash -s -- --user
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash -s -- --cursor
```

Or with git, which works anywhere GitHub itself is reachable:

```bash
git clone --depth 1 https://github.com/alielshenawy1/Ali-GTM-Brain-Skill /tmp/gtmb \
  && mkdir -p .claude/skills && cp -R /tmp/gtmb/skills/go-to-market-brain .claude/skills/ && rm -rf /tmp/gtmb
```

Start a new session afterwards. Skills are discovered at startup.

### Cursor and other agents

Run the installer with `--cursor`. It writes `.cursor/rules/go-to-market-brain.mdc` pointing at the installed `SKILL.md`. For any other agent that reads a project instruction file, add one line to it: *"For go-to-market work, read `.claude/skills/go-to-market-brain/SKILL.md` first."* The skill is plain Markdown, so nothing about it is Claude-specific except where it happens to be filed.

## Invoke

```
/go-to-market-brain
```

Or just describe the job. The skill triggers on the real phrasings:

- `Build a Go-to-Market Brain from ./dashboards`
- `Log this in the signal log: [paste a call note]. Does it change our positioning?`
- `Take this quarter's snapshot from these numbers`
- `Audit this brain`

## What it does

**BUILD.** Point it at a folder of GTM material: dashboards, decks, positioning docs, ICP research, competitive analysis, value proposition frameworks, journey maps, a campaign plan, a product spec. It extracts everything, interviews you once for what is missing, then builds the repository: a distilled master context, a control layer of ledgers governing what may be claimed, a reference layer, templates and examples per channel, a prompt library, and the state layer that makes it compound.

**UPDATE.** Feed it a call note, an objection, a churn reason, a competitor move, a shipped feature, or a metrics snapshot. It captures the raw signal, triages it against corroboration thresholds, and either routes it to a ledger with a dated decision, patches the copy layer, or records that it changes nothing. All three are real outcomes.

**OPERATE.** Produce, check, and ship assets against a built brain, audience picked first, ledgers loaded, QA gate run before anything comes back.

## Why a brain and not a folder of documents

Four things a document folder cannot do:

- **It refuses.** The claim ledger and the status ledger load on every task, so an agent will not describe an unshipped capability as live, will not invent a metric, and will not write for a channel the strategy excludes.
- **It stays consistent.** Every asset inherits the same positioning, vocabulary, and voice, whoever or whatever produced it.
- **It remembers.** Decisions carry their date and their reasoning, so settled strategy stops being reopened.
- **It compounds.** Every signal from the market either sharpens a ledger or is recorded as leaving it unchanged. The ledgers are load-bearing, so one amendment improves every asset produced from that point on, by every operator and every agent, without anyone being told.

## What a built brain looks like

```
<project>-gtm/
  CLAUDE.md  AGENTS.md  llms.txt  README.md    routers, always loaded
  context/                                     the distilled source of truth
  rules/                                       writing, do-not-say, status, glossary
  reference/                                   one file per source, plus battlecards,
                                               objection handling, channel engine
  templates/  examples/  pages/  prompts/      the execution layer
  ops/                                         copy bank, decisions, signal log,
                                               asset index, QA checklist, cadence
  snapshots/                                   dated state captures
```

## What is in this repo

```
skills/go-to-market-brain/
  SKILL.md                   the procedure: route, build in nine phases, invariants
  reference/
    blueprint.md             file map, purposes, load policy, size budgets
    extraction.md            reading sources, the mapping table, the gap interview
    ledgers.md               deriving glossary, status, claim, writing, QA layers
    compounding.md           signal intake, triage, routing, snapshots, cadence
    operating.md             producing work against a built brain
    worked-example.md        a real instance end to end, anonymized
  assets/                    skeletons to copy and rewrite per project
  scripts/
    extract_sources.py       XLSX, DOCX, PPTX, PDF, CSV to Markdown, plus a manifest
    audit_brain.py           lints a built brain: structure, links, budgets, rules,
                             placeholders, ledger staleness, open downstream debt
```

## Scripts

```bash
# extract whatever source material exists
python3 skills/go-to-market-brain/scripts/extract_sources.py ./dashboards ./sources/extracted

# lint a built brain
python3 skills/go-to-market-brain/scripts/audit_brain.py ./acme-gtm
```

`extract_sources.py` wants `openpyxl python-docx python-pptx pypdf`, installed only for the formats you actually have. `audit_brain.py` has no dependencies.

Run the audit on a schedule. It catches the two failures that quietly break a brain: a ledger nobody has reviewed in months, and copy that drifted ahead of the rules meant to govern it.

## One caution

Templates are starting points, never final output. A brain that reads like a filled-in template is a brain nobody trusts, and an untrusted brain gets bypassed. Rewrite every line in the project's own vocabulary, and delete every section the project does not need.

## License

MIT
