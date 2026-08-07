# Future skill architecture implications

## Status

[DESIGN PROPOSAL] This file describes a future skill. No skill has been initialized or installed. Unless explicitly marked `[SOURCED]`, every contract, workflow, resource, routing rule, script boundary, trigger, and gate below is a proposal.

## Input contract

[DESIGN PROPOSAL] Require or safely infer:

```yaml
source_text_or_artifact:
source_of_truth_and_date:
recipient_profile:
purpose_and_required_outcome:
channel:
domain_and_stakes:
protected_terms:
facts_that_must_not_change:
desired_output_variants:
available_validation:
privacy_constraints:
```

[DESIGN PROPOSAL] If domain/stakes/recipient are absent, output a clearly labeled provisional draft plus questions and warnings; do not assert understandability.

## Runtime workflow

[DESIGN PROPOSAL]

```text
1. Classify domain, channel, stakes, and recipient profile.
2. Read only the relevant profile/reference files.
3. Extract semantic and pragmatic-force ledgers.
4. Identify protected terms and escalation triggers.
5. Produce a clear Plain Japanese intermediate when the source is institutional/expert text.
6. Transform information architecture, language, register, and presentation.
7. Compare output against both ledgers.
8. Run mechanical diagnostics and adversarial checks.
9. Obtain required domain/target validation or label it missing.
10. Return the artifact, audit summary, assumptions, and fallback.
```

## Output contract

[DESIGN PROPOSAL] Support two output modes:

### Reader-facing mode

- final Easy Japanese artifact;
- preserved official-term glosses;
- contact/fallback;
- no internal jargon unless the user asks.

### Audit mode

- reader-facing artifact;
- selected profile;
- semantic ledger and force ledger;
- transformation operations;
- protected-term diff;
- uncertainties and escalations;
- evidence level from L0–L6.

## Proposed skill resources

[DESIGN PROPOSAL]

```text
yasashii-nihongo/
├── SKILL.md
├── agents/openai.yaml
├── references/
│   ├── principles.md
│   ├── profiles.md
│   ├── linguistic-operations.md
│   ├── orthography-layout.md
│   ├── semantic-and-force-ledgers.md
│   ├── protected-terms.md
│   ├── verification-and-escalation.md
│   ├── failure-modes.md
│   └── source-notes.md
├── scripts/
│   ├── extract-ledger.py
│   ├── compare-ledger.py
│   ├── diagnose-japanese.py
│   └── validate-case.py
└── assets/
    └── reviewed-templates/
```

[SOURCED SYNTHESIS S12, S27, S29] Emergency, legal, and medical templates should be reviewed assets with low freedom. `[SOURCED SYNTHESIS S02, S05]` Routine writing and conversation can use higher-freedom instructions while retaining semantic and escalation gates.

## Reference routing

[DESIGN PROPOSAL]

- Always read `principles.md` and the ledger instructions.
- Read only the selected domain profile.
- Read orthography/layout when output is written, visual, HTML, or print.
- Read spoken interaction when output is dialogue, script, or announcement.
- Read high-stakes verification whenever stakes are consequential or higher.
- Read tool privacy notes before external conversion/checking.

## Script boundary

[DESIGN PROPOSAL] Scripts may detect or compare explicit features. They must not claim recipient comprehension.

Deterministic candidates:

- dates, times, numbers, units, names, contacts;
- source/output protected-term diff;
- double negatives and selected complex constructions;
- sentence/chunk length;
- ruby/spacing/markup integrity;
- missing ledger fields;
- corpus schema validation.

Human/recipient-dependent decisions:

- whether a word is familiar to this person;
- whether a gloss is sufficient and accurate;
- pragmatic force and politeness in context;
- dignity and agency;
- domain correctness;
- actual understanding and action.

## Trigger examples

[DESIGN PROPOSAL] Candidate requests that should trigger the future skill:

- “Rewrite this city notice in やさしい日本語 for new residents.”
- “Make this hospital dialogue easier, and tell me where an interpreter is still required.”
- “Create an emergency announcement for this facility using the reviewed profile.”
- “Check whether this Easy Japanese version changed any deadlines or obligations.”
- “Produce ruby and no-ruby versions for people who will also use machine translation.”
- “Compare this text against the Easy Japanese, Plain Japanese, and Easy Read profiles.”

## Non-trigger or refusal examples

[DESIGN PROPOSAL]

- A request only to translate into another language should use translation support.
- A request for individualized legal or medical advice should route to the relevant professional workflow.
- A request to certify comprehension without target-user evidence should be declined or relabeled.
- A request to convert sensitive personal text through an unaudited third-party service should pause for privacy review.

## Pre-initialization gates

[DESIGN PROPOSAL] Before scaffolding:

1. Obtain user agreement on scope, installation location, and supported profiles.
2. Have domain owners review protected-term/escalation rules.
3. Run qualified review and target-user formative testing using [validation/README.md](validation/README.md), then record versioned corrections and evidence boundaries.
4. Decide whether the skill generates output, audits output, or both.
5. Decide whether external tools are permitted and under what privacy policy.
6. Convert confirmed corpus failures into deterministic regression tests.
