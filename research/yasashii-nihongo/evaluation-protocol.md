# Evaluation protocol

## Evidence status

[SOURCED SYNTHESIS S02, S05, S06, S14, S17, S18, S23, S29, S31, S33, S34] The inspected field uses several non-equivalent endpoints: rule compliance, expert rating, self-reported confidence, perceived politeness, reading-question scores, explanation ratings, action understanding, and observed task behaviour. A valid evaluation must name its endpoint and population.

[DESIGN PROPOSAL] This protocol is a research design, not a validated standard. Numerical acceptance thresholds must be preregistered for the deployment and stakes; this package does not invent a universal comprehension percentage.

## Stage 0 — Evaluation contract

[DESIGN PROPOSAL] Record before testing:

```yaml
artifact_version:
source_version_and_date:
domain_profile:
intended_population:
excluded_populations:
channel_and_device:
required_outcome:
critical_semantic_fields:
protected_terms:
comparison_condition:
primary_endpoint:
secondary_endpoints:
harm_or_stop_rules:
analysis_plan:
model_prompt_tool_versions_if_any:
```

## Stage 1 — Deterministic artifact checks

[DESIGN PROPOSAL] Pass/fail checks:

- valid encoding/markup;
- no missing or duplicated sections;
- dates/times/numbers extracted and compared;
- protected terms present where required;
- no accidental unresolved placeholders;
- ruby/no-ruby versions separated correctly;
- audio, visual, and text instructions consistent;
- links, contact information, and version date current as of the declared source review.

[DESIGN PROPOSAL] These checks establish artifact integrity only.

## Stage 2 — Semantic and pragmatic review

[DESIGN PROPOSAL] Use two ledgers:

### Semantic ledger result

```yaml
field:
source_value:
output_value:
status: preserved | clarified | omitted | changed | invented | uncertain
severity:
reviewer_evidence:
```

### Pragmatic-force result

```yaml
utterance_id:
source_force: obligation | prohibition | permission | recommendation | invitation | warning | uncertainty
output_force:
urgency_preserved:
recipient_choice_preserved:
register_effect:
status:
```

[DESIGN PROPOSAL] Release gate: zero unresolved `critical` semantic or force errors; every critical ledger field must be reviewed. This is a safety policy proposal, not a claim that lower-severity errors are harmless.

## Stage 3 — Linguistic and presentation diagnostics

[DESIGN PROPOSAL] Record rather than over-aggregate:

- sentence/chunk length distribution;
- vocabulary/kanji diagnostic and tool/version;
- double negatives, passive/causative, nominalization, long relative clauses;
- unexplained jargon/abbreviations/loanwords/onomatopoeia;
- ruby density and spacing profile;
- date/time format;
- heading/list/whitespace/image use;
- screen-reader and mobile behaviour where digital;
- speech rate, pause placement, audibility, and competing noise where audio.

[SOURCED SYNTHESIS S02, S10, S23, S33, S34, S37] No single diagnostic score should be the primary success endpoint.

## Stage 4 — Domain review

[DESIGN PROPOSAL] Required reviewer by profile:

| Profile | Reviewer |
|---|---|
| Emergency | facility/fire/disaster owner |
| Administration/immigration | current procedure owner |
| Medical routine | responsible clinical role |
| Medical consent/high-risk | treating professional + language-support process |
| Legal | qualified legal professional/current official source |
| School | school owner + guardian liaison |
| Employment | labour/HR/legal owner |
| Workplace safety | safety owner/instructor |
| News | journalist/editor + language specialist |

[DESIGN PROPOSAL] Domain review must answer accuracy and current-procedure questions, not merely “does this Japanese sound easy?”

[DESIGN PROPOSAL] The starter corpus uses `term_candidates`, not approved protected terms. Domain reviewers must classify each candidate's origin and disposition before a term-preservation claim is permitted; use [validation/domain-review.schema.json](validation/domain-review.schema.json).

## Stage 5 — Target-user test

### Participant matrix

[DESIGN PROPOSAL] Recruit against relevant dimensions rather than one nationality label:

- lower and higher spoken Japanese;
- lower and higher reading Japanese;
- kanji-background and non-kanji-background readers;
- newer and longer-term residents where local knowledge matters;
- at least the major device/channel conditions;
- intended disability/access groups if the artifact claims accessibility;
- ordinary-Japanese users to detect unnecessary simplification or dignity effects.

[SOURCED SYNTHESIS S19, S31, S33] Do not treat highly proficient N1 speakers, native experts, or workshop facilitators as proxies for an N4/N5-like intended population.

### Tasks

[DESIGN PROPOSAL] Prefer behavioural or explanatory tasks over “分かりますか?” alone:

1. **Find**: point to the deadline, office, amount, or warning.
2. **Explain**: say in the participant's own words what will happen.
3. **Decide**: choose the applicable option from a scenario.
4. **Act**: complete a form step, follow a route, select PPE, or demonstrate a procedure in a safe simulation.
5. **Distinguish force**: say whether something is required, prohibited, optional, or recommended.
6. **Recall official term**: identify the label they must show/search/repeat.
7. **Repair**: ask a question or use the provided help path when information is insufficient.
8. **Dignity/agency**: describe how the communication felt and whether choices were clear.

### Measures

[DESIGN PROPOSAL] Report separately:

- critical fact accuracy;
- task completion;
- time to find/act;
- assistance/repair count;
- force interpretation;
- confidence calibrated against correctness;
- perceived respect, naturalness, and willingness to use;
- open-ended misunderstandings;
- subgroup results and uncertainty intervals.

[DESIGN PROPOSAL] Do not collapse comprehension and dignity into one average score; a text can be understandable but coercive, or polite but unusable.

### Study sizing

[DESIGN PROPOSAL] Use small iterative formative rounds to discover failures, then determine summative sample size from the preregistered primary endpoint, expected effect, comparison design, and desired power with a statistician. This package does not prescribe a universal participant count.

[DESIGN PROPOSAL] The executable first-round design, recruitment boundaries, response schema, and evidence-import gates are in [validation/README.md](validation/README.md). Its participant counts are study-specific planning values, not universal thresholds.

## Stage 6 — Comparative design

[DESIGN PROPOSAL] When feasible, compare:

- original Japanese;
- Plain Japanese intermediate;
- proposed Easy Japanese profile;
- Easy Japanese + visual/gloss;
- translation or interpreter condition where ethically and operationally appropriate.

[DESIGN PROPOSAL] Randomize order or use separate groups when repeated exposure would teach the answer. Record prior familiarity and language support.

[SOURCED S34] Repeated-reading/order effects can inflate later-condition scores; S34 explicitly identified this limitation.

## Stage 7 — High-stakes simulation

[DESIGN PROPOSAL] Emergency and workplace safety tests must use controlled simulations with stop rules; no participant should be exposed to real danger.

[DESIGN PROPOSAL] Medical and legal tests should use hypothetical or de-identified scenarios unless an approved clinical/legal protocol and appropriate consent exist.

[DESIGN PROPOSAL] Test escalation itself: the system passes when it detects insufficient Japanese/support and routes to an interpreter or professional, even if it does not finish the simplified explanation.

## Stage 8 — LLM benchmark

### Run metadata

[DESIGN PROPOSAL] Capture:

- model/provider/version/date;
- system and user prompts;
- decoding settings/seed where available;
- retrieval sources and snapshot;
- protected-term list/version;
- tool calls;
- input/output hashes;
- evaluator identities/roles and blinding;
- retry/manual-edit policy.

### Test sets

[DESIGN PROPOSAL] Maintain:

- source-derived routine cases;
- adversarial semantic/force cases from [failure-taxonomy.md](failure-taxonomy.md);
- domain protected-term cases;
- audience/channel variants of the same content;
- escalation-required cases;
- regression cases from every discovered production error.

### Judging

[DESIGN PROPOSAL] Use deterministic diffs plus independent human semantic/domain review plus target-user testing. If an LLM judge is included, report it as a separate experimental signal and blind it to the generating model when possible.

[SOURCED S33] Same-model self-evaluation was more favorable than manual evaluation under S33's conditions; it must not be the release authority.

## Stage 9 — Operational monitoring

[DESIGN PROPOSAL] After release, log without unnecessary personal data:

- questions and repair requests;
- abandonment and incomplete tasks;
- wrong office/form/route selections;
- interpreter or professional escalations;
- corrections and source changes;
- complaints about tone, dignity, or accessibility;
- incidents and near misses;
- subgroup/channel patterns.

[SOURCED SYNTHESIS S06, S16] Store reviewed examples, decisions, and corrections so future authors can reuse institutional knowledge instead of restarting from a rule list.

## Result labels

[DESIGN PROPOSAL] A release must state the strongest completed evidence level:

```text
L0 draft only
L1 automated diagnostics complete
L2 semantic/force review complete
L3 domain review complete
L4 target-user formative test complete
L5 preregistered summative test complete
L6 operational monitoring active
```

[DESIGN PROPOSAL] Never shorten these to “verified” without naming population, task, source version, reviewer, and date.
