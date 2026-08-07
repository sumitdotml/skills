---
name: yasashii-nihongo
description: Rewrite, design, or audit Japanese as やさしい日本語 for a named recipient, purpose, channel, and domain. Use for simplifying notices, forms, service messages, school or workplace communication, news, conversations, and emergency, medical, legal, or safety drafts; preserving facts, communicative force, dates, numbers, rights, uncertainty, and official terms; comparing やさしい日本語 with plain language, Easy Read, translation, or interpreting; checking an existing rewrite; or planning validation and escalation. Do not use the label as proof of comprehension or as a substitute for professional advice, translation, or interpreting.
---

# やさしい日本語

## Work from the communication outcome

Treat やさしい日本語 as recipient-centered communication, not synonym replacement or a fixed language level. Help a particular person understand, decide, ask, or act in a particular situation while preserving material meaning, communicative force, dignity, and access to support.

Read [references/principles.md](references/principles.md) and [references/workflow.md](references/workflow.md) before transforming content. Then read only the references required by the task:

- Read [references/linguistic-operations.md](references/linguistic-operations.md) when drafting or editing Japanese.
- Read [references/profiles.md](references/profiles.md) to choose domain-specific controls.
- Read [references/high-stakes.md](references/high-stakes.md) for emergency, medical, legal, immigration, rights, financial, or workplace-safety content.
- Read [references/evaluation.md](references/evaluation.md) when auditing, testing, benchmarking, or making a quality claim.
- Read [references/failure-modes.md](references/failure-modes.md) for adversarial review or when the source contains conditions, exceptions, numbers, uncertainty, or technical terms.
- Read [references/sources.md](references/sources.md) when explaining the evidence basis or comparing frameworks.

## Establish the request contract

Record or infer conservatively:

1. **Recipient** — spoken and written Japanese, script/kanji familiarity, domain knowledge, local-system knowledge, access needs, stress, device, and preferred support. Never infer ability from nationality, name, or appearance.
2. **Purpose** — what the recipient must know, decide, ask, do, or avoid.
3. **Channel** — written one-way, written interactive, live spoken, audio, sign, form, or multimodal.
4. **Domain** — everyday, administration, school, workplace, news, emergency, medical, legal/immigration, or workplace safety.
5. **Stakes** — routine, consequential, urgent, or life/rights-critical.
6. **Source of truth** — source text, owner, version/date, and any authoritative terminology.

Ask a clarifying question only when a missing item would materially change the result. Otherwise state a compact assumption and produce a provisional draft. If no source text exists for a consequential claim, do not invent it.

## Run the transformation

### 1. Classify before rewriting

Choose the profile and freedom level. Use ordinary structured rewriting for routine material. Reduce generative freedom as consequences rise. Apply the high-stakes gate whenever content could affect immediate safety, treatment, consent, legal status, rights, eligibility, substantial money, or machine/PPE operation.

### 2. Build two ledgers

Extract the semantic ledger before drafting:

- actor, action, object, and recipient;
- required, prohibited, permitted, or recommended behavior;
- conditions, exceptions, scope, eligibility, and alternatives;
- dates, times, sequence, duration, numbers, units, amounts, and costs;
- documents, evidence, places, channels, contacts, consequences, and remedies;
- risk, uncertainty, attribution, and source status.

Separately record pragmatic force:

- obligation, prohibition, permission, recommendation, invitation, warning, or uncertainty;
- urgency, speaker authority, recipient choice, and right to decline;
- adult/adult relational stance.

Mark every item whose loss or change could alter the outcome as critical.

### 3. Classify term candidates

Do not treat every difficult word as removable. Classify each term as:

- `exact_identifier` — the official name the recipient must recognize, show, search, or repeat;
- `concept` — meaning that must survive, though wording may change;
- `introduced_support` — a new explanation, reading, example, image, or label added to help.

Choose a disposition: preserve, preserve and gloss, replace, remove, or request owner review. Preserve and gloss identifiers more often than replacing them. Do not call a candidate “protected” until an appropriate owner has approved that status.

### 4. Select and organize information

Do not translate sentence by sentence. Select what is needed for the stated outcome, add missing assumed context, and layer necessary complexity:

1. immediate answer, action, warning, or decision;
2. conditions, method, deadline, cost, and consequence;
3. official detail, source, contact, and fallback.

Use descriptive headings, chronological procedures, one task or decision per block, short lists for parallel items, and a visible help route. Move background detail later; never delete rights, risks, eligibility, uncertainty, cost, options, or remedies merely to shorten the text.

### 5. Draft respectful adult Japanese

Use the operations in [references/linguistic-operations.md](references/linguistic-operations.md). Prefer common, concrete, literal words; explicit actors; completed sentences; manageable dependencies; and direct answers. Usually retain `です／ます`.

Do not automatically use all hiragana, full ruby, bunsetsu spacing, a JLPT threshold, fixed sentence length, exaggerated slowness, or child-directed speech. These are profile controls, not universal definitions. Provide a plain no-ruby copy when search, copy/paste, or machine translation matters.

### 6. Compare source and output

Check every ledger row. Reject or flag the draft when it:

- changes an actor, fact, condition, exception, option, sequence, attribution, or uncertainty;
- weakens or strengthens obligation, prohibition, permission, warning, or choice;
- loses or invents a date, time, number, unit, amount, document, contact, or consequence;
- deletes an identifier the recipient must navigate;
- adds unsupported reassurance, diagnosis, legal conclusion, eligibility promise, or safety instruction.

For long or number-heavy text, run:

```bash
python3 scripts/compare_surface.py source.txt output.txt --term '在留カード'
```

Treat its output as diagnostic only. It cannot establish semantic equivalence or recipient comprehension.

### 7. Apply review and escalation gates

For routine material, complete a semantic/force self-review and name any remaining uncertainty. For consequential material, request review by the current procedure or domain owner. For high-stakes material, follow [references/high-stakes.md](references/high-stakes.md): provide only a clearly labeled draft, identify the required professional/interpreter/owner route, and do not certify the result.

## Return the right amount of work

### Rewrite mode

Lead with the reader-facing Japanese. Then give only:

- `前提` when assumptions materially shaped the draft;
- `確認が必要なこと` for unresolved source, term, or domain questions;
- `検証状況` using the evidence labels below.

Do not bury the usable text under the internal ledgers unless the user asks for them.

### Audit mode

Return:

1. the proposed or audited artifact;
2. semantic and force differences, prioritized by severity;
3. term-candidate decisions;
4. operation codes applied;
5. unresolved risks and required escalation;
6. strongest completed evidence level.

For machine-readable audits, follow the record in [references/evaluation.md](references/evaluation.md) and run:

```bash
python3 scripts/validate_audit.py audit.json
```

### Spoken-interaction mode

Listen or elicit the need, answer directly, give one complete chunk, check with a specific question or teach-back, repair by rephrasing/showing/writing/drawing, and change channel or escalate when Japanese is insufficient. Do not treat `はい` or `分かります` alone as proof of comprehension.

## State evidence honestly

Use the strongest completed label only:

- `L0 draft only`
- `L1 automated diagnostics complete`
- `L2 semantic/force review complete`
- `L3 domain review complete`
- `L4 target-user formative test complete`
- `L5 preregistered summative test complete`
- `L6 operational monitoring active`

Never use `verified Easy Japanese`, `guaranteed understandable`, `N4 safe`, `legally safe`, `medically accurate`, or `validated by AI` as this skill's certification. Report the exact completed evidence level, population, task, version, reviewer, and date instead. Automated readability or model review is not target-user evidence, and this skill never certifies high-stakes content.
