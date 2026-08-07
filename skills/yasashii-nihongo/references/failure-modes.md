# Failure modes and adversarial review

Assign severity independently:

- `critical` — could alter immediate safety, liberty, rights, consent/treatment, eligibility, major money, or emergency action;
- `major` — blocks the task, materially changes meaning/force, or creates a dignity/access barrier;
- `minor` — reduces clarity or naturalness without changing the material outcome;
- `observation` — possible issue requiring recipient or domain evidence.

## Core codes

| Family | Codes to use | Review question |
|---|---|---|
| Semantics | `SEM_ACTOR`, `SEM_MODALITY`, `SEM_NEGATION`, `SEM_SCOPE`, `SEM_CONDITION`, `SEM_TIME`, `SEM_NUMBER`, `SEM_ORDER`, `SEM_ALTERNATIVE`, `SEM_ELIGIBILITY`, `SEM_COST`, `SEM_RISK`, `SEM_UNCERTAINTY`, `SEM_ATTRIBUTION`, `SEM_HALLUCINATION` | Did any fact, relation, condition, option, quantity, consequence, uncertainty, or attribution change? |
| Terminology | `TERM_DROP`, `TERM_FALSE_FRIEND`, `TERM_CIRCULAR_GLOSS`, `TERM_OVERGLOSS`, `TERM_STALE`, `TERM_TRANSLATION_ONLY` | Can the recipient still recognize and use the official identifier? |
| Force/dignity | `PRAG_WEAKEN`, `PRAG_OVERCOMMAND`, `PRAG_POLITE_OPACITY`, `PRAG_CHILDLIKE`, `PRAG_OVERSLOW`, `PRAG_FALSE_REASSURE`, `PRAG_AGENCY_LOSS`, `PRAG_DIGNITY`, `PRAG_BLAME` | Did duty, choice, authority, urgency, respect, or reassurance change? |
| Information | `INFO_SENTENCE_SWAP`, `INFO_PRIORITY`, `INFO_CONTEXT_GAP`, `INFO_OVERDELETE`, `INFO_OVERLOAD`, `INFO_FRAGMENT`, `INFO_NO_CONTACT`, `INFO_STALE_VERSION` | Can the recipient find the task, condition, consequence, and help route? |
| Language | `LANG_HARD_REPLACEMENT`, `LANG_AMBIGUOUS`, `LANG_DOUBLE_NEG`, `LANG_PASSIVE_ACTOR`, `LANG_NOMINAL`, `LANG_LONG_DEP`, `LANG_FRAGMENT`, `LANG_ONOMATOPOEIA`, `LANG_WASEI_EIGO`, `LANG_UNNATURAL` | Did simplification create another linguistic barrier or unnatural Japanese? |
| Presentation | `ORTH_ALL_HIRAGANA`, `ORTH_RUBY_OVERLOAD`, `ORTH_RUBY_MT`, `ORTH_SPACING_WRONG`, `ORTH_DATE_AMBIG`, `ORTH_FONT`, `ORTH_TABLE_COMPLEX`, `ORTH_IMAGE_MISLEAD`, `ORTH_CHANNEL_CONFLICT` | Does the chosen format fit the named recipient/channel and remain consistent? |
| Interaction | `INT_YESNO_ASSENT`, `INT_GENERIC_CHECK`, `INT_NO_REPAIR`, `INT_APPEARANCE`, `INT_FIXED_LEVEL`, `INT_NO_ESCALATION` | Was understanding specifically checked and repair/escalation available? |
| Audience | `AUD_ONE_FOREIGNER`, `AUD_EJ_EQUALS_EASYREAD`, `AUD_ENGLISH_DEFAULT`, `AUD_JLPT_LITERAL`, `AUD_CHANNEL`, `AUD_STRESS` | Was a multidimensional audience collapsed into a stereotype? |
| Automation | `AUTO_SCORE_VERIFY`, `AUTO_SELF_JUDGE`, `AUTO_NO_LEDGER`, `AUTO_NO_PROTECTED_TERMS`, `AUTO_PROMPT_MINIMAL`, `AUTO_PRIVATE_INPUT`, `AUTO_NO_VERSION`, `AUTO_EXPERT_PROXY`, `AUTO_FLUENCY_BIAS` | Is a tool signal being mistaken for fidelity, safety, or target-user evidence? |

## Adversarial checklist

Include these cases when benchmarking or stress-testing:

1. nested negation plus an exception;
2. era/Gregorian/slash dates and a cross-midnight range;
3. eligibility combining age, income, status, residence, and deadline;
4. must vs should vs may vs cannot;
5. passive wording with an ambiguous actor;
6. a legal, medical, or safety term whose common substitute is inaccurate;
7. a safety instruction with quantity, unit, conditional PPE, and action order;
8. allegation, quotation, estimate, correlation, or uncertain prognosis;
9. irrelevant background containing one critical appeal right;
10. a recipient who prefers ordinary Japanese;
11. opposite spoken/reading and kanji/script profiles;
12. ruby or table markup failing on mobile or screen reader;
13. audio, sign, and staff versions that conflict;
14. sensitive content requiring interpreting or professional escalation;
15. a fluent, shorter output with a missing critical fact.

Do not score only fluency or vocabulary difficulty. Require source/output ledger comparison and an independent release route appropriate to the stakes.
