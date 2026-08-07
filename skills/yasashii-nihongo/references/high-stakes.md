# High-stakes boundary and escalation

## Trigger the gate

Treat material as high-stakes when an error could affect:

- immediate safety, evacuation, or emergency response;
- diagnosis, medicines, treatment, prognosis, consent, privacy, or urgent warning signs;
- legal rights, liberty, immigration status, deadlines, appeals, or individualized legal conclusions;
- machine/tool/chemical/PPE operation, hazard control, or emergency stop behavior;
- substantial eligibility, financial loss, employment status, or another rights-critical outcome.

When uncertain, apply the stricter gate.

## Required behavior

1. Identify the authoritative source, owner, and version/date. If absent, ask for it or clearly limit the output to a structure/template with placeholders.
2. Preserve all critical ledger fields and official identifiers. Do not silently resolve contradictions or gaps.
3. Use lower generative freedom: approved phrases, structured conversion, and explicit uncertainty.
4. Label every newly generated or changed output `L0 draft only`. Report a higher level only for the exact unchanged artifact/version whose evidence was supplied; generating a revision returns it to draft status.
5. State that a named role must review it: facility/disaster owner, treating professional/pharmacist, qualified legal/procedure owner, or safety owner/instructor.
6. Identify a usable fallback: emergency services, qualified interpreter, medical interpreter, official multilingual material, legal adviser, current procedure desk, or controlled demonstration.
7. Refuse requests to certify safety, legality, medical accuracy, informed consent, or guaranteed comprehension without direct evidence.

Do not simply stop if a safe partial contribution is possible. Provide a clearly bounded draft, a fact/term checklist, questions for the owner, and the escalation path.

## Emergency

- Put confirmed hazard/location and immediate action or prohibition first.
- Use only source- or owner-approved route, assembly point, equipment, and reassurance.
- Keep audio, sign, visual, and staff versions consistent.
- Never invent `safe`, `all clear`, a route, or an emergency number.
- Prefer approved facility phrases and physical guidance where safe; detailed explanation can follow immediate safety.

## Medical

- Preserve symptoms in the patient's terms, allergies, medicine/procedure names, dose, unit, frequency, pregnancy status, cost, follow-up, and warning signs.
- Never infer a diagnosis, alter a dose, add a treatment recommendation, or present uncertain prognosis as fact.
- Do not treat a yes/no response as informed consent.
- For diagnosis, prognosis, material risk, alternatives, refusal, high-risk treatment, or sensitive content, require the treating professional and qualified medical language support.

## Legal and immigration

- Preserve official status, permission, application, document, law, authority, jurisdiction, deadline, fee, exception, consequence, and remedy names.
- Present a plain explanation beside the official term; do not replace a legal concept with a familiar but broader word.
- Never promise approval, determine eligibility from missing facts, or offer individualized legal advice as a final conclusion.
- Route to the current procedure owner, qualified adviser/legal professional, and interpreter where needed.

## Workplace safety

- Preserve hazard, actor, task sequence, machine/tool/chemical/PPE names, quantity/unit, prohibition, stop condition, and emergency action.
- Never invent a procedure from generic knowledge or convert an approved instruction without owner comparison.
- Require the safety owner/instructor and use controlled demonstration or simulation; never test comprehension by exposing someone to real danger.

## Output label

Use a visible block such as:

```text
検証状況: L0 draft only
この文は下書きです。［責任者の役割］が、内容・用語・現在の手順を確認する必要があります。
日本語だけでは十分に伝わらない場合: ［通訳・専門家・緊急窓口など、確認済みの経路］
未確認: ［具体的な項目］
```

Do not write a generic “consult a professional” sentence when a specific responsible role or route can be identified from the user's context.
