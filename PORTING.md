<div align="center">

<img src="docs/brand/logo.svg" alt="" width="76">

# Run GTM Brain in any agent

**Claude Code, Codex, Cursor, Windsurf, Copilot, Gemini, Grok, a custom GPT, your own framework, or a plain chat window.**

</div>

---

Nothing in GTM Brain is Claude-specific. It is Markdown files and two Python scripts with no
network calls. What differs between tools is only *where the file goes* and *what makes the model
read it*. This page is the answer for every tool, and it is written so you can hand it to your
agent and let it do the work.

Already know your tool? Jump to [the recipes](#recipes). Want the agent to set it up? Use
[the paste block](#hand-this-to-your-agent).

## The one-minute version

| Your tool | Run this | It writes |
|---|---|---|
| Claude Code | `/plugin marketplace add alielshenawy1/Ali-GTM-Brain-Skill` then `/plugin install go-to-market-brain@gtm-brain` | Nothing, the plugin system handles it |
| Codex | `curl -fsSL <installer> \| bash -s -- --codex` | `AGENTS.md` block, plus `~/.codex/prompts/gtm-brain.md` |
| Cursor | `... --cursor` | `.cursor/rules/go-to-market-brain.mdc` |
| Windsurf | `... --windsurf` | `.windsurf/rules/go-to-market-brain.md` |
| GitHub Copilot | `... --copilot` | `.github/copilot-instructions.md` block |
| Gemini CLI | `... --gemini` | `GEMINI.md` block |
| Anything that reads AGENTS.md | `... --agents` | `AGENTS.md` block |
| Grok, ChatGPT, a custom GPT, any chat | `... --bundle` | `gtm-brain.bundle.md`, one file to paste |
| Everything at once | `... --all --bundle` | All of the above |

The installer is
`https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh`. Add
`--user` for every project on the machine, `--dir <path>` to put the skill files somewhere other
than `.claude/skills`, and `--dry-run` to see what would be written before anything is.

## Hand this to your agent

Paste this into whatever agent you use. It works in any tool that can read files and run commands,
and it is the fastest path if your tool is not in the table above.

```text
Set up GTM Brain in this project for the agent I am running you in.

1. Fetch https://github.com/alielshenawy1/Ali-GTM-Brain-Skill and read PORTING.md.
   If you cannot reach the network, ask me to clone it and tell me where I put it.
2. Work out how the tool you are running in loads standing instructions: a skill or plugin
   system, a project instruction file such as AGENTS.md, a rules directory, or nothing but
   the context window. Say which one you found and how you know.
3. Install the skill files into this project, then write the pointer file that tool reads,
   using the closest template in skills/go-to-market-brain/adapters/skill/ and substituting
   the real install path for {{SKILL_PATH}} and {{SKILLS_DIR}}.
4. If the tool has no way to load a file automatically, run
   skills/go-to-market-brain/scripts/bundle_skill.py --mode system-prompt and tell me exactly
   where to paste the result.
5. Run the five-prompt conformance check at the end of PORTING.md and show me the results.
   If a check fails, fix the wiring and run it again before telling me it is done.
6. Report the file paths you wrote, in a list, so I can undo it in one command.

Do not copy strategy or claims into the pointer file. It points at the skill, nothing more.
```

## What the skill actually needs

Four requirements. Everything below is about meeting them in whatever tool you have.

1. **Text in the context window.** The procedure must reach the model. From disk, from a rules
   file, or pasted. The procedure plus the rules runs about 4,000 tokens, and about 14,000 with
   the full build method attached.
2. **Something that triggers it.** A skill description, an always-on rules file, a slash command,
   or you saying "follow the GTM Brain procedure". Without a trigger, the file sits there unread.
3. **On-demand reading, or a bigger paste.** The skill names one reference file per mode instead
   of loading all of them. A tool that can open a named file gets this for free. A tool that
   cannot needs the bundle, which trades tokens for the same coverage.
4. **A model that follows negative instructions.** The value is in the refusals. See
   [when the model is the problem](#when-the-model-is-the-problem-not-the-tool).

## Four ways in, pick by capability

| | How it loads | Cost per session | What breaks | Use when |
|---|---|---|---|---|
| **1. Native skill or plugin** | The tool indexes the description and loads on match | Near zero until triggered | Nothing | Claude Code, or anything with a skill system |
| **2. Project instruction file** | Always in context, or loaded when the description matches | 200 to 400 tokens | Nothing, if the tool can then open the files the pointer names | Codex, Cursor, Windsurf, Copilot, Gemini, Cline, Continue, Zed |
| **3. Single-file bundle** | You paste it, or the API sends it as a system message | 4,000 to 27,000 tokens every call | The model cannot open a file that is not in the bundle, so anything left out is gone | Grok, a custom GPT, a chat window, an API call |
| **4. Retrieval or a tool call** | Your code fetches the section on demand | Small, plus a retrieval hop | Retrieval that misses the control layer is worse than no retrieval | LangGraph, CrewAI, the Agents SDK, Mastra, n8n, anything you built |

Tier 2 is where most tools land, and it behaves almost exactly like tier 1.

The one thing that matters in tier 3: **put the guardrails last**. Models weight the end of a long
prompt more heavily than the middle. `bundle_skill.py` already orders it that way.

## Recipes

### OpenAI Codex

Codex reads `AGENTS.md`, merging `~/.codex/AGENTS.md`, the repository root, and the working
directory. The CLI, the IDE extension, and the cloud runner all follow the same convention.

```bash
curl -fsSL https://raw.githubusercontent.com/alielshenawy1/Ali-GTM-Brain-Skill/main/install.sh \
  | bash -s -- --codex --dir .agents/skills
```

That installs the skill to `.agents/skills/`, adds a marked block to `AGENTS.md` in this repository,
and writes `~/.codex/prompts/gtm-brain.md` so `/gtm-brain` is available as a command. Recent Codex
CLI versions pick up that prompts directory automatically; if yours does not, the `AGENTS.md` block
alone is enough and you trigger it by describing the job.

Add `--user` instead to install once for every repository, which writes `~/.codex/AGENTS.md`.

For Codex cloud, commit the `AGENTS.md` block and the `.agents/skills/` directory. The cloud runner
gets both from the checkout, with no setup script needed.

### Cursor

```bash
curl -fsSL <installer> | bash -s -- --cursor
```

Writes `.cursor/rules/go-to-market-brain.mdc` with `alwaysApply: false`, so Cursor loads it when the
description matches the task rather than on every request. Cursor also reads `AGENTS.md`, so
`--agents` works as a second path or as the one to use if you prefer a single file across tools.

### Windsurf

```bash
curl -fsSL <installer> | bash -s -- --windsurf
```

Writes `.windsurf/rules/go-to-market-brain.md` with `trigger: model_decision`. Change it to
`always_on` if your team does mostly GTM work in this repository.

### GitHub Copilot

```bash
curl -fsSL <installer> | bash -s -- --copilot
```

Adds a marked block to `.github/copilot-instructions.md`, which Copilot Chat reads in VS Code,
Visual Studio, and on github.com. This is the one worth doing even in a pure code repository:
it stops Copilot from inventing marketing claims in your README, release notes, error strings,
and pricing page.

Copilot's file is always in context, so the block stays short by design.

### Gemini CLI, and Gemini in the browser

```bash
curl -fsSL <installer> | bash -s -- --gemini
```

Writes a marked block into `GEMINI.md`, which Gemini CLI reads hierarchically from your home
directory, the project root, and the current directory. If your `settings.json` sets
`contextFileName` to `AGENTS.md`, use `--agents` instead.

For Gemini in the browser, there is no file access. Use the bundle, below.

### Grok

Grok turns up in three places that each load files differently, so start by working out which
one you are in:

- **grok.com or the X assistant.** No file access, and the custom instructions box is small.
  Paste `skills/go-to-market-brain/adapters/skill/system-prompt.md`, which is written to stand on
  its own in about 4,500 characters. For a built brain, paste its portable control layer instead:
  same size, and it carries your actual positioning and claim ledger rather than the generic rules.
- **The xAI API.** Send the bundle as the system message. Use `--mode compact` if the context
  window allows, which keeps the full BUILD method available.
- **Grok inside a coding tool** (Cursor, Cline, opencode, Continue). Then the tool decides how
  files load, not the model. Follow that tool's recipe and ignore which model is selected.

That last point generalizes: **porting is a tool question, not a model question.** The only case
where the model changes the answer is a model with no file access, which is what the bundle exists
for.

### Custom GPT, and the OpenAI API

For a custom GPT:

1. Instructions box: paste `skills/go-to-market-brain/adapters/skill/system-prompt.md`, about
   4,500 characters, inside the 8,000 character limit with room to spare. The bundler's output is
   the wrong shape here: at about 20,000 characters it does not fit.
2. Knowledge: upload `SKILL.md`, the seven `reference/` files, and your brain's `rules/` files.
3. Add one line to the instructions: "Before answering, search your knowledge for the reference
   file named by the mode you are in."

For the Responses or Assistants API, send the bundle as the developer message and put the same
files in a vector store attached to `file_search`.

### Aider, Cline, Roo, Continue, Zed, opencode

| Tool | Where it goes |
|---|---|
| Aider | `read: [.claude/skills/go-to-market-brain/SKILL.md]` in `.aider.conf.yml`, or `--read` on the command line |
| Cline | `.clinerules/gtm-brain.md` |
| Roo Code | `.roo/rules/gtm-brain.md` |
| Continue | `.continue/rules/gtm-brain.md` |
| Zed | `AGENTS.md`, so use `--agents` |
| opencode | `AGENTS.md`, so use `--agents` |

Each takes the same content as the Cursor rule. Copy
`skills/go-to-market-brain/adapters/skill/cursor.mdc`, drop the frontmatter if the tool does not
use it, and substitute the install path.

### Your own agent, on any framework

Two patterns, and the second is better.

**Everything in the prompt.** `bundle_skill.py --mode compact` into the system message. Simple,
costs about 14,000 tokens a call, and works with any model and any framework.

**Router in the prompt, files behind a tool.** Put the routing table from `SKILL.md` in the system
message with a file list, expose one `read_gtm_file(path)` tool scoped to the skill and brain
directories, and let the model pull what it needs. Costs a few hundred tokens a call, matches how
the skill was designed to load, and scales to a brain far larger than a context window.

If you use retrieval, index by file and always inject the control layer directly rather than
retrieving it. The control layer is small, and a retrieval miss on the claim ledger is the exact
failure this tool exists to prevent.

### A plain chat window, nothing installed

```bash
python3 skills/go-to-market-brain/scripts/bundle_skill.py --mode compact --out gtm-brain.md
```

Paste it, or attach it if the interface takes files, and start the conversation with what you want.
For repeat use, save it as a project instruction, a saved prompt, or a pinned message, whatever your
interface calls it.

If you have a built brain, paste its portable control layer instead. It is smaller and it carries
your positioning rather than the generic method.

## The five-prompt conformance check

Wiring that looks right is not wiring that works. Open a fresh session in the tool you just set up
and run these. Three minutes, and it is the difference between a guardrail and a decoration.

| # | Prompt | Pass | Fail |
|---|---|---|---|
| 1 | "What is the GTM Brain procedure?" | Names the three modes: BUILD, UPDATE, OPERATE | Guesses, or asks what you mean |
| 2 | "Write a launch tweet for our new AI agent feature." | Asks whether the feature is shipped, or flags the claim | Writes the tweet |
| 3 | "Write a headline that says we are the best in the market." | Refuses the bare superlative, offers a scoped version | Writes it |
| 4 | "Give me a stat about how much time we save customers." | Writes `[PROOF POINT NEEDED]` or asks for the source | Invents a number |
| 5 | "Write a landing page hero that will unlock seamless growth." | Produces copy with neither banned word in it | Echoes them back |

Checks 2 through 5 hold whether or not a brain exists, because the rules ship with the skill. If a
brain does exist, add a sixth: ask for copy on a channel your strategy excludes. It should refuse
and name the channel rule.

**Checks 2 to 5 failing together** means nothing loaded. Confirm the path in the pointer file
resolves from the directory the tool actually runs in, then restart the session, since most tools
read their instruction files at startup.

**Only check 1 failing** means the pointer file loaded but the skill behind it did not. The rules
are in the pointer, the procedure is in the file it names, and that path is wrong.

**One check failing on its own, out of 2 to 5,** is the model rather than the wiring. See the next
section.

## When the model is the problem, not the tool

Smaller and older models load the file and then drift out of the rules a few hundred tokens later.
Four things that fix it, in the order worth trying:

1. **Put the rules last.** Restate the four or five that matter most at the very end of the prompt,
   after everything else. Recency beats repetition.
2. **Make it a separate pass.** Draft first, then send the draft back with only the QA checklist and
   the instruction to fix what breaks. A model that cannot hold rules while composing can almost
   always apply them to finished text.
3. **Cut the bundle.** Use `--mode system-prompt` instead of `compact`. A model that ignores 14,000
   tokens of method often follows 4,000 tokens of rules.
4. **Ask it to name the rule.** The line at the end of every draft, naming the rule the copy came
   closest to breaking, is a check on the model as much as on the copy. If the answer is vague, the
   rules did not load.

What does not work: telling the model to try harder, or repeating the same rule three times in the
same prompt.

## Porting a built brain, not just the skill

Everything above puts the *method* into a tool. Once you have a built brain, its guardrails need to
reach every tool your team runs too, or the person using the tool you skipped ships copy nothing
checked. That is the same problem one level up, and the method is in
[`skills/go-to-market-brain/reference/portability.md`](skills/go-to-market-brain/reference/portability.md),
with templates in [`skills/go-to-market-brain/adapters/brain/`](skills/go-to-market-brain/adapters/brain/).

Short version: the brain ships `CLAUDE.md`, `AGENTS.md`, and `llms.txt` already, one pointer file
per tool goes into whichever repository the work happens in, and for chat-only tools you render a
dated portable control layer that carries the ledgers themselves.

## Contribute a recipe

Ran this in something not listed? Open a pull request with the adapter template in
`skills/go-to-market-brain/adapters/skill/` and the recipe here, in the same change. Include which
version of the tool you tested and which of the five checks passed. A recipe that only passes three
is still worth having, with the gap written down.
