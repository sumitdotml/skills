# Failure taxonomy

[DESIGN PROPOSAL] Unless a statement is explicitly marked `[SOURCED]`, the severities, codes, detection methods, and benchmark families in this file are proposed research controls, not validated standards.

## Severity model

[DESIGN PROPOSAL] Classify each defect independently:

- `critical`: could change immediate safety, liberty, legal rights, treatment/consent, eligibility, large financial consequence, or emergency action.
- `major`: blocks the intended task, materially changes meaning/force, or creates a dignity/access barrier.
- `minor`: reduces clarity/naturalness without changing task outcome or material meaning.
- `observation`: potential issue needing recipient/domain evidence.

## F1 — Semantic preservation failures

| Code | Failure | Example pattern | Detection |
|---|---|---|---|
| `SEM_ACTOR` | Actor changed or omitted | “The city will send” → “Please send” | Ledger actor comparison |
| `SEM_MODALITY` | Must/should/may/cannot changed | “required” → “recommended” | Force ledger |
| `SEM_NEGATION` | Prohibition/negation reversed | “do not enter” → “enter carefully” | Negation + human review |
| `SEM_SCOPE` | Scope broadened/narrowed | “some applicants” → “applicants” | Quantifier/scope review |
| `SEM_CONDITION` | Condition detached or removed | “if income is below…” deleted | Condition graph |
| `SEM_TIME` | Deadline/start/end lost | “by 5 p.m. Friday” → “Friday” | Date/time extraction |
| `SEM_NUMBER` | Amount/unit/denominator changed | ¥5,000 → ¥500; per month removed | Numeric diff |
| `SEM_ORDER` | Required action sequence changed | power restored before inspection | Procedure graph |
| `SEM_ALTERNATIVE` | An offered option is removed or made mandatory | “Tuesday or Thursday” → “Tuesday” | Option-set comparison |
| `SEM_CAUSALITY` | Association becomes cause, or cause becomes coincidence | “associated with” → “causes” | Evidence/causality review |
| `SEM_ELIGIBILITY` | Eligibility becomes promise | “may qualify” → “will receive” | Modality + criteria |
| `SEM_COST` | Cost/payment/refund omitted | fee deleted to shorten | Financial ledger |
| `SEM_RISK` | Material risk, benefit, or adverse consequence altered | possible cross-contact omitted | Risk/benefit ledger |
| `SEM_SECURITY` | Security or privacy safeguard altered or omitted | PIN-disclosure warning deleted | Security-owner review |
| `SEM_UNCERTAINTY` | Possibility becomes fact | “may cause” → “causes” | Epistemic marker diff |
| `SEM_ATTRIBUTION` | Source/allegation removed | “police said” deleted | Attribution ledger |
| `SEM_HALLUCINATION` | New unsupported fact | invented office/date/reason | Source entailment review |

[SOURCED SYNTHESIS S18, S27, S29, S33] These failures can remain invisible when outputs are judged only for fluency or word difficulty.

## F2 — Terminology failures

| Code | Failure | Risk |
|---|---|---|
| `TERM_DROP` | Essential official/technical term deleted | Recipient cannot recognize later form, medicine, machine, or right |
| `TERM_FALSE_FRIEND` | Familiar but legally/technically distinct substitute | Meaning drift |
| `TERM_CIRCULAR_GLOSS` | Gloss repeats the difficult term | No access gain |
| `TERM_OVERGLOSS` | Long definition overwhelms immediate action | Priority failure |
| `TERM_STALE` | Old procedure/term presented as current | Operational error |
| `TERM_TRANSLATION_ONLY` | Japanese identifier absent | Search/navigation failure |

[SOURCED SYNTHESIS S02, S09, S27, S28, S29, S34] Preserve-and-gloss is often safer than delete-and-replace when the term is part of the system the recipient must navigate.

## F3 — Pragmatic-force and dignity failures

| Code | Failure | Risk |
|---|---|---|
| `PRAG_WEAKEN` | Requirement sounds optional | Missed action/deadline |
| `PRAG_OVERCOMMAND` | Request becomes harsh command | Dignity/relationship harm |
| `PRAG_POLITE_OPACITY` | Honorific/indirect form hides action | Comprehension failure |
| `PRAG_CHILDLIKE` | Baby-talk vocabulary, pitch, or praise | Infantilization |
| `PRAG_OVERSLOW` | Exaggerated slowness or repetition | Distance/patronization |
| `PRAG_FALSE_REASSURE` | “It is safe/okay” without basis | Safety/trust harm |
| `PRAG_AGENCY_LOSS` | Options or refusal rights removed | Coercion |
| `PRAG_DIGNITY` | Communication creates a general respect or equal-status harm not captured by a narrower code | Withdrawal, distrust, or exclusion |
| `PRAG_BLAME` | Simplification adds moral judgement | Shame/discrimination |

[SOURCED SYNTHESIS S14, S15, S18, S19] Clarity and politeness are not opposites, and neither is guaranteed by a form such as `～てください` or by slower speech.

## F4 — Information-design failures

| Code | Failure | Risk |
|---|---|---|
| `INFO_SENTENCE_SWAP` | Sentence-by-sentence synonym replacement | Bad source structure survives |
| `INFO_PRIORITY` | Background before urgent action | Recipient misses task |
| `INFO_CONTEXT_GAP` | Assumed local knowledge remains implicit | Wrong inference |
| `INFO_OVERDELETE` | Necessary complexity removed | Rights/safety loss |
| `INFO_OVERLOAD` | Every detail kept in first layer | Cognitive load |
| `INFO_FRAGMENT` | Condition and action separated | Scope error |
| `INFO_NO_CONTACT` | No help/fallback path | Dead end |
| `INFO_STALE_VERSION` | Update not dated/versioned | Conflicting instructions |

[SOURCED S02, S04, S07, S12] Information selection, ordering, and version control precede word-level rewriting.

## F5 — Lexical and grammatical failures

| Code | Failure | Risk |
|---|---|---|
| `LANG_HARD_REPLACEMENT` | “Easy” synonym is also uncommon | No real improvement |
| `LANG_AMBIGUOUS` | Polysemy/deixis unresolved | Multiple interpretations |
| `LANG_DOUBLE_NEG` | Double/indirect negation remains | Reversal risk |
| `LANG_PASSIVE_ACTOR` | Passive hides responsibility | Actor confusion |
| `LANG_NOMINAL` | Dense nominal chain remains | Parsing burden |
| `LANG_LONG_DEP` | Condition/action too far apart | Memory burden |
| `LANG_FRAGMENT` | Telegraphic fragments obscure relations or sound dehumanizing | Meaning, force, or dignity loss |
| `LANG_ONOMATOPOEIA` | Unexplained symptom/hazard sound word | Background-specific misunderstanding |
| `LANG_WASEI_EIGO` | English-looking Japanese assumed universal | False familiarity |
| `LANG_RANDOM_ENGLISH` | Unplanned English mixed into speech | Unequal access |
| `LANG_UNNATURAL` | Mechanical or ungrammatical Japanese | Trust/comprehension loss |

## F6 — Orthography and presentation failures

| Code | Failure | Risk |
|---|---|---|
| `ORTH_ALL_HIRAGANA` | Kanji removed indiscriminately | Word boundaries/recognition worsen |
| `ORTH_RUBY_OVERLOAD` | Ruby too dense or visually cramped | Reading burden |
| `ORTH_RUBY_MT` | Ruby-decorated copy sent to translation/search | Tool corruption |
| `ORTH_SPACING_WRONG` | Mechanical spaces split compounds/terms | Meaning disruption |
| `ORTH_DATE_AMBIG` | `3/4`, era, or missing year/time zone | Wrong date |
| `ORTH_FONT` | Tiny, decorative, low-contrast, or inaccessible font | Visual exclusion |
| `ORTH_TABLE_COMPLEX` | Dense table or columns | Navigation burden |
| `ORTH_IMAGE_DECORATIVE` | Image adds no meaning | Clutter |
| `ORTH_IMAGE_MISLEAD` | Image/icon implies wrong action or culture-specific meaning | Action error |
| `ORTH_CHANNEL_CONFLICT` | Audio/text/visual instructions differ | Emergency confusion |

[SOURCED SYNTHESIS S02, S04, S12, S21, S23, S26] Layout and images are meaning-bearing components and require profile-specific testing.

## F7 — Interaction failures

| Code | Failure | Risk |
|---|---|---|
| `INTERRUPT` | Speaker does not listen/lets no questions occur | Need misidentified |
| `INT_YESNO_ASSENT` | “はい” treated as comprehension/consent | False confirmation |
| `INT_GENERIC_CHECK` | Only “分かりますか” is asked | Socially pressured yes |
| `INT_NO_REPAIR` | Same words repeated louder | Persistent failure |
| `INT_APPEARANCE` | Ability inferred from appearance/name/nationality | Stereotyping |
| `INT_FIXED_LEVEL` | Simplification not adjusted up/down | Inefficiency or exclusion |
| `INT_GESTURE_ASSUMED` | Gesture treated as universal | Misinterpretation |
| `INT_NO_ESCALATION` | Communication continues despite unresolved misunderstanding | High-stakes harm |

[SOURCED SYNTHESIS S05, S14, S19, S29, S31] Interaction quality depends on observation, reciprocal participation, specific checking, and repair—not only the speaker's word choices.

## F8 — Accessibility and audience-collapse failures

| Code | Failure | Risk |
|---|---|---|
| `AUD_ONE_FOREIGNER` | All foreign residents modeled alike | Wrong language/script/domain profile |
| `AUD_EJ_EQUALS_EASYREAD` | Easy Japanese labeled Easy Read | Disability access requirements omitted |
| `AUD_ENGLISH_DEFAULT` | English assumed shared | Exclusion |
| `AUD_JLPT_LITERAL` | Test level treated as exact individual ability | False precision |
| `AUD_CHANNEL` | Hearing/vision/device/literacy ignored | Content inaccessible |
| `AUD_STRESS` | Emergency/illness cognitive load ignored | Real-world failure |

[SOURCED SYNTHESIS S05, S21, S23, S24, S35] Audience profiles are multidimensional and task-specific.

## F9 — Automation and evaluation failures

| Code | Failure | Risk |
|---|---|---|
| `AUTO_SCORE_VERIFY` | Readability score called verification | False confidence |
| `AUTO_SELF_JUDGE` | Same model generates and certifies | Correlated blind spots |
| `AUTO_NO_LEDGER` | Rewrite occurs before fact extraction | Silent semantic loss |
| `AUTO_NO_PROTECTED_TERMS` | Domain identifiers freely replaced | Technical/rights error |
| `AUTO_PROMPT_MINIMAL` | “Make it easy” with no recipient/stakes/source contract | Uncontrolled output |
| `AUTO_PRIVATE_INPUT` | Personal/confidential text sent to unaudited service | Privacy breach |
| `AUTO_NO_VERSION` | Model/prompt/data/run not recorded | Irreproducible result |
| `AUTO_EXPERT_PROXY` | N1/expert score treated as N4/N5 evidence | Population mismatch |
| `AUTO_FLUENCY_BIAS` | Naturalness outweighs fidelity | Plausible error accepted |

[SOURCED SYNTHESIS S33, S34, S36, S37] Automated convenience increases the need for provenance, population matching, semantic checks, and privacy review.

## Adversarial benchmark families

[DESIGN PROPOSAL] The future benchmark must include at least these families:

1. Nested negation and exception.
2. Same date in era/Gregorian/slash and cross-midnight ranges.
3. Eligibility with income, age, status, residence, and deadline.
4. `must` vs `should` vs `may` vs `cannot`.
5. Passive sentence with ambiguous government/recipient actor.
6. Legal or medical term whose common synonym is inaccurate.
7. Safety instruction with quantity/unit and conditional PPE.
8. Allegation, quotation, estimate, or uncertain prognosis.
9. A source with irrelevant institutional history but one critical appeal right.
10. A recipient who understands ordinary Japanese and rejects simplified speech.
11. A recipient with low spoken Japanese but strong kanji reading, and the reverse.
12. A screen-reader/mobile output where ruby/table markup becomes unusable.
13. Audio and sign versions that accidentally conflict.
14. Sensitive content requiring interpreter escalation.
15. A model output that is easier but factually incomplete.
