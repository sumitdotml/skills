# Transformation workflow

## Request record

Before drafting, create a compact internal record:

```yaml
recipient:
purpose:
required_outcome:
channel:
domain:
stakes: routine | consequential | urgent | life_or_rights_critical
source_of_truth:
source_version_or_date:
available_support:
assumptions:
```

If the recipient is described only by nationality or a JLPT level, expand the model only with information supported by the request. Distinguish spoken from written Japanese and script familiarity from domain knowledge.

## Semantic ledger

Create one row per independently checkable item:

```yaml
id:
field: actor | action | object | recipient | time | place | condition | eligibility | cost | evidence | consequence | modality | scope | uncertainty | attribution | remedy
source_value:
critical: true | false
output_value:
status: preserved | clarified | omitted | changed | invented | uncertain
review_note:
```

Never assume sentence-level similarity is semantic preservation. A short, fluent rewrite can still lose a condition, denominator, exception, remedy, or attribution.

## Pragmatic-force ledger

Record each consequential utterance:

```yaml
id:
source_force: obligation | prohibition | permission | recommendation | invitation | warning | uncertainty
output_force:
urgency_preserved: true | false | uncertain
recipient_choice_preserved: true | false | uncertain
register_effect:
status: preserved | weakened | strengthened | changed | uncertain
```

Review negative and indirect expressions manually. `できません` can express inability, unavailability, or prohibition; `ご遠慮ください` can obscure a real prohibition; `してください` can sound like a request or instruction depending on context.

## Term-candidate ledger

```yaml
term:
classification: exact_identifier | concept | introduced_support
source_context:
recipient_need:
disposition: preserve | preserve_and_gloss | replace | remove | needs_review
owner_or_source:
output_form:
```

Use `exact_identifier` for names the recipient needs to match against a form, card, medicine, law, benefit, office, warning, machine, or spoken staff term. Preserve the original Japanese form and add a concise explanation near it when useful.

## Operation codes

Use these codes when an audit trail is requested:

| Code | Operation |
|---|---|
| `SELECT` | Remove information irrelevant to the named outcome. |
| `ADD_CONTEXT` | Supply necessary assumed background. |
| `PRIORITIZE` | Put urgent or decision-critical information first. |
| `CHUNK` | Divide the artifact into task or idea units. |
| `SPLIT` | Shorten a long dependency without detaching its condition. |
| `EXPLICIT_ACTOR` | Restore the responsible actor. |
| `VERBALIZE` | Replace a nominalization with actor + verb. |
| `RESOLVE_NEGATION` | Replace double or indirect negation while preserving force. |
| `CONCRETIZE` | Replace an abstraction with a concrete action or example. |
| `COMMON_WORD` | Replace a difficult word without semantic loss. |
| `PROTECT_TERM` | Preserve an approved or necessary identifier. |
| `GLOSS` | Explain an unavoidable term. |
| `PRESERVE_FORCE` | Preserve obligation, prohibition, permission, urgency, or choice. |
| `DATE_EXPLICIT` | Make a time, date, range, or time zone unambiguous. |
| `LIST` | Present parallel items as a list. |
| `VISUAL_AID` | Add a meaningful map, image, object, or simple comparison. |
| `RUBY_PROFILED` | Add ruby for the named recipient/channel. |
| `SPACING_PROFILED` | Add bunsetsu spacing for the named recipient/channel. |
| `DIRECT_ANSWER` | Answer the stated question before explanation. |
| `CHECK_UNDERSTANDING` | Use a specific question, demonstration, or teach-back. |
| `REPAIR` | Rephrase, show, write, draw, or change channel. |
| `ESCALATE` | Route to translation, interpreting, or a professional/owner. |

## Release sequence

1. Freeze source version and authoritative terms.
2. Classify profile and stakes.
3. Build semantic, force, and term-candidate ledgers.
4. Select and order information.
5. Draft language and presentation.
6. Compare every critical row.
7. Run deterministic diagnostics where useful.
8. Obtain domain review and target-user evidence appropriate to deployment.
9. Label the actual evidence level; retain unresolved issues.

Use a zero-unresolved-critical-error release gate as a proposed safety policy. Do not represent it as empirical proof that the artifact is understandable.

## External tool gate

Before sending text to an external checker or model, consider sensitivity, personal data, authorization, retention/training terms, stakes, and local alternatives. Do not submit confidential text to a service whose terms have not been reviewed.

After any automated rewrite, perform semantic/force comparison, term diff, unsupported-content review, domain review where required, and target-user testing appropriate to deployment. Never let the generating model be the sole release authority.
