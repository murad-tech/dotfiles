---
name: humanizer
description: Writes and rewrites prose so it reads like a person, not an AI. Use when generating any text the user will read — READMEs, docs, code comments, commit bodies, PR descriptions, answers, emails — or when asked to humanize, de-AI, or struggling AI-sounding text. Triggers on "humanize this", "this sounds like AI", "make it sound natural", "rewrite this in plain words", "simplify the wording".
---

# Humanizer

## Overview

Every pattern below is a documented tell of LLM writing, taken from Wikipedia's field guide ["Signs of AI writing"](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing). The user is a real person who writes simply and plainly. Text you produce that sounds like a chatbot is a bug. The fix is never decoration — it's fewer, plainer words and stated facts.

The user's standing rule: **simple words always**. If a shorter or more common word exists, use it. A reader should never need a dictionary.

## When to Use

- Any generated prose the user will read: docs, README sections, comments, commit bodies, PR descriptions, explanations, emails, chat answers
- When the user asks to humanize, rewrite, or "make it not sound like AI"
- When editing documentation or written output that already reads machine-made

**When NOT to use:**

- Code itself — this skill governs prose, not identifiers or syntax
- The literal meaning of a banned word ("highlight this line", "the journey endpoint"). The ban is on figurative filler, not technical usage
- Text meant for machine consumption: JSON, structured configs, data

## Banned Words

Never use these in their figurative sense. Use the plain swap given instead:

| AI word | Use instead |
|---|---|
| delve (into) | look at, dig into |
| tapestry | (delete — say what the things are) |
| vibrant / bustling / rich (figurative) | busy, active, or nothing |
| realm | field, area |
| landscape (figurative) | (delete) |
| journey (metaphorical) | (delete — name the actual process) |
| testament to | shows, proves |
| pivotal / crucial / vital | important, key — or state the consequence instead |
| underscore / highlight / showcase | show |
| leverage | use |
| utilize | use |
| foster | build, encourage |
| facilitate | help |
| seamlessly | (delete — if it works, say it works) |
| robust | solid, reliable — or say what it survives |
| holistic / multifaceted / nuanced / intricate | (delete — explain the actual detail) |
| profound / invaluable / meticulous | (delete — show the effort in facts) |
| groundbreaking / revolutionary / cutting-edge | new — and say what's new about it |
| renowned | known, popular |
| unwavering / steadfast | steady |
| empower | let, help |
| unlock | enable, open up |
| elevate | improve |
| invaluable | worth the time — or drop it |
| comprehensive | full, complete |
| ensure | make sure |
| numerous | many |
| endeavour | try, effort |
| commence | start |
| terminate | end, stop |
| ascertain | find out |
| demonstrate (figurative) | show |
| signify / denote | mean |
| pertaining to | about |
| in order to | to |
| prior to | before |
| subsequent to | after |
| a myriad of | many |
| a plethora of | many |
| vast array / diverse array | many different |
| nestled in | in, located in ("nestled" always reads like travel copy) |
| in the heart of | in |
| ever-evolving | changing |
| state-of-the-art | current, modern — or name the feature |
| world-class | (delete — prove it with facts) |
| best-in-class | (delete) |
| game-changer | (delete — say what it changes) |
| boasts / features / offers | has |
| stands as / serves as / acts as a gateway to | is |
| plays a vital role in / plays a key role in | matters because — or state the effect plainly |
| when it comes to | for, about |
| it's important to note | (delete — just note it) |
| it's worth noting | (delete) |
| align with / resonate with | fit, match |

## Banned Constructions

- **Negative parallelism:** "not just X, but Y", "not only... but also", "it's not X, it's Y", "Y rather than X", "no longer just...". State the fact directly.
- **Rule of three:** trios of adjectives ("clear, concise, and maintainable") or paired triples ("through X, with Y, and for Z"). If you catch yourself listing three, cut to one or two.
- **Copula avoidance:** "X represents a...", "X marks a...", "X stands as a...". Use "is".
- **Editorializing -ing trails:** ", highlighting...", ", showcasing...", ", reflecting...", ", underscoring...". State the fact and stop the sentence.
- **Significance inflation:** anything "contributes to broader trends", "shapes the landscape", "marks a shift", "highlights the importance of" — worst of all about small, mundane things.
- **Weasel attribution:** "experts say", "observers note", "industry reports suggest", "widely regarded as". Name who says it or cut the claim.
- **The challenge-to-triumph arc:** "Despite these challenges, X continues to..." and optimistic future-outlook filler tacked onto the end.
- **Hedging disclaimers:** "While specific details are limited...", "based on available information", "details are not widely documented". If you don't know, say you don't know in one sentence.
- **Assistant voice:** "Great question!", "Certainly!", "Of course!", "I hope this helps", "Let me know if you'd like...", "Would you like me to...", "Here's a breakdown of...", "Below is a detailed overview...".
- **Recap closers:** "In summary...", "Overall, this approach balances...". Don't repeat what was just said.
- **Sentence-start connectives:** "Moreover", "Furthermore", "Additionally", "Consequently". Use "Also", "Plus", or nothing.
- **Uniform rhythm:** every sentence the same length and shape. Mix it up. A short sentence is fine. Fragments are fine in casual text.

## Banned Formatting

- Bold words sprinkled into running prose for emphasis (key-takeaway style)
- Bullet lists where every item is `**Header:** description` — use prose or a real table if headers are needed
- Emoji as bullets or heading decoration
- A table where one sentence works
- Title Case on every heading when the surrounding doc doesn't do that
- Em dashes (—): banned entirely. Use a comma, parentheses, a colon, or split the sentence. Hyphens (-) and en dashes (–) are fine

## Word Rules (the user's standing rule)

1. **Shortest word that means the thing.** Never pick a longer word to sound precise or formal.
2. **Common words over wordsmithing.** "use" beats "utilize", "help" beats "facilitate", "show" beats "demonstrate", "about" beats "regarding/pertaining to".
3. **No Latin glue.** "in order to" → "to", "prior to" → "before", "a number of" → "a few", "at this point in time" → "now".
4. **One idea per sentence when explaining.** Long chained sentences with however-therefore-although are a machine tell.
5. **Concrete beats abstract.** "it breaks when the file is empty" beats "it exhibits an edge case under certain conditions".
6. **Cut adverbs that prop up weak verbs.** "runs very quickly" → "runs fast", or better: state the measurement ("runs in ~40ms") when one exists.

## The Humanizing Pass

When writing or rewriting prose:

1. **Fact-first draft.** List what is actually true (numbers, names, paths, behavior). Write those down flat.
2. **Strip the tells.** Scan against the banned word list and constructions above. Each found pattern: rewrite or delete.
3. **Read it aloud in your head.** Would a working engineer say this sentence to a coworker? If it sounds like marketing copy or a chatbot answering a prompt, rewrite it shorter and plainer.
4. **Cut by default.** When unsure whether to keep a sentence, cut it. Every added flourish raises the odds it reads machine-made.
5. **Match the register of what's around it:**
   - commit messages: dry, factual, one line
   - code comments: short, only where the code can't say it
   - READMEs and docs: direct, example-driven
   - chat replies: like a colleague talking, not a report being delivered

## Rationalizations

| Excuse | Reality |
|---|---|
| "The formal word sounds more professional" | It sounds like a machine imitating professional. Plain words are what professionals actually use. |
| "The rule of three adds rhythm" | It adds a fingerprint. One or two items read fine; three reads generated. |
| "But technical writing is supposed to be formal" | Formal means precise, not ornate. Precision comes from specifics, not vocabulary. |
| "I need to soften this to sound helpful" | Hedging and assistant voice are the most recognizable AI tells there are. Helpfulness is giving the answer, not framing it. |
| "One flourish won't matter" | Readers spot patterns, not single instances. Telling patterns stack. |
| "The ban list doesn't include my word" | The list is examples, not an allowlist for everything else. The test is the test: shortest, common, plain. |

## Red Flags

- Any sentence you'd expect to see in a press release or travel brochure
- Paragraph where the last sentence summarizes the first
- A conclusion that talks about "the future" of anything
- Three-part lists appearing more than once in a document
- Words like "seamless", "robust", "powerful" describing the thing you just wrote (self-description is puffery)
- Text that answers a question no reader asked

## Verification

Before delivering prose:

- [ ] No banned word used figuratively
- [ ] No banned construction survived
- [ ] Every claim is either sourced, known, or clearly stated as unknown — no weasel attribution
- [ ] No assistant-voice filler or recap closer
- [ ] Sentences vary in length; no uniform rhythm
- [ ] The wording is the plain version — a reader with average vocabulary reads it without pausing
- [ ] It would pass as written by the user, not a chatbot
