# Evaluation and audit records

## Evidence ladder

Use only the strongest stage actually completed:

| Label | Meaning |
|---|---|
| `L0 draft only` | A draft exists; no stronger check is claimed. |
| `L1 automated diagnostics complete` | Artifact-integrity or surface diagnostics ran. |
| `L2 semantic/force review complete` | A competent reviewer compared semantic and pragmatic-force ledgers. |
| `L3 domain review complete` | The appropriate current domain/procedure owner reviewed it. |
| `L4 target-user formative test complete` | Representative intended users completed a documented formative task test. |
| `L5 preregistered summative test complete` | A prespecified comparative or outcome evaluation was completed. |
| `L6 operational monitoring active` | The released artifact has an active monitoring/correction process. |

These stages are cumulative only when their prerequisite evidence actually exists. Do not shorten them to “verified.” Report the population, task, artifact/source version, reviewer, date, and completed level instead.

## What each check establishes

- **Mechanical diagnostic** detects surface issues such as missing numeric tokens, term strings, placeholders, or inconsistent sections. It does not prove meaning or comprehension.
- **Semantic/force review** checks source/output fidelity. It does not prove the intended recipient can use the result.
- **Domain review** checks current procedure and specialized accuracy. It does not replace target-user evidence.
- **Target-user testing** observes relevant people finding, explaining, deciding, acting, distinguishing force, recalling an identifier, repairing, and reporting dignity/agency.
- **Operational monitoring** observes questions, errors, abandonment, corrections, escalations, complaints, incidents, and source changes after release.

Do not use `分かりますか` alone. Prefer an explanation, selection, form step, route choice, demonstration, or teach-back appropriate to the task. Do not use native experts or highly proficient speakers as proxies for a differently defined target population.

## Machine-readable audit record

Use this shape with `scripts/validate_audit.py`:

```json
{
  "version": "0.1",
  "classification": {
    "domain": "routine_administration",
    "stakes": "consequential",
    "channel": "written_one_way",
    "recipient": "Named recipient profile",
    "purpose": "Complete an application correctly"
  },
  "evidence_status": {
    "level": "L0",
    "mechanical_diagnostic": "not_run",
    "semantic_review": "not_completed",
    "domain_review": "not_completed",
    "target_user_test": "not_collected",
    "summative_test": "not_collected",
    "operational_monitoring": "not_started"
  },
  "semantic_ledger": [
    {
      "id": "S1",
      "field": "deadline",
      "source": "2026-09-01 17:00",
      "output": "2026年9月1日 17時まで",
      "critical": true,
      "status": "preserved"
    }
  ],
  "force_ledger": [
    {
      "id": "F1",
      "source_force": "obligation",
      "output_force": "obligation",
      "status": "preserved"
    }
  ],
  "term_candidates": [
    {
      "term": "在留カード",
      "classification": "exact_identifier",
      "disposition": "preserve_and_gloss",
      "output": "在留カード（説明）"
    }
  ],
  "operations": ["PRIORITIZE", "PRESERVE_FORCE", "DATE_EXPLICIT"],
  "risks": [],
  "escalation": {
    "required": false,
    "reason": "",
    "route": ""
  },
  "claim": "L0 draft only"
}
```

The validator checks record shape and safety-policy consistency. It does not inspect the Japanese or upgrade the evidence level.

## Target-user evaluation contract

Before testing, record artifact/source version, intended and excluded populations, channel/device, required outcome, critical fields, term candidates, comparison condition, primary endpoint, stop rules, and analysis plan. Report critical-fact accuracy, task completion, assistance/repair, force interpretation, respect/agency, open misunderstandings, and subgroup limitations separately.

Use small formative rounds to discover problems. Choose any summative sample size from the actual endpoint, comparison design, expected effect, user clusters, and desired precision/power; do not invent a universal participant threshold.

For emergency and safety work, use controlled simulations with stop rules. For medical/legal studies, use hypothetical or de-identified material unless an approved real-world protocol exists. Passing may mean correctly detecting that Japanese is insufficient and escalating.
