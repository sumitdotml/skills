# Qualified domain-review guide

[DESIGN PROPOSAL] Unless marked `[SOURCED]`, this is a proposed review procedure. A generated or AI-completed form is not a qualified review.

## Purpose

[SOURCED SYNTHESIS S27, S29, S40, S41] A language-focused user session cannot establish whether a current legal, medical, safety, administrative, school, labour, or news statement is correct. Domain review and target-user observation answer different questions and should be combined.

[DESIGN PROPOSAL] Reviewers answer:

1. Is the source scenario itself accurate, current, and in scope?
2. Does the rewrite preserve every material fact, condition, exception, uncertainty, right, risk, cost, deadline, and actor?
3. Does it preserve communicative force and recipient choice?
4. Which exact terms must remain, which concepts may be paraphrased, and which support terms should be added or rejected?
5. Is the fallback or escalation route real and current?
6. Is the artifact safe and appropriate to expose in a hypothetical formative session?

## Reviewer qualification and routing

[DESIGN PROPOSAL] `pilot-manifest.json` lists required roles per case. A reviewer records qualification basis, role, organization type, independence, and conflicts. The following cannot substitute for the required owner alone:

- general Japanese fluency for clinical/legal/safety correctness;
- language-teacher review for current procedure ownership;
- clinician review for interpreter standards without language-support expertise;
- employer review for independent worker-rights analysis;
- AI, checker, glossary, or another unverified rewrite.

[DESIGN PROPOSAL] Use more than one record when a case requires distinct expertise. Approval for participant exposure requires all required roles or an accountable written decision explaining a formally accepted combination.

## Review packet

[DESIGN PROPOSAL] Provide each reviewer:

- study and case ID;
- exact corpus hash and stimulus version;
- source text, proposed rewrite, recipient profile, mode, stakes, invariants, force, operations, term candidates, and risk tags;
- authoritative source/version supplied by the owner;
- intended user tasks and answer rubric;
- other reviewers' roles, but not their conclusions during an independent first pass;
- `domain-review.schema.json` and severity definitions.

## Independent first pass

[DESIGN PROPOSAL] The reviewer checks the source against current authoritative material before judging the rewrite. “It sounds reasonable” is not currentness evidence.

[DESIGN PROPOSAL] For each semantic invariant, record source value, output value, status, severity, and evidence. Add missing invariants rather than forcing the supplied ledger to appear complete.

## Pragmatic-force pass

[DESIGN PROPOSAL] Explicitly compare:

- obligation vs recommendation;
- prohibition vs caution;
- permission/right vs discretionary favor;
- possibility/estimate/allegation vs fact;
- invitation vs pressure;
- consent vs assent;
- warning vs reassurance;
- recipient choice vs institutional convenience.

[DESIGN PROPOSAL] Record dignity risk separately from factual accuracy.

## Term disposition

[DESIGN PROPOSAL] Every `term_candidate` receives exactly one origin and disposition:

| Origin | Meaning |
|---|---|
| `source_exact` | exact source term appears |
| `source_variant` | morphological or surface variant appears |
| `introduced_support` | proposed only for navigation, referral, or explanation |
| `uncertain` | origin cannot yet be determined |

| Disposition | Meaning |
|---|---|
| `preserve_exact` | retain exact identifier without substitution |
| `preserve_and_gloss` | retain exact identifier plus short contextual explanation |
| `preserve_concept` | surface wording may change but material concept must remain |
| `introduce_for_support` | add a current support/navigation term not present in source |
| `reject` | remove because inaccurate, stale, unnecessary, or harmful |
| `uncertain` | owner decision or further source required |

[DESIGN PROPOSAL] A term disposition applies only to the reviewed context. It is not a permanent universal glossary rule.

## Currentness and escalation

[DESIGN PROPOSAL] Record at least one authoritative locator/version/effective date. Mark `uncertain` when procedure or law cannot be established. Verify that every office, interpreter path, referral, emergency route, form, deadline rule, and service promise is real for the deployment.

[DESIGN PROPOSAL] Choose:

- `approve_for_formative_test`: safe to expose as a clearly synthetic scenario under the protocol;
- `revise_and_resubmit`: specified correction required;
- `not_in_scope`: reviewer cannot decide the case;
- `escalate`: another authority or governance process is required.

[DESIGN PROPOSAL] An approval is not a production release and does not establish target-user comprehension.

## Adjudicating reviewer disagreement

[DESIGN PROPOSAL]

1. Preserve both independent records.
2. Identify whether disagreement concerns fact, force, terminology, policy, or risk tolerance.
3. Recheck the authoritative source/version.
4. Obtain the accountable owner or another qualified reviewer.
5. Record the decision and rationale without deleting the minority finding.
6. Keep the case on hold while any critical disagreement remains.

## Evidence import gate

[DESIGN PROPOSAL] A domain-review record is importable only when:

- it validates against `domain-review.schema.json`;
- corpus hash and case ID match;
- every corpus invariant and term candidate has a disposition;
- required roles are complete;
- authoritative sources and currentness are recorded;
- signed attestation is stored at the approved external locator;
- no unresolved critical finding exists.

[DESIGN PROPOSAL] Schema validity proves record completeness, not reviewer identity or correctness. The study owner must verify both separately.
