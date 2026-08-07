# Domain profiles, protected terms, and escalation

## Shared profile contract

[DESIGN PROPOSAL] Every transformation profile must define:

```yaml
profile_id:
recipient:
purpose:
channel:
stakes:
source_of_truth:
required_outcome:
semantic_invariants:
pragmatic_force:
protected_terms:
allowed_operations:
forbidden_operations:
presentation:
validation:
fallback:
```

[SOURCED SYNTHESIS S02, S04, S05, S12, S27, S29] Profiles control heuristics; they never authorize changes to material facts, obligations, rights, risk, uncertainty, eligibility, cost, or recipient agency.

## P01 — Immediate emergency evacuation

- Evidence: `[SOURCED SYNTHESIS S10, S12]`
- Purpose: move people to safety or keep them safely in place during fire, earthquake, smoke, or another defined immediate threat.
- Channel: live speech, public address, signage, flipboard, pictogram, map, gesture.
- Stakes: life-critical; severe time pressure.
- Information order: hazard/location → action/prohibition → route/leader → reassurance/next update.
- Protected concepts: exact hazard, exact unsafe/safe area, whether to evacuate or remain, prohibited route/equipment, responsible leader, timing.
- Allowed language: reviewed short templates; explicit action; repeated time/place/action; consistent visual and audio versions.
- Forbidden operations: invented reassurance; unverified “safe”; detailed explanation before action; replacing a facility-specific route; inconsistent channels.
- Validation: facility owner/fire-safety professional; drill with representative users; audibility/visibility; action observation.
- Fallback: guide physically where safe; pictograms/maps; multilingual standard announcements; emergency services.

[SOURCED S12] Detailed mother-language or translation-assisted explanation is more appropriate after immediate safety is secured than during the first evacuation instruction.

## P02 — Disaster shelter and recovery information

- Evidence: `[SOURCED SYNTHESIS S04, S10, S12]`
- Purpose: support shelter entry, food/water, health, registration, transport, utilities, and later assistance.
- Channel: notice, bulletin, radio, in-person desk, website.
- Stakes: high, but often more time is available than during evacuation.
- Information order: current status → who/where/when → what to bring/do → quantity/limits → next update/contact.
- Protected terms: shelter name, municipality, dates/times, quantities, eligibility, registration, evacuation order/status, hazard names, benefit/application names.
- Presentation: one update time per notice; large heading; map or picture; ruby/spacing by profile; retain official terms with gloss.
- Validation: disaster office + target residents; ensure outdated notices are removed or visibly superseded.
- Fallback: multilingual disaster desk, interpreter, official hazard map, emergency broadcast.

## P03 — Routine administrative notice

- Evidence: `[SOURCED SYNTHESIS S02, S03, S04, S07, S08]`
- Purpose: complete an application, attend an appointment, submit documents, understand a routine service, or contact an office.
- Channel: letter, email, website, form instructions.
- Stakes: low to consequential; missed deadlines can affect benefits or status.
- Information order: why recipient received this → required/optional action → deadline → place/method → documents/cost → consequence → contact.
- Protected terms: program/form name, office, legal deadline, eligibility, required documents, fees, consequence, appeal/reconsideration path.
- Allowed operations: remove institutional history; split procedures; add assumed system knowledge; use checklist/table; preserve term + gloss.
- Forbidden operations: convert eligibility to a promise; omit consequences or appeal; make optional steps mandatory; infer the recipient's status.
- Validation: procedure owner; target resident task test using the actual form and device.
- Fallback: ordinary Japanese source, multilingual version, desk/phone assistance, interpreter where available.

## P04 — Immigration and residence procedure

- Evidence: `[SOURCED SYNTHESIS S07, S08, S09]`
- Purpose: explain residence status, application, document, permission, notification, deadline, or contact.
- Channel: notice, form guidance, counter conversation.
- Stakes: rights- and status-consequential.
- Protected terms: official status/permission/document/application names, statutory deadline, period of stay, re-entry conditions, fee, issuing authority, consequence.
- Presentation: say and show the official Japanese term; pronounce slowly if needed; provide a plain explanation; show where it appears on the form.
- Forbidden operations: substitute `visa` for a distinct legal concept without owner approval; promise approval; omit exceptions, expiry, or jurisdiction.
- Validation: current procedure owner and source date; target-user task test.
- Fallback: ISA multilingual information, qualified adviser/interpreter, case-specific counter support.

## P05 — Medical access and routine clinical interaction

- Evidence: `[SOURCED SYNTHESIS S05, S29, S30, S31, S32]`
- Purpose: registration, history-taking, routine examination instructions, medication logistics, payment, navigation, and checking understanding.
- Channel: live interaction plus written/visual aids.
- Stakes: variable; can rapidly become life-critical.
- Protected information: symptoms in the patient's own terms, allergies, medicines/dose/frequency, pregnancy, test/treatment identity, cost, follow-up, emergency warning signs.
- Allowed operations: short direct questions; body diagram; show medicine/equipment; repeat-back; numeric schedule; interpreter coordination.
- Forbidden operations: guessing symptoms; converting uncertainty to diagnosis; replacing a drug/procedure name; relying on yes/no assent as informed consent; using family/friends as default interpreters for complex or sensitive content.
- Validation: clinician/pharmacist/nurse as appropriate; patient teach-back; translated or interpreted support for complex content.
- Fallback: qualified medical interpreter, approved multilingual documents, remote interpretation, postpone non-urgent decisions until adequate communication is available.

## P06 — Medical consent, diagnosis, prognosis, and high-risk treatment

- Evidence: `[SOURCED SYNTHESIS S05, S29, S30]`
- Purpose: support informed decision-making, not merely obtain agreement.
- Stakes: life-, health-, privacy-, and autonomy-critical.
- Protected information: diagnosis and differential/uncertainty; purpose; material benefits/risks; alternatives including no treatment; costs; consequences; opportunity to ask/decline; consent status.
- Allowed operations: Plain Japanese intermediate; chunking; visual risk explanation; teach-back; interpreted dialogue; translated consent support.
- Forbidden operations: Easy-Japanese-only consent when comprehension is doubtful; deletion of material risk; persuasive framing; false reassurance; clinician-free automated advice.
- Validation: treating professional + qualified medical interpreter/translation path + patient teach-back documented under institutional policy.
- Fallback: stop and secure appropriate language support except where emergency law/policy authorizes immediate care.

## P07 — Legal orientation and rights

- Evidence: `[SOURCED SYNTHESIS S13, S27]`
- Purpose: orient a person to terminology, possible routes, deadlines, rights, and where to obtain advice.
- Channel: glossary, scenario page, triage conversation.
- Stakes: rights-, liberty-, family-, housing-, employment-, or financial-critical.
- Protected terms: named right/remedy/procedure, court/agency, limitation/deadline, burden/standard where relevant, eligibility, effect of signing or waiver.
- Presentation: official term + approximate explanation + explicit scope limitation + professional contact.
- Forbidden operations: individualized conclusion, guaranteed outcome, removal of exceptions, advice to sign/waive/plead, or presenting approximate glossary language as the law itself.
- Validation: current official source and legal professional for case-specific material.
- Fallback: Legal Terrace or other authorized legal service, multilingual consultation, lawyer/interpreter.

[SOURCED S27] The Legal Terrace glossary itself warns that details may be omitted for understandability and directs unresolved problems to consultation; this is the model for boundary disclosure.

## P08 — School/family communication

- Evidence: `[SOURCED SYNTHESIS S17, S18]`
- Purpose: let guardians understand events, materials, health/safety, required/optional actions, and deadlines.
- Channel: school notice, app message, meeting conversation.
- Stakes: routine to child-safety consequential.
- Protected information: whether action is required, who acts, child/guardian responsibility, date/time, items, cost, permission/consent, consequence, contact.
- Risk: polite, indirect, or collective forms may be interpreted with different force; cultural background knowledge about school routines cannot be assumed.
- Presentation: explicitly label `must`, `please`, `optional`, and `school will`; use checklist and examples; explain terms such as parent-teacher meeting or school lunch procedure.
- Validation: school owner + guardians from intended language backgrounds completing the real task.
- Fallback: multilingual liaison, interpreter, phone/in-person explanation, ordinary source.

## P09 — Employment, labour rights, and workplace administration

- Evidence: `[SOURCED SYNTHESIS S28]`
- Purpose: explain hiring, wages, hours, leave, transfer, termination, insurance, harassment, and work rules.
- Channel: contract explanation, handbook, HR conversation, glossary.
- Stakes: financial and rights-consequential.
- Protected terms: contract type, wage/allowance/deduction, hours/overtime, leave, dismissal/retirement, insurance, harassment, complaint, legal/collective agreement, residence-status relationship.
- Presentation: official term + definition + concrete example; distinguish law, contract, company rule, request, and recommendation.
- Forbidden operations: weaken legal/contract rights; convert company preference into legal obligation; omit deductions; substitute a familiar term for a legally distinct term.
- Validation: HR/legal/labour specialist + worker task/comprehension testing.
- Fallback: multilingual labour consultation, union/adviser, interpreter, authoritative contract.

## P10 — Workplace safety instruction

- Evidence: `[SOURCED SYNTHESIS S12, S28, S33]`
- Purpose: prevent injury during machinery, chemicals, heat, heights, vehicles, protective equipment, and emergencies.
- Channel: induction, toolbox talk, sign, manual, demonstration.
- Stakes: life- and injury-critical.
- Protected terms: hazard, machine/chemical name, PPE, prohibited action, lockout/shutdown, distance, quantity, temperature, emergency stop/report path.
- Presentation: demonstrate; show actual object; image + short imperative; ask worker to demonstrate back; preserve technical labels workers will see.
- Forbidden operations: replace a precise safety term with an imprecise familiar word; introduce onomatopoeia as the only symptom/hazard description; omit conditions; rely on LLM self-rating.
- Validation: safety owner + multilingual/domain review + observed action test in a controlled setting.
- Fallback: multilingual safety material, trained interpreter/instructor, stop-work authority.

## P11 — News and public information

- Evidence: `[SOURCED SYNTHESIS S02, S13, S16]`
- Purpose: support understanding of current public information while preserving attribution, uncertainty, chronology, and public-interest context.
- Channel: article, caption, audio, explainer.
- Stakes: variable; can include disaster, health, politics, or finance.
- Protected information: who said/reported what, date, location, numbers, comparison base, uncertainty, allegation/status, source attribution.
- Presentation: headline that does not overclaim; chronological chunks; glossary; ruby; original/related source links.
- Forbidden operations: remove attribution; turn allegation into fact; omit denominator; simplify uncertainty into certainty; editorialize.
- Validation: journalist/editor + language specialist; correction/version process.
- Fallback: original article, multilingual public broadcaster, source documents.

## P12 — Everyday spoken interaction

- Evidence: `[SOURCED SYNTHESIS S05, S14, S19]`
- Purpose: solve a concrete interaction such as directions, shopping, transport, neighbourhood, appointment, or service question.
- Channel: live conversation.
- Stakes: usually low, but context can reveal higher stakes.
- Method: listen → acknowledge → answer → one chunk → observe → specific check → repair.
- Protected information: requested object/place/time/price and the person's stated preference.
- Register: adult polite; natural pace adjusted from feedback; no random English; no appearance-based assumptions.
- Validation: interaction success and recipient response.
- Fallback: write/draw/show/map/translation app with privacy caution; ask preferred language; find staff support.

## Cross-domain protected-term rule

[SOURCED SYNTHESIS S02, S04, S09, S27, S28, S29, S34] Protect a difficult term when one or more conditions apply:

1. The recipient will see or hear the exact term on a form, sign, medicine, machine, card, decision, or later interaction.
2. The term has a legal, medical, safety, financial, or procedural distinction that a synonym would blur.
3. The recipient must search, ask about, remember, or repeat the term.
4. The source owner requires it.

[DESIGN PROPOSAL] Render as:

```text
official term（reading）〈short explanation for this context〉
```

[DESIGN PROPOSAL] If a short explanation cannot remain accurate, keep the term and escalate rather than inventing a false-simple definition.

## Cross-domain escalation triggers

[SOURCED SYNTHESIS S05, S12, S27, S29] Escalate when:

- the recipient says or demonstrates that Japanese is insufficient;
- a material misunderstanding persists after one or two repair attempts;
- the communication concerns informed consent, diagnosis/prognosis, criminal/family/immigration rights, waivers, major financial commitments, or immediate safety;
- there is no authoritative current source;
- critical ambiguity or contradiction remains;
- the transformation would need to delete a material exception to stay “easy”;
- privacy or sensitivity makes an external tool inappropriate;
- the communicator cannot answer the recipient's question accurately.

[DESIGN PROPOSAL] An escalation is a successful safety action, not a failure of やさしい日本語.
