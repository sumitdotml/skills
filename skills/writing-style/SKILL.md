---
name: writing-style
description: Writing style guidelines for blog posts and technical documents. Covers tone, formatting, and patterns to avoid.
user-invocable: true
---

# Writing Style Guidelines

Personal writing preferences for blog posts and technical documents.

## 1. Bold Usage

Use bold sparingly for real emphasis.

- Don't bold every bullet point
- Don't bold bullet lead-ins (write `- Repeatability stayed tight...` instead of `- **Repeatability:** ...`)
- Don't bold numbers or metrics inside prose (write `5.52x` instead of `**5.52x**`)
- Don't bold "important" words throughout paragraphs
- Reserve bold for critical terms or section titles

## 2. Em-Dash Rules

Use em-dashes only for removable parenthetical phrases.

Use `---` (triple hyphen) instead of `—` (unicode em-dash).

Valid example:

```
I slept for very long last night --- although with no good quality --- and still woke up tired
```

Invalid examples:

```
This is important --- and it changes everything
The results were clear --- success
```

If removing the content between dashes breaks the core meaning, skip the em-dashes.

## 3. Patterns To Avoid

Avoid dramatic, superlative, or formulaic constructions:

- "That's not just X, that's Y --- that's Z"
- "This is the testament to X: that this is Y"
- "I strive to get better not just for X, but for Y that I want to Z"
- "This isn't merely X; it's fundamentally Y"
- Starting sentences with "The key insight here is that..."
- "What makes this particularly interesting is..."
- "Why this matters"
- "The goal was simple..."
- "The important part is..."
- "This is where..." or "That is where..."
- "This should be done" or "This must be done" in personal writeups
- Binary contrast framing like "X is for Y, not Z", "It's about X, not Y", or "Only for X. Not for Y." State what something is directly instead
- Trailing participle clauses tacked onto the end of sentences (`..., ensuring ...`, `..., enabling ...`, `..., highlighting ...`, `..., demonstrating ...`). Use `so ...` or a second sentence instead
- Rule-of-three padding (`fast, clean, and reliable`). Use the exact count that is actually true
- Artificial openers like "Worth noting that...", "It's worth mentioning...", "Neat detail...", "Good news on...", "Ran into a great surprise...", and "The reason is straightforward..."

## 4. Tone And Word Choice

- Conversational and technical
- First-person narrative where appropriate
- Honest about uncertainties and WIP status
- Avoid generic second-person "you" and "your" in logs, notes, and personal writeups (write "once I looked closer at..." instead of "once you trace..."). Write from "I" or state what the system does directly
- Prefer simple words over stiff or inflated ones when a plain word works (`use`, `look at`, `show`, `solid`, `clean` instead of `leverage`, `utilize`, `delve`, `robust`, `seamless`, `streamline`, `comprehensive`, `crucial`, `pivotal`, `showcase`, `underscore`, or `trace` in casual notes)
- Questions-driven structure is fine (pose questions, then answer them in a first-person or monologue tone)
- No excessive validation or superlatives
- Natural spoken phrases and hedging qualifiers are welcome ("quite", "rather", "fairly", "at the end of the day", "in short", "ultimately", "honestly"). Keep them rather than sanitizing them out
- For personal setup posts, prefer "I did this", "I changed this", "I kept this", and "I decided this" over guide commands like "do this", "use this", or "change that"
- When something is optional for a reader, frame it lightly with "you could" or "maybe this is useful" instead of "you should"
- Avoid artificial summary beats that sound like a pitch or case study. Let the reasoning flow naturally from the setup

## 5. Brevity First

- Keep only the important facts and numbers, then stop
- Skip inline deep-dives in a README or summary when a linked log or code file already holds the details
- Prefer a few plain bullets over a table unless comparing many rows

## 6. Technical Writing

- Include code examples with tensor shapes when relevant
- Use `> Note:` blockquotes for asides
- Footnotes for paper references
- Concrete numbers over vague statements
- Every claim should be traceable to a commit or doc or a reference link

## 7. Structure

- Numbered sections with H2 headers
- Lists for enumerable items
- Horizontal rules between major sections

## 8. Punctuation And Links

- Avoid colons inside prose sentences, including dramatic punchlines, setup colons, and explainer colons (`Caught two bugs: ...`, `The reason is simple: ...`, `Neat detail: ...`). Split into two normal sentences with a period instead

```
Bad:  The reason is straightforward once you trace the decode loop: on step 127, vLLM feeds `out_127`...
Good: Once I looked closer at how the decode loop stops, it made sense. On step 127, vLLM feeds `out_127`...
```

- Avoid em-dashes for dramatic turns
- Apply punctuation rules to prose only
- Keep necessary syntax in URLs, Markdown links, frontmatter, YAML, code blocks, key-value config, timestamps, `Args:`/`Returns:` docstrings, and command output
- `https://example.com`, `[blog post](https://example.com)`, `key: value`, and `03:05` are technical syntax

---

These guidelines are working if text reads naturally, emphasis is meaningful, and technical content is precise without being verbose or dry.
