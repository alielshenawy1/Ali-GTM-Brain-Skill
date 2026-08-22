# The GTM Prompt Pack

Twelve prompts that do real go-to-market work. Not "write me a blog post."

Each one is written to be pasted as-is, with the bracketed parts filled in. They assume nothing about your stack and work in Claude, ChatGPT, or anything else. Stack the [AI Slop Filter](01-ai-slop-filter.md) above any of them and the output gets noticeably better.

---

## 1. Turn a call recording into a positioning signal

```
Here is a transcript of a sales call. [PASTE]

Do not summarize it. Extract only:
1. Every objection, in the prospect's own words. Quote them.
2. Every time they described our category in words we do not use.
3. Every time they compared us to something, including non-software
   alternatives like a spreadsheet, an agency, or doing nothing.
4. The moment the call turned, in either direction, and the sentence
   immediately before it.

Then, in three lines: what this call suggests about our positioning,
and how confident you are given it is one call.
```

## 2. Stress-test a value proposition

```
Our value proposition: [PASTE]

Play a skeptical buyer at [ROLE] in [COMPANY TYPE]. You have a budget,
a shortlist of three, and no reason to prefer us.

Give me your six hardest questions, in the order you would actually ask them.
Then, for each: what a weak answer sounds like, and what would genuinely move you.
Do not soften anything. Do not compliment the value prop.
```

## 3. Find the claim that will not survive legal

```
Here is our marketing copy: [PASTE]

Flag every claim that is (a) a superlative, (b) a comparison to a named or
implied competitor, (c) a performance or outcome number, (d) a compliance,
security, or certification claim, or (e) a description of a capability that
could be read as available today.

For each, give me: the claim, why it is risky, and the narrowest rewrite
that keeps the persuasive force. Do not just tell me to delete it.
```

## 4. Write the ICP you are actually selling to

```
Here are our last [N] closed-won deals: [PASTE company, size, industry,
who signed, why they bought, how long it took]

And our last [N] closed-lost: [PASTE the same]

Ignore who we say our ICP is. Tell me who we actually win with, what the
won accounts share that the lost ones do not, and the single disqualifying
signal we should have caught earlier. Show your reasoning.
```

## 5. The cold email teardown

```
Here is a cold email I am about to send: [PASTE]

Score it out of 10 on each: relevance to the specific recipient, whether
the first line survives a preview pane, whether the ask is small enough to
say yes to, and whether a competitor could have sent the identical email.

Then rewrite it twice. Once at half the length. Once as if the recipient
already ignored you twice.
```

## 6. Objection to asset

```
Objection we keep hearing: "[PASTE THE EXACT WORDS]"

Where is the real failure? Pick one and defend it: our positioning is
wrong, our ICP is wrong, the objection is fair and the product needs to
change, or the objection is a proxy for something they are not saying.

Then, only if the answer is a messaging problem, write the two-sentence
response a rep says live, and the one-paragraph version for the site.
```

## 7. The competitor's best argument

```
Competitor: [NAME]. What we know about them: [PASTE]

Write the strongest possible case for choosing them over us. Make it good
enough that it would worry our CEO. Do not strawman it.

Then, separately: which parts of that case are true and we should stop
arguing with, and which parts are beatable and how.
```

## 8. Compress a deck into one page

```
Here is our pitch deck as text: [PASTE]

Write the one-pager a champion forwards internally to someone who will
never see us present. Constraints: it must survive being read in ninety
seconds, it must answer "why now" and "why us" without me in the room,
and it must name the risk of doing nothing.
```

## 9. Pricing page pressure test

```
Here is our pricing page: [PASTE]

For each tier, tell me: who it is obviously for, who would be confused
about whether it is for them, and what question a buyer has to leave the
page to answer. Then name the single most likely reason someone reads
this page and does not convert.
```

## 10. The launch that is actually a non-event

```
We are launching: [PASTE the feature and the intended messaging]

Tell me honestly whether this is a launch or a changelog entry. If it is a
changelog entry, say so and tell me what would have to be true for it to
deserve a launch. If it is a real launch, tell me the one sentence that
carries it, and what we are burying that should lead.
```

## 11. Turn a churn reason into a decision

```
A customer churned. Stated reason: [PASTE]. What we know about the account:
[PASTE]

Give me three readings of what actually happened, ranked by likelihood,
with the evidence for each. Then tell me what single piece of information
would separate them, and who we would have to ask.

Do not recommend a fix until I tell you which reading is right.
```

## 12. The message that survives being repeated wrong

```
Our core message: [PASTE]

Play a rep who half-remembers this after one enablement session. Write how
they would say it on a call. Then a customer repeating it to a colleague.
Then a journalist paraphrasing it.

Where does it degrade? Rewrite the message so that the degraded versions
are still true and still ours.
```

---

## How to get more out of these

**Give it the losses, not just the wins.** Most GTM prompts fail because they are fed only the material that flatters the company. Closed-lost notes, churn reasons, and the objections nobody wants to write down are where the signal is.

**Ask for the reasoning before the recommendation.** A model that gives you a recommendation first will defend it. A model that reasons first will sometimes talk itself out of the obvious answer, which is the point.

**Stop accepting the first draft.** "Do that again, half the length" is the single most useful follow-up in this entire document.

**The real limit.** Every prompt here starts cold. You are re-supplying context each time, and the model has no idea what you have shipped, what you are allowed to claim, or which words your brand refuses to use. That ceiling is why [GTM Brain](https://github.com/alielshenawy1/Ali-GTM-Brain-Skill) exists.

---

MIT licensed. Take it, change it, ship it inside your own stack.
