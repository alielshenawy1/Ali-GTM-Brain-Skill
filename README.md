<div align="center">

<img src="docs/brand/banner.svg" alt="GTM Brain" width="100%">

<h3>Stop re-explaining your company to your AI.</h3>

<p>
GTM Brain turns your go-to-market into a governed context repository:<br>
the strategy, the rules about what may be said, the templates that produce the work,<br>
and a loop that keeps all of it current as the market talks back.
</p>

<p>
<a href="#install"><img alt="Install" src="https://img.shields.io/badge/install-2%20commands-FF5C38?style=for-the-badge&labelColor=0B0F17"></a>
<a href="LICENSE"><img alt="MIT" src="https://img.shields.io/badge/license-MIT-4ADE80?style=for-the-badge&labelColor=0B0F17"></a>
<a href="free/"><img alt="Free pack" src="https://img.shields.io/badge/free%20pack-6%20tools-38BDF8?style=for-the-badge&labelColor=0B0F17"></a>
</p>

<p>
<img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-plugin-0B0F17?style=flat-square&labelColor=0B0F17&color=1F2937">
<img alt="Cursor" src="https://img.shields.io/badge/Cursor-supported-0B0F17?style=flat-square&labelColor=0B0F17&color=1F2937">
<img alt="Any agent" src="https://img.shields.io/badge/any%20agent-plain%20markdown-0B0F17?style=flat-square&labelColor=0B0F17&color=1F2937">
<img alt="No dependencies" src="https://img.shields.io/badge/runtime%20deps-none-0B0F17?style=flat-square&labelColor=0B0F17&color=1F2937">
</p>

<p>
<b><a href="#install">Install</a></b> &nbsp;·&nbsp;
<b><a href="#what-it-does">What it does</a></b> &nbsp;·&nbsp;
<b><a href="#how-it-works">How it works</a></b> &nbsp;·&nbsp;
<b><a href="free/">Free pack</a></b> &nbsp;·&nbsp;
<b><a href="#faq">FAQ</a></b>
</p>

</div>

---

## The problem

Every AI tool you use starts from zero. You paste the same positioning into every chat, re-explain the ICP, re-describe what shipped and what did not, and then spend your afternoon deleting "seamless" and "unlock" out of the output. Worse, the AI confidently describes a feature you have not built yet, and that copy goes out.

A folder of Google Docs does not fix this, because nothing in a folder is enforced.

## The fix

A **GTM Brain** is a plain-text repository that holds one company's entire go-to-market in a form an agent loads and executes against without re-deriving anything, and that a human uses as a command center. Four things a document folder cannot do:

|  | |
|---|---|
| **It refuses** | The claim ledger and status ledger load on every task. The agent will not describe an unshipped capability as live, will not invent a metric, and will not write for a channel your strategy excludes. |
| **It stays consistent** | Every asset inherits the same positioning, vocabulary, and voice, whoever or whatever produced it. |
| **It remembers** | Decisions carry their date and their reasoning, so settled strategy stops getting reopened every quarter. |
| **It compounds** | Every call, objection, churn reason, and competitor move either sharpens a ledger or is recorded as changing nothing. One amendment improves every asset produced from that point on, by every operator and every agent, without anyone being told. |

<div align="center">
<img src="docs/brand/architecture.svg" alt="Sources are distilled into a control, reference, and execution layer over a state layer. The brain produces on-brand assets, and market signals feed back into the ledgers." width="100%">
</div>

## Install

### Claude Code, as a plugin

```
/plugin marketplace add alielshenawy1/Ali-GTM-Brain-Skill
/plugin install go-to-market-brain@gtm-brain
```

Two commands, once. Available in every project on that machine after that, and updates with `/plugin update go-to-market-brain`.

### Anywhere else, one command

Drops the skill into the current project. Works in locked-down environments, including Claude Code on the web, where `raw.githubusercontent.com` is often blocked by network policy.

```bash
mkdir -p .claude/skills && curl -fsSL https://codeload.github.com/alielshenawy1/Ali-GTM-Brain-Skill/tar.gz/refs/heads/main | tar -xz -C .claude/skills --strip-components=2 --wildcards '*/skills/*'
```

Swap both paths to `~/.claude/skills` to install it for every project on the machine.

<details>
<summary><b>Other ways to install</b></summary>

**The installer**, where `raw.githubusercontent.com` is reachable. Same result, plus `--user` and `--cursor` handling.

```bash
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash -s -- --user
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh | bash -s -- --cursor
```

**With git**, which works anywhere GitHub itself is reachable:

```bash
git clone --depth 1 https://github.com/alielshenawy1/Ali-GTM-Brain-Skill /tmp/gtmb \
  && mkdir -p .claude/skills && cp -R /tmp/gtmb/skills/* .claude/skills/ && rm -rf /tmp/gtmb
```

**Cursor.** Run the installer with `--cursor`. It writes `.cursor/rules/go-to-market-brain.mdc` pointing at the installed `SKILL.md`.

**Any other agent.** Add one line to whatever instruction file it reads: *"For go-to-market work, read `.claude/skills/go-to-market-brain/SKILL.md` first."* The skill is plain Markdown. Nothing about it is Claude-specific except where it happens to be filed.

</details>

Start a new session afterwards. Skills are discovered at startup.

## Use it

```
/go-to-market-brain
```

Or just describe the job. It triggers on the real phrasings:

```
Build a Go-to-Market Brain from ./dashboards
Log this in the signal log: [paste a call note]. Does it change our positioning?
Take this quarter's snapshot from these numbers
Audit this brain
```

## What it does

<table>
<tr><td width="33%" valign="top">

### BUILD

Point it at a folder of GTM material. Dashboards, decks, positioning docs, ICP research, competitive analysis, value prop frameworks, journey maps, a campaign plan, a product spec.

It extracts everything, interviews you once for what is missing, then builds the repository across nine phases.

</td><td width="33%" valign="top">

### UPDATE

Feed it a call note, an objection, a churn reason, a competitor move, a shipped feature, or a metrics snapshot.

It captures the raw signal, triages it against corroboration thresholds, then routes it to a ledger with a dated decision, patches the copy layer, or records that it changes nothing. All three are real outcomes.

</td><td width="33%" valign="top">

### OPERATE

Produce, check, and ship assets against a built brain.

Audience picked first, ledgers loaded, QA gate run before anything comes back to you.

</td></tr>
</table>

## How it works

Everything serves one of three layers, plus the state layer underneath that makes it compound.

```
<project>-gtm/
  CLAUDE.md  AGENTS.md  llms.txt  README.md    routers, always loaded
  rules/                                       writing, do-not-say, status, glossary
  context/                                     the distilled source of truth
  reference/                                   one file per source, plus battlecards,
                                               objection handling, channel engine
  templates/  examples/  pages/  prompts/      the execution layer
  ops/                                         copy bank, decisions, signal log,
                                               asset index, QA checklist, cadence
  snapshots/                                   dated state captures
```

The control layer is small enough that loading it costs nothing, so it gets loaded every time. Depth lives in files pulled in on demand. That split is the whole trick.

## Free pack

Six standalone tools in [`free/`](free/). No install, no repo, no commitment. Open one, copy it, use it in the next ten minutes.

| | Tool | What it does |
|---|---|---|
| 🧹 | [AI Slop Filter](free/01-ai-slop-filter.md) | Paste it above any prompt. Kills the tells that make AI copy read like AI copy. |
| ⚡ | [GTM Prompt Pack](free/02-gtm-prompt-pack.md) | Twelve prompts that do real GTM work, not "write me a blog post." |
| 🚧 | [Claim Hygiene Card](free/03-claim-hygiene-card.md) | The do-not-say table. Every ban carries its replacement. |
| 🎯 | [60-Second Positioning Test](free/04-positioning-test.md) | Eight questions. If you fail three, your positioning is the bottleneck. |
| 📡 | [Signal Log Lite](free/05-signal-log-lite.md) | One file. Start compounding customer signal today without building anything. |
| ⚔️ | [Battlecard, one page](free/06-battlecard.md) | The competitor page a rep can actually read mid-call. |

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
    audit_brain.py           lints a built brain

skills/gtm-slop-filter/      the free slop filter, as an installable skill
free/                        the six standalone tools above
docs/                        the landing page and brand assets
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

## FAQ

<details>
<summary><b>How is this different from a prompt library?</b></summary>

A prompt library is the execution layer only. It has no control layer, so nothing stops the output from overclaiming, and no state layer, so nothing it learns survives the session. GTM Brain ships all four layers, and the ledgers are load-bearing.
</details>

<details>
<summary><b>Do I need Claude Code?</b></summary>

No. The skill is plain Markdown. Claude Code and Cursor get first-class install paths because they have skill and rule systems. Any other agent works if you point its instruction file at `SKILL.md`.
</details>

<details>
<summary><b>How long does a build take?</b></summary>

Depends entirely on how much source material you have and how much of it contradicts itself. The gap interview is one batched round, deliberately, so you answer once instead of being drip-fed questions.
</details>

<details>
<summary><b>What if my source material is thin?</b></summary>

Then the gap interview does more of the work, and more entries land in `ops/decisions.md` under "Open, owned elsewhere." That is the correct outcome. An invented answer becomes a rule, and a wrong rule propagates into every asset.
</details>

<details>
<summary><b>Is my GTM data sent anywhere?</b></summary>

Nothing in this repo phones home. It is Markdown files and two Python scripts with no network calls. Your brain lives in your own repository, and whatever your agent already does with your files is unchanged.
</details>

## One caution

Templates are starting points, never final output. A brain that reads like a filled-in template is a brain nobody trusts, and an untrusted brain gets bypassed. Rewrite every line in the project's own vocabulary, and delete every section the project does not need.

## Contributing

Issues and pull requests are welcome. The most useful contribution is a real build: run it on your own go-to-market and open an issue about the phase that fought you.

## License

MIT. Use it commercially, fork it, ship it inside your own product. See [LICENSE](LICENSE).

<div align="center">
<br>
<sub>Built by <a href="https://github.com/alielshenawy1">@alielshenawy1</a>. If it saved you an afternoon, a ⭐ helps other operators find it.</sub>
</div>
