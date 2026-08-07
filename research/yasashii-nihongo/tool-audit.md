# Tool audit

[SOURCED — repository timestamp] Audit date: 2026-08-07

## Interpretation rule

[SOURCED SYNTHESIS S02, S07, S33, S34, S37] A tool result is a diagnostic signal. It is not evidence that a particular recipient understood, retained, believed, or could act on the text.

[SOURCED — labeling convention] In each table row, the `Audit result` evidence label scopes the inspected capability and availability claim. The `Privacy/license finding` has its own evidence label. `[DESIGN PROPOSAL]` Every `Safe role` cell is a proposed operating boundary, not a validated use or endorsement.

| Tool/service | Audit result | Inspected capability | Privacy/license finding | Safe role |
|---|---|---|---|---|
| やさにちチェッカー | `[SOURCED S37]` HTTP endpoint returned 200; Tokyo tool sheet fetched | Vocabulary, grammar, kanji, length, formality; composite A–E | `[UNCERTAIN]` HTTP-only endpoint; no inspected privacy or reusable-code license terms | Non-confidential difficulty screening only |
| リーディング・チュウ太 | `[SOURCED S36]` Live HTTP 200 | Dictionaries, vocabulary/kanji level, reading materials | `[SOURCED S36]` Site says inputs may be used for research/material development; visible notice says all rights reserved | Non-confidential learner/author support; not semantic verification |
| YANSIS | `[UNCERTAIN S38]` Endpoint returned 403 from this environment | Cited by official guidance as a difficulty tool | `[UNCERTAIN]` Current operation, privacy, and licensing not established | Do not depend on until manually rechecked |
| やさしくなーれ beta | `[SOURCED S34, S36]` Linked from Reading Tutor; study inspected | Automatic replacements plus explanatory balloons | `[UNCERTAIN]` Current service terms and production support not audited | Exploratory reading support only |
| やさにちリライト＋ | `[SOURCED S39]` Public landing page fetched | Advertises AI rewrite, ruby/spacing/translation, protected terms | `[UNCERTAIN]` No independent quality/privacy/retention benchmark completed | Candidate for a later controlled benchmark |
| やさへん | `[SOURCED S39]` Public page indexed; shell endpoint timed out once | Advertises free limited conversion and ruby/spacing output | `[SOURCED S39]` Page warns not to enter personal information | Non-sensitive experimentation only after live recheck |
| Hitachi conversion service | `[SOURCED S39]` Public service page fetched | Advertises contextual AI conversion for organizations | `[UNCERTAIN]` Contract, model, retention, and independent quality not inspected | Procurement candidate, not an assumed dependency |
| General-purpose LLM | `[SOURCED S33]` One published GPT-4o study inspected | Draft simplification; self-evaluation | `[SOURCED S33]` Study found omissions/term changes and optimistic self-rating under its conditions | Drafting, adversarial review, ledger comparison; never sole high-stakes verifier |

## Tool-use gates

### Input gate

[DESIGN PROPOSAL] Before sending text to an external tool, record:

- sensitivity and personal data;
- authorization to disclose;
- retention/training terms;
- domain stakes;
- whether the source contains protected terminology;
- whether a local/manual alternative exists.

### Output gate

[DESIGN PROPOSAL] Never accept a tool rewrite without:

1. source/output semantic-ledger comparison;
2. pragmatic-force comparison;
3. protected-term diff;
4. hallucination check;
5. domain-owner review where required;
6. target-user testing appropriate to deployment.

### Reporting language

[DESIGN PROPOSAL] Allowed labels:

- `automated_diagnostic_completed`
- `semantic_review_completed`
- `domain_review_completed`
- `target_user_test_completed`
- `operationally_monitored`

[DESIGN PROPOSAL] Disallowed without evidence:

- `verified_easy_japanese`
- `guaranteed_understandable`
- `N4_safe`
- `legally_safe`
- `medically accurate`
- `validated by AI`
