# Non-human preflight report

Preflight date: `[SOURCED — local command output] 2026-08-07.`

Evidence effect: `[SOURCED — local record inspection] none.`

## Scope

[SOURCED — local command output] Deterministic checks covered all 120 JSONL records. A non-human AI desk comparison of source text, rewrite, semantic invariants, pragmatic force, term candidates, operations, and risk tags covered 25 candidate cases. Eighteen cases received recorded revisions through [preflight-revisions.json](preflight-revisions.json).

[UNCERTAIN] This was not an independent human semantic review, a qualified-domain review, a target-user session, or a current-procedure verification. A case with no revision identified can still be wrong or harmful.

## Corpus-contract defect found and corrected

[SOURCED — local comparison] The former `protected_terms` field mixed exact source identifiers, paraphrasable concepts, and terms introduced only for support. Exact-preservation diagnostics therefore produced misleading missing-term results.

[SOURCED — repository edit] The field is now `term_candidates`; `corpus-schema.json` says that presence does not assert exact preservation. `domain-review.schema.json` requires a reviewer to classify origin and disposition. The occurrence is recorded as `MISTAKE-20260807-001` in `AGENT_MISTAKES.md`.

## Operation-contract defects corrected

[SOURCED — local comparison] `DATE_EXPLICIT` was removed from `YN-030`, `YN-095`, and `YN-111` because their rewrites did not resolve a concrete date. `CHECK_UNDERSTANDING` was removed from written price case `YN-117` because its instruction to check the final price was not a comprehension check. The `VISUAL_AID` operation was removed from pilot case `YN-038` because no visual artifact existed.

## Semantic/force corrections

[SOURCED — local comparison] Recorded revisions addressed these issue classes:

| Case | Main preflight issue |
|---|---|
| `YN-001` | `付近` became an exact location; emergency stairs and following staff were weakened |
| `YN-007` | household became family; official unit needed disposition |
| `YN-010` | privacy/identity-check actor became more specific than the source supported |
| `YN-016` | `本人確認書類` became the potentially narrower `身分証明書` |
| `YN-019` | immediately preceding business day was ambiguous |
| `YN-028` | `決定通知` identifier disappeared |
| `YN-036` | rewrite promised an interpreter not promised by the source and needed stronger decision agency |
| `YN-038` | tablet counter `錠` became generic `個` |
| `YN-044` | possible limits of family interpreting became an over-categorical contrast |
| `YN-047` | protection against disadvantage solely for silence was omitted |
| `YN-054` | possible waiver of part of a claim became loss of an unspecified whole right |
| `YN-061` | guardian became family and homeroom teacher became generic teacher |
| `YN-063` | official allergy term disappeared |
| `YN-069` | school publicity became school notice and guardian became family |
| `YN-073` | limited necessary sharing sounded merely optional and `いじめ` disappeared |
| `YN-079` | workplace heat-index identifier disappeared |
| `YN-089` | voluntary-resignation, dismissal, and signature identifiers disappeared |
| `YN-101` | sleep duration became ambiguous bedtime wording |

[SOURCED — local comparison] No revision was identified in this desk pass for `YN-046`, `YN-083`, `YN-091`, `YN-095`, `YN-108`, `YN-109`, and `YN-114`. This statement describes only the preflight result; it is not approval.

## Open blockers before participant sessions

[UNCERTAIN] Every pilot case still lacks the qualified reviews required by `pilot-manifest.json`.

[DESIGN PROPOSAL] Resolve at least:

- simulated publication/session dates for relative expressions such as `今日` and `来年度`;
- the governing definition and calendar behavior of `前開庁日`;
- actual interpreter availability and institutional wording in medical cases;
- legal precision and jurisdiction for rights, waiver, and referral cases;
- medication, food-allergy, school-allergy, heat-safety, paid-leave, and resignation procedures;
- synthetic story labels and editorial standards for news cases;
- audio stimulus speaker, pace, pause, room, and version;
- a governance/privacy/safeguarding determination and completed participant materials.

## Multimodal hold

[SOURCED — repository inspection] Several corpus cases request a `VISUAL_AID`, but the repository contains no reviewed maps, icons, forms, diagrams, signage, or synchronized audio/visual stimuli for those cases.

[DESIGN PROPOSAL] Multimodal cases are excluded from the first target-user wave. Produce and owner-review the complete artifact before claiming multimodal evidence.
