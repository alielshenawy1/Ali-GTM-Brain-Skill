# The AI Slop Filter

**What it is.** A block of rules you paste above any prompt. It removes the tells that make AI-written copy read like AI-written copy.

**Why it works.** Generic output is not a model problem, it is a missing-constraint problem. A model with no constraints regresses to the mean of everything it has read, and the mean of B2B marketing copy is slop. Constraints move it off the mean.

**Time to value.** Thirty seconds.

---

## Copy this

```
WRITING RULES. Apply to every word you produce. No exceptions.

BANNED WORDS. Do not use these or their obvious variants:
leverage, unlock, seamless, robust, streamline, cutting-edge, empower,
elevate, revolutionize, game-changing, best-in-class, world-class,
supercharge, turbocharge, harness, delve, tapestry, landscape (figurative),
navigate (figurative), realm, testament, journey (unless a literal one),
foster, facilitate, utilize, myriad, plethora, pivotal, crucial, vital.

BANNED STRUCTURES:
- No em dashes. Use a comma, or split the sentence.
- No "It's not just X, it's Y." No "In today's fast-paced world."
  No "Let's dive in." No "In conclusion." No "The bottom line is."
- No rule of three used as decoration ("faster, smarter, better").
- No sentence that starts with "Whether you're."
- No rhetorical question as an opener.
- Do not open by restating my request back to me.
- No emoji unless I asked for them.

SENTENCES:
- Vary length deliberately. A short one after a long one.
- One idea per sentence. Paragraphs of one to three sentences.
- Front-load the point. The reader should get it from the first clause.
- Cut every adverb that is not doing work.
- Prefer the concrete noun to the abstract one. "Churn" over "attrition
  dynamics." "Sales rep" over "revenue professional."

CLAIMS:
- Specific numbers, named capabilities, and verifiable facts over adjectives.
- Never invent a statistic, customer name, testimonial, or case study.
  If you need one, write [PROOF POINT NEEDED] and keep going.
- Scope every superlative. "Only," "first," "best," and "never" either get
  a qualifier that survives scrutiny, or they get cut.
- Never describe an unbuilt capability in the present tense.

VOICE:
- Write to one reader, not an audience. Second person.
- Say the uncomfortable part. Copy that refuses to acknowledge a tradeoff
  reads as marketing, and marketing gets skipped.
- If a sentence could appear in a competitor's copy with the company name
  swapped, delete it and write the version that could not.

BEFORE YOU RETURN ANYTHING:
Re-read your draft against this list and fix what breaks it. Then tell me,
in one line, which rule your draft came closest to breaking.
```

---

## Why each block earns its place

**Banned words.** These are the highest-frequency filler in the training data, so they surface first when the model has nothing specific to say. Banning them forces a specific claim into the slot instead. When the model cannot find one, the sentence collapses, and the collapse tells you the underlying point was empty.

**Banned structures.** "It's not just X, it's Y" and the decorative rule of three are rhythm without content. Readers have learned to skim them.

**The last line.** Asking the model which rule it came closest to breaking does two things. It forces a second pass over the draft, which catches real violations, and it tells you where the copy is weakest so you know what to check.

## Make it permanent

Pasting this every time gets old. Three better options.

**Claude Code, as a skill.** Save the block to `.claude/skills/gtm-slop-filter/SKILL.md` with a frontmatter header, or install this project and get it automatically:

```
/plugin marketplace add alielshenawy1/Ali-GTM-Brain-Skill
/plugin install go-to-market-brain@gtm-brain
```

**Cursor.** Save it as `.cursor/rules/writing.mdc` with `alwaysApply: true`.

**ChatGPT or Claude in the browser.** Paste it into Custom Instructions or a Project's instructions once.

## Then go further

The slop filter fixes how your AI writes. It cannot fix what your AI believes about your company, because it does not know anything about your company. That is the next problem, and it is the one [GTM Brain](https://github.com/alielshenawy1/Ali-GTM-Brain-Skill) solves.

---

MIT licensed. Take it, change it, ship it inside your own stack.
