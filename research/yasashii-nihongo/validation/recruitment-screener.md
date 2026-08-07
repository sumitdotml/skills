# Recruitment and screening guide

[DESIGN PROPOSAL] Unless marked `[SOURCED]`, this file is a proposed recruitment instrument requiring governance, privacy, accessibility, and community review before use.

## Recruitment principles

[SOURCED SYNTHESIS S05, S40, S41, S45] Recruit actual or likely users of the named domain and vary functional language, script, system-familiarity, device, and access conditions. Do not infer Japanese ability from appearance, nationality, name, accent, or a JLPT label alone.

[DESIGN PROPOSAL] Do not recruit through a person's clinician, lawyer, immigration decision-maker, direct supervisor, teacher, or benefits decision-maker unless the approved protocol has a credible anti-coercion safeguard and participation/non-participation cannot affect service, treatment, employment, grades, status, or rights.

[DESIGN PROPOSAL] For the first round:

- participants must be adults;
- active emergency, medical, legal, immigration, domestic-violence, bullying, grievance, dismissal, or disciplinary case details are excluded;
- education-panel participants are adult guardians, not children;
- workplace participants should be recruited independently of performance management;
- the ordinary/advanced-Japanese comparator is analysed separately and never substituted for intended users.

## Minimum information shown before screening

[DESIGN PROPOSAL] Provide in the person's preferred accessible language/format:

- who is recruiting and who funds the work;
- purpose and session activities;
- topics that may feel sensitive;
- voluntary nature and ability to stop or skip;
- compensation and expenses;
- recording choices;
- screening data use, access, retention, deletion, and contact;
- assurance that the screener is not a language examination and will not be shared with service/employment decision-makers.

## Data-minimization rule

[SOURCED SYNTHESIS S43, S45] Collect only fields needed to determine panel fit, access arrangements, scheduling, and permitted demographic variation. Store contact/scheduling data separately from study response data and delete it under the approved retention schedule.

## Screener fields

[DESIGN PROPOSAL] Use participant answers plus a short neutral functional activity; do not diagnose proficiency.

```yaml
screening_code:
adult_18_or_over: yes | no
preferred_information_language:
preferred_session_language:
preferred_support: [interpreter, written_keywords, ruby, diagram, repetition, other]
spoken_japanese_self_report: lower | intermediate | higher | prefer_not_to_say
reading_japanese_self_report: lower | intermediate | higher | prefer_not_to_say
kanji_reading_background: yes | no | mixed | prefer_not_to_say
uses_assistive_technology_or_access_adjustment: yes | no | prefer_not_to_say
requested_adjustment:
domain_panel_eligibility:
system_familiarity: none | limited | moderate | high
active_sensitive_case_exclusion_triggered: yes | no
recording_willingness: none | audio | audio_and_video | undecided
scheduling_contact_locator:
screening_decision: eligible | ineligible | needs_review
decision_reason_code:
raw_screener_deletion_date:
```

## Neutral functional activity

[DESIGN PROPOSAL] Use material unrelated to medicine, law, immigration, school discipline, employment rights, or the pilot cases. Ask the person to:

1. follow a two-step spoken direction;
2. find a date and place in a short neutral notice;
3. say which support would make the activity easier.

[DESIGN PROPOSAL] Record only the functional category and preferred support after eligibility is decided. Do not retain audio or verbatim language errors unless separately consented and necessary.

## Intended-user variation within each panel

[DESIGN PROPOSAL] Across the five intended-user observations, seek variation rather than five copies of one profile:

| Dimension | Variation sought |
|---|---|
| Spoken Japanese | lower and intermediate/higher |
| Reading Japanese | lower and intermediate/higher |
| Kanji background | non-kanji and kanji/mixed where written cases are tested |
| Domain familiarity | newer and more experienced users |
| Support preference | at least two support modes where feasible |
| Access context | actual intended device/room and relevant assistive technology |

[DESIGN PROPOSAL] This matrix is not a quota that justifies broad demographic claims. Report the achieved matrix and every gap.

## Exclusion and redirection

[DESIGN PROPOSAL] Use a neutral reason code such as `age_scope`, `panel_context_mismatch`, `active_case_safety`, `support_unavailable`, or `schedule`. Do not store stigmatizing explanations.

[DESIGN PROPOSAL] If screening reveals an active need for help, stop collecting research detail and offer an approved independent support contact. Research staff must not improvise medical, legal, employment, school, or emergency advice.
