# Analysis and adjudication plan

[DESIGN PROPOSAL] Unless marked `[SOURCED]`, this is a proposed formative-analysis plan. It must be fixed before the first included session and versioned if changed.

## Analysis principles

[SOURCED SYNTHESIS S34, S40, S41] Record order, assistance, population, context, and task because repeated exposure, user clusters, and test conditions affect what a small formative evaluation can show. Report scope and limitations rather than generalizing.

[DESIGN PROPOSAL] Primary endpoint: discovery and resolution status of critical semantic or pragmatic-force failures per case.

[DESIGN PROPOSAL] Secondary endpoints are reported separately:

- critical invariant accuracy;
- task completion;
- assistance and repair count;
- force classification;
- official-term recognition;
- time to first actionable response where meaningful;
- dignity, pressure, choice, trust, and willingness to use;
- open misunderstandings and missing information.

[DESIGN PROPOSAL] Do not compute a single “Easy Japanese score.”

## Answer rubric construction

[DESIGN PROPOSAL] After qualified review and before participant testing, create a versioned rubric for each case:

```yaml
case_id:
corpus_sha256:
rubric_version:
critical_invariants:
  - invariant:
    accepted_meanings:
    critical_wrong_meanings:
    partial_boundary:
force_expected:
term_expected:
allowed_support_before_first_response:
repair_success_definition:
domain_reviewer_record_ids:
```

[DESIGN PROPOSAL] Participant wording need not match the reference rewrite. Score communicated meaning and action against the qualified rubric.

## Two-pass scoring

[DESIGN PROPOSAL]

1. Facilitator/observer creates the de-identified raw response without assigning an overall case outcome.
2. A second trained adjudicator, blinded to participant identity and comparator status where feasible, scores first responses against the rubric.
3. Disagreements involving a critical invariant or force go to the qualified domain owner; other disagreements use a documented adjudication meeting.
4. Preserve raw score, second score, final score, adjudicator codes, rationale, and date.

[DESIGN PROPOSAL] AI may help locate records or calculate counts but must not be the final semantic, dignity, or domain adjudicator.

## Case-level summaries

[DESIGN PROPOSAL] For each case and intended-user panel, report counts with denominators:

```text
valid intended-user records: n/N
critical invariant first-response results: correct / partial / incorrect / missing
force results: correct / incorrect / uncertain
repairs attempted and successful: n/N
term recognition: n/N
open critical findings: count and codes
open major findings: count and codes
stops/skips/distress: count and disposition
dignity/agency ratings: full distribution, not only mean
comparator results: separate table
```

[DESIGN PROPOSAL] With small formative panels, emphasize observed failure patterns and exact denominators. Do not present subgroup percentages as population estimates or claim statistical significance without a separate powered design.

## Severity and disposition

[DESIGN PROPOSAL]

| Observation | Default severity |
|---|---|
| Immediate action, prohibition, medication dose, signing effect, right, or consent misunderstood | critical |
| Deadline, eligibility, actor, uncertainty, or material condition misunderstood | major or critical by domain owner |
| Task completed only after repair | observation or major depending on required first-contact performance |
| Official term not recognized but task succeeds | observation; owner decides navigation consequence |
| Childlike/coercive/unsafe tone causes withdrawal or loss of choice | major or critical |
| Preference or naturalness issue without task/meaning effect | minor or observation |

[DESIGN PROPOSAL] Final case disposition:

- `advance`: round completed, no unresolved critical finding, limitations retained;
- `revise_and_retest`: critical finding or repeated material failure;
- `hold_for_domain_resolution`: professional/currentness disagreement;
- `retire`: unsafe, misleading, or out-of-scope scenario.

## Revision loop

[DESIGN PROPOSAL]

1. Freeze and hash the tested artifact.
2. Link each change to observed finding IDs and domain decision.
3. Update semantic/force/term ledgers.
4. Obtain domain re-review when material content changes.
5. Assign a new stimulus version and hash.
6. Retest with new intended users where feasible; never overwrite prior evidence.

## Evidence-level update

[DESIGN PROPOSAL] `L4_formative_target_test` means only that the named formative test was completed for the exact artifact/population/task/channel. Store pass/hold/revise disposition separately. A failed but completed formative test can be L4 evidence and still be prohibited from release.

[DESIGN PROPOSAL] No aggregate skill-level claim is allowed until case-level evidence coverage, profile coverage, unresolved findings, and exclusions are reported.
