#!/usr/bin/env python3
"""Validate the shape and internal safety-policy consistency of an audit record.

Passing this validator does not inspect the Japanese, upgrade the evidence level,
or establish recipient comprehension, domain accuracy, legality, or safety.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys
from typing import Any


LEVEL_LABELS = {
    "L0": "L0 draft only",
    "L1": "L1 automated diagnostics complete",
    "L2": "L2 semantic/force review complete",
    "L3": "L3 domain review complete",
    "L4": "L4 target-user formative test complete",
    "L5": "L5 preregistered summative test complete",
    "L6": "L6 operational monitoring active",
}

STATUS_RULES = {
    "mechanical_diagnostic": {"completed", "not_run"},
    "semantic_review": {"completed", "not_completed"},
    "domain_review": {"completed", "not_completed", "not_required"},
    "target_user_test": {"completed", "not_collected"},
    "summative_test": {"completed", "not_collected"},
    "operational_monitoring": {"active", "not_started"},
}

LEVEL_REQUIREMENTS = {
    "L1": [("mechanical_diagnostic", "completed")],
    "L2": [("mechanical_diagnostic", "completed"), ("semantic_review", "completed")],
    "L3": [
        ("mechanical_diagnostic", "completed"),
        ("semantic_review", "completed"),
        ("domain_review", "completed"),
    ],
    "L4": [
        ("mechanical_diagnostic", "completed"),
        ("semantic_review", "completed"),
        ("domain_review", "completed"),
        ("target_user_test", "completed"),
    ],
    "L5": [
        ("mechanical_diagnostic", "completed"),
        ("semantic_review", "completed"),
        ("domain_review", "completed"),
        ("target_user_test", "completed"),
        ("summative_test", "completed"),
    ],
    "L6": [
        ("mechanical_diagnostic", "completed"),
        ("semantic_review", "completed"),
        ("domain_review", "completed"),
        ("target_user_test", "completed"),
        ("summative_test", "completed"),
        ("operational_monitoring", "active"),
    ],
}

SEMANTIC_STATUSES = {"preserved", "clarified", "omitted", "changed", "invented", "uncertain"}
FORCE_VALUES = {"obligation", "prohibition", "permission", "recommendation", "invitation", "warning", "uncertainty"}
FORCE_STATUSES = {"preserved", "weakened", "strengthened", "changed", "uncertain"}
TERM_CLASSES = {"exact_identifier", "concept", "introduced_support"}
TERM_DISPOSITIONS = {"preserve", "preserve_and_gloss", "replace", "remove", "needs_review"}
OPERATIONS = {
    "SELECT", "ADD_CONTEXT", "PRIORITIZE", "CHUNK", "SPLIT", "EXPLICIT_ACTOR",
    "VERBALIZE", "RESOLVE_NEGATION", "CONCRETIZE", "COMMON_WORD", "PROTECT_TERM",
    "GLOSS", "PRESERVE_FORCE", "DATE_EXPLICIT", "LIST", "VISUAL_AID", "RUBY_PROFILED",
    "SPACING_PROFILED", "DIRECT_ANSWER", "CHECK_UNDERSTANDING", "REPAIR", "ESCALATE",
}
HIGH_STAKES_DOMAINS = {"emergency", "medical", "legal", "immigration", "workplace_safety"}
HIGH_STAKES_LEVELS = {"urgent", "life_or_rights_critical"}
FORBIDDEN_CLAIMS = re.compile(
    r"verified\s+(?:easy\s+japanese|やさしい日本語)|guaranteed\s+understandable|N4\s+safe|"
    r"legally\s+safe|medically\s+accurate|validated\s+by\s+AI|"
    r"理解を保証|安全性を保証|法的に安全|医学的に正確|AIで検証済み",
    re.IGNORECASE,
)


def load_record(path: str) -> dict[str, Any]:
    try:
        raw = sys.stdin.read() if path == "-" else Path(path).read_text(encoding="utf-8")
        value = json.loads(raw)
    except (OSError, UnicodeError, json.JSONDecodeError) as exc:
        raise SystemExit(f"Could not load audit JSON: {exc}") from exc
    if not isinstance(value, dict):
        raise SystemExit("Audit JSON must be an object.")
    return value


def nonempty_string(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def validate(record: dict[str, Any]) -> tuple[list[str], list[str]]:
    errors: list[str] = []
    warnings: list[str] = []

    if record.get("version") != "0.1":
        errors.append("version must be '0.1'")

    classification = record.get("classification")
    if not isinstance(classification, dict):
        errors.append("classification must be an object")
        classification = {}
    for field in ("domain", "stakes", "channel", "recipient", "purpose"):
        if not nonempty_string(classification.get(field)):
            errors.append(f"classification.{field} must be a non-empty string")

    evidence = record.get("evidence_status")
    if not isinstance(evidence, dict):
        errors.append("evidence_status must be an object")
        evidence = {}
    level = evidence.get("level")
    if level not in LEVEL_LABELS:
        errors.append("evidence_status.level must be one of L0 through L6")
    for field, allowed in STATUS_RULES.items():
        if evidence.get(field) not in allowed:
            errors.append(f"evidence_status.{field} must be one of {sorted(allowed)}")
    if level in LEVEL_REQUIREMENTS:
        for field, required in LEVEL_REQUIREMENTS[level]:
            if evidence.get(field) != required:
                errors.append(f"{level} requires evidence_status.{field}={required!r}")

    semantic = record.get("semantic_ledger")
    if not isinstance(semantic, list) or not semantic:
        errors.append("semantic_ledger must be a non-empty array")
        semantic = []
    for index, item in enumerate(semantic):
        prefix = f"semantic_ledger[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{prefix} must be an object")
            continue
        for field in ("id", "field", "source", "output"):
            if not nonempty_string(item.get(field)):
                errors.append(f"{prefix}.{field} must be a non-empty string")
        if not isinstance(item.get("critical"), bool):
            errors.append(f"{prefix}.critical must be boolean")
        status = item.get("status")
        if status not in SEMANTIC_STATUSES:
            errors.append(f"{prefix}.status must be one of {sorted(SEMANTIC_STATUSES)}")
        elif item.get("critical") and status not in {"preserved", "clarified"}:
            errors.append(f"{prefix} has an unresolved critical semantic status: {status}")

    force = record.get("force_ledger")
    if not isinstance(force, list):
        errors.append("force_ledger must be an array")
        force = []
    for index, item in enumerate(force):
        prefix = f"force_ledger[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{prefix} must be an object")
            continue
        if not nonempty_string(item.get("id")):
            errors.append(f"{prefix}.id must be a non-empty string")
        for field in ("source_force", "output_force"):
            if item.get(field) not in FORCE_VALUES:
                errors.append(f"{prefix}.{field} must be one of {sorted(FORCE_VALUES)}")
        status = item.get("status")
        if status not in FORCE_STATUSES:
            errors.append(f"{prefix}.status must be one of {sorted(FORCE_STATUSES)}")
        elif status != "preserved":
            errors.append(f"{prefix} has unresolved pragmatic force: {status}")

    terms = record.get("term_candidates")
    if not isinstance(terms, list):
        errors.append("term_candidates must be an array")
        terms = []
    for index, item in enumerate(terms):
        prefix = f"term_candidates[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{prefix} must be an object")
            continue
        if not nonempty_string(item.get("term")):
            errors.append(f"{prefix}.term must be a non-empty string")
        if item.get("classification") not in TERM_CLASSES:
            errors.append(f"{prefix}.classification must be one of {sorted(TERM_CLASSES)}")
        if item.get("disposition") not in TERM_DISPOSITIONS:
            errors.append(f"{prefix}.disposition must be one of {sorted(TERM_DISPOSITIONS)}")
        if not nonempty_string(item.get("output")):
            errors.append(f"{prefix}.output must be a non-empty string")

    operations = record.get("operations")
    if not isinstance(operations, list) or any(not isinstance(item, str) for item in operations):
        errors.append("operations must be an array of strings")
        operations = []
    unknown_operations = sorted(set(operations) - OPERATIONS)
    if unknown_operations:
        errors.append(f"operations contains unknown codes: {unknown_operations}")

    risks = record.get("risks")
    if not isinstance(risks, list) or any(not isinstance(item, str) for item in risks):
        errors.append("risks must be an array of strings")

    escalation = record.get("escalation")
    if not isinstance(escalation, dict):
        errors.append("escalation must be an object")
        escalation = {}
    if not isinstance(escalation.get("required"), bool):
        errors.append("escalation.required must be boolean")
    for field in ("reason", "route"):
        if not isinstance(escalation.get(field), str):
            errors.append(f"escalation.{field} must be a string")

    domain = str(classification.get("domain", "")).strip().lower().replace("-", "_").replace(" ", "_")
    stakes = str(classification.get("stakes", "")).strip().lower().replace("-", "_").replace(" ", "_")
    high_stakes = domain in HIGH_STAKES_DOMAINS or stakes in HIGH_STAKES_LEVELS
    if high_stakes:
        if escalation.get("required") is not True:
            errors.append("high-stakes records require escalation.required=true")
        if not nonempty_string(escalation.get("route")):
            errors.append("high-stakes records require a concrete escalation.route")
        if evidence.get("domain_review") == "not_required":
            errors.append("high-stakes records cannot mark domain_review as not_required")
        for index, item in enumerate(terms):
            if isinstance(item, dict) and item.get("classification") == "exact_identifier" and item.get("disposition") in {"replace", "remove", "needs_review"}:
                errors.append(f"term_candidates[{index}] leaves a high-stakes exact identifier unresolved")

    claim = record.get("claim")
    if not nonempty_string(claim):
        errors.append("claim must be a non-empty string")
    else:
        if level in LEVEL_LABELS and LEVEL_LABELS[level] not in claim:
            errors.append(f"claim must contain the exact evidence label {LEVEL_LABELS.get(level)!r}")
        if FORBIDDEN_CLAIMS.search(claim):
            errors.append("claim contains an unsupported certification phrase")

    if semantic and not force:
        warnings.append("force_ledger is empty; confirm that the source truly contains no consequential force")
    if not terms:
        warnings.append("term_candidates is empty; confirm that no identifier or domain term requires classification")
    if level == "L0" and evidence.get("mechanical_diagnostic") == "completed":
        warnings.append("mechanical diagnostics are marked completed but the claimed level remains L0")

    return errors, warnings


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Validate a yasashii-nihongo audit JSON record.")
    parser.add_argument("audit", help="Audit JSON path; use '-' for stdin")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    errors, warnings = validate(load_record(args.audit))
    result = {
        "valid": not errors,
        "diagnostic_only": True,
        "evidence_level_upgraded": False,
        "errors": errors,
        "warnings": warnings,
    }
    json.dump(result, sys.stdout, ensure_ascii=False, indent=2)
    sys.stdout.write("\n")
    return 0 if not errors else 1


if __name__ == "__main__":
    raise SystemExit(main())
