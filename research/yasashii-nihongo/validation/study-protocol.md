# Formative study protocol

Protocol ID: `YN-FORM-2026-01`

Protocol status: `[DESIGN PROPOSAL] designed, not approved, not preregistered, and not run.`

## Research question

[DESIGN PROPOSAL] For a named recipient population, domain, channel, and task, where does each proposed rewrite fail to preserve or communicate:

1. critical facts and conditions;
2. obligation, prohibition, permission, warning, uncertainty, or choice;
3. the action or decision the recipient must make;
4. official terms needed for later navigation;
5. adult dignity, trust, and agency;
6. an adequate repair or escalation route?

[DESIGN PROPOSAL] This is an issue-finding formative study. It is not designed to estimate a universal comprehension rate or prove that やさしい日本語 works for a nationality, JLPT level, or all users of a domain.

## Evidence basis for the design

[SOURCED SYNTHESIS S40, S41] Current Digital Agency and W3C guidance supports focused task observation with actual or likely users, matching participants to the intended audience, initial review before sessions, limited session scope, and cautious reporting of small-sample results.

[SOURCED S42] Own-words explanation and show-me tasks are preferable to a yes/no `分かりますか` check, and misunderstanding should trigger a non-shaming explain-again/check-again cycle.

[SOURCED SYNTHESIS S43, S44, S45] Recruitment, consent, notes, recordings, retention, sensitive data, safeguarding, and institutional review require an explicit governance and privacy decision before any participant contact. S45 is comparative UK practice; it is not Japanese law.

## Governance gate

[DESIGN PROPOSAL] Before recruitment, the responsible organization must record:

- study owner and accountable institution;
- whether the activity is service improvement, academic research, medical/life-science research, employee research, school research, or another category;
- whether ethics, clinical, legal, labour, school-safeguarding, union, works-council, or privacy review is required;
- legal basis and concrete purpose for every collected data field;
- approved recruitment channel, compensation, retention period, deletion method, and breach contact;
- accessible languages/formats for participant information and consent;
- whether audio/video recording is permitted and whether participation without recording is possible;
- how withdrawal is handled before and after de-identification;
- how active medical, legal, domestic-violence, immigration, employment, or school problems will be redirected to real support rather than discussed as research data.

[DESIGN PROPOSAL] If the determination is absent or unresolved, status remains `designed_not_run`.

## Study units

[DESIGN PROPOSAL] The unit of evidence is not “Easy Japanese” generally. It is:

```text
artifact hash + case ID + exact stimulus + recipient panel + task + channel + date
```

[DESIGN PROPOSAL] Evidence does not transfer automatically to a changed rewrite, another channel, another population, or another procedure version.

## Professional review before participant exposure

[DESIGN PROPOSAL] Every pilot case must receive a qualified review with decision `approve_for_formative_test`. Medical consent, medication, legal rights, school allergy, workplace safety, and emergency cases require the specialized roles listed in `pilot-manifest.json`; a general language specialist alone is insufficient.

[DESIGN PROPOSAL] Reviewers must classify every `term_candidate`, consult current authoritative sources, identify conflicts of interest, and record semantic/force findings using `domain-review.schema.json`.

## Panels and cases

[DESIGN PROPOSAL] Use eight domain-specific panels. Each participant sees the three micro-scenarios in one panel, not a cross-domain battery:

| Panel | Cases | Actual or likely participant context |
|---|---|---|
| Emergency | `YN-001`, `YN-007`, `YN-010` | adult foreign residents who use public facilities and disaster information |
| Administrative | `YN-016`, `YN-019`, `YN-028` | adult foreign residents who have used or are likely to use municipal procedures |
| Healthcare | `YN-036`, `YN-038`, `YN-044` | adults who have used Japanese healthcare; no active diagnosis is solicited |
| Legal orientation | `YN-046`, `YN-047`, `YN-054` | adults likely to use public legal information; no active case facts are solicited |
| Education/guardian | `YN-061`, `YN-063`, `YN-069` | adult guardians of school-age children; minors excluded from this first protocol |
| Workplace | `YN-079`, `YN-083`, `YN-089` | adult workers likely to encounter Japanese instructions or employment documents |
| News | `YN-091`, `YN-095`, `YN-101` | adult residents who consume Japanese public-interest news |
| Everyday service | `YN-108`, `YN-109`, `YN-114` | adult residents likely to use restaurants, shops, and service counters |

## Participant matrix

[DESIGN PROPOSAL] Per domain panel, plan five intended-user observations plus one separately analysed ordinary/advanced-Japanese dignity comparator. This is a planning floor for formative issue discovery, not a universal sufficiency claim and not a powered subgroup comparison.

[DESIGN PROPOSAL] Seek variation across the five intended users:

- lower and higher spoken Japanese;
- lower and higher reading Japanese;
- kanji-background and non-kanji-background readers;
- newer and longer experience with the named Japanese system;
- device, hearing, vision, literacy, or assistive-technology conditions relevant to the actual channel.

[SOURCED SYNTHESIS S05, S35, S40, S41] Do not infer ability from appearance, nationality, name, or a JLPT label alone. Record functional abilities relevant to the task and report exactly who participated.

[DESIGN PROPOSAL] Eight panels × six people gives a planned maximum first round of 48 sessions. A participant may join more than one panel only if they independently meet each context criterion, the protocol permits repeat participation, and order/fatigue effects are recorded. Do not combine panels merely to reduce recruitment effort.

## Session structure

[DESIGN PROPOSAL] Target 45–75 minutes:

1. identity/consent/access check without recording;
2. neutral practice item unrelated to the corpus;
3. three micro-scenarios, with order rotated across participants;
4. a break whenever requested and at least once after a distressing scenario;
5. short closing interview on dignity, missing information, preferred repair, and willingness to use the format;
6. debrief, compensation, withdrawal reminder, and real support contacts where appropriate.

[DESIGN PROPOSAL] Present spoken cases orally at a natural adult register. Do not provide the written version unless that is a declared support condition. Written cases use the intended device/layout. The current pilot excludes multimodal cases because reviewed visual artifacts do not yet exist.

## Per-case tasks

[DESIGN PROPOSAL] Use two or three task types selected in `pilot-manifest.json`:

- `find`: locate a deadline, quantity, actor, route, term, or warning;
- `explain`: state what will happen in the participant's own words;
- `decide`: choose what applies in a supplied hypothetical scenario;
- `act_or_show`: demonstrate an instruction with safe props or point to the next step;
- `force`: distinguish required, prohibited, permitted, recommended, uncertain, or optional;
- `term`: recognize the exact label they would show, search, or repeat;
- `repair`: identify what they would ask or which support route they would use;
- `dignity`: describe tone, adultness, pressure, trust, and freedom to choose.

[DESIGN PROPOSAL] Do not ask for actual medical history, legal problems, immigration status, workplace disputes, bullying experiences, or other sensitive personal narratives.

## Scoring and evidence

[DESIGN PROPOSAL] Score each critical invariant separately as `correct`, `partially_correct`, `incorrect`, `not_attempted`, or `not_scorable`. Record assistance and repair before any second attempt. Do not replace task records with a single readability or satisfaction score.

[DESIGN PROPOSAL] A completed formative round can advance a case to `L4_formative_target_test` only as a description of completed evidence. Advancement does not imply that the case passed. Release disposition is separate:

- `advance`: no unresolved critical finding; limitations documented;
- `revise_and_retest`: any critical semantic/force error or repeated major task failure;
- `hold_for_domain_resolution`: domain reviewer uncertainty or conflicting authoritative sources;
- `retire`: scenario cannot be made safe/useful within scope.

[DESIGN PROPOSAL] Every revision changes the artifact version and requires a new test record. Earlier evidence remains historical and cannot be silently attached to the revision.

## Stop rules

[DESIGN PROPOSAL] Stop the item or session when:

- the participant asks to stop or skip;
- distress, shame, coercion, fatigue, or confusion persists after a repair;
- the participant begins disclosing an active sensitive case not needed for the task;
- the stimulus could be mistaken for real medical, legal, emergency, school, or employment instruction;
- a facilitator starts teaching the answer or pressuring agreement;
- privacy, recording, interpreter, safeguarding, or support conditions differ from the approved protocol;
- a previously unknown critical content error is discovered.

## Reporting boundary

[DESIGN PROPOSAL] Reports must name artifact hash, cases, dates, panels, screening dimensions, tasks, assistance, exclusions, missing data, adverse events, domain reviewers, and unresolved findings. Do not generalize from one panel to another or from the formative sample to all foreign residents.
