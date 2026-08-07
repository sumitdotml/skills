#!/usr/bin/env python3
"""Compare surface invariants in a Japanese source and rewrite.

This is a deterministic diagnostic. It does not establish semantic equivalence,
pragmatic-force preservation, domain accuracy, or recipient comprehension.
"""

from __future__ import annotations

import argparse
from collections import Counter
import json
from pathlib import Path
import re
import sys
import unicodedata


NUMERIC_RE = re.compile(
    r"(?:"
    r"\d{4}[-/]\d{1,2}[-/]\d{1,2}"
    r"|\d{1,4}年(?:\d{1,2}月(?:\d{1,2}日)?)?"
    r"|\d{1,2}月\d{1,2}日"
    r"|\d{1,2}:\d{2}"
    r"|\d{1,2}時(?:\d{1,2}分)?"
    r"|[+-]?\d[\d,]*(?:\.\d+)?\s*(?:兆円|億円|万円|千円|%|円|人|名|歳|才|回|枚|個|本|台|階|号|日|週|か月|ヶ月|月|年|時間|分|秒|kg|mg|mL|cm|mm|km|g|L|m)?"
    r"|[〇零一二三四五六七八九十百千万億兆]+(?:円|人|名|歳|回|枚|個|本|台|階|号|日|週|月|年|時間|時|分|秒)"
    r")",
    re.IGNORECASE,
)

FORCE_PATTERNS = {
    "obligation": re.compile(r"必ず|義務|必要(?:です|があります|がある)?|しなければ(?:なりません|ならない)|してください"),
    "prohibition": re.compile(r"禁止|しないでください|してはいけません|してはならない"),
    "inability_or_unavailability": re.compile(r"できません|不可|利用できない|使えない"),
    "permission": re.compile(r"しても(?:いい|よい|構いません)|できます|可能(?:です|である)?"),
    "recommendation": re.compile(r"おすすめ|勧めます|したほうが(?:いい|よい)|することが望ましい"),
    "uncertainty": re.compile(r"かもしれません|可能性|見込み|予定|おそれ|場合があります|とみられます"),
    "choice": re.compile(r"任意|自由|選べます|選ぶことができます|どちらか|または"),
}

PLACEHOLDER_RE = re.compile(r"\b(?:TODO|TBD|FIXME|XXX)\b|\{\{[^{}]+\}\}|<[^<>]+>", re.IGNORECASE)


def normalized(text: str) -> str:
    """Normalize width and compatibility forms without changing case."""
    return unicodedata.normalize("NFKC", text)


def read_text(path: str) -> str:
    if path == "-":
        return sys.stdin.read()
    try:
        return Path(path).read_text(encoding="utf-8")
    except (OSError, UnicodeError) as exc:
        raise SystemExit(f"Could not read {path!r} as UTF-8: {exc}") from exc


def extract_numeric_tokens(text: str) -> list[str]:
    return [match.group(0).replace(" ", "") for match in NUMERIC_RE.finditer(normalized(text))]


def counter_difference(left: Counter[str], right: Counter[str]) -> list[str]:
    values: list[str] = []
    for token in sorted(left):
        values.extend([token] * max(left[token] - right[token], 0))
    return values


def count_force_markers(text: str) -> dict[str, int]:
    value = normalized(text)
    return {name: len(pattern.findall(value)) for name, pattern in FORCE_PATTERNS.items()}


def analyze(source_text: str, output_text: str, terms: list[str]) -> dict[str, object]:
    source_norm = normalized(source_text)
    output_norm = normalized(output_text)
    source_numbers = Counter(extract_numeric_tokens(source_text))
    output_numbers = Counter(extract_numeric_tokens(output_text))
    source_force = count_force_markers(source_text)
    output_force = count_force_markers(output_text)

    term_results = []
    for term in terms:
        term_norm = normalized(term)
        source_count = source_norm.count(term_norm)
        output_count = output_norm.count(term_norm)
        if source_count and output_count >= source_count:
            status = "preserved"
        elif source_count and output_count < source_count:
            status = "missing"
        elif output_count:
            status = "added_not_in_source"
        else:
            status = "absent_both"
        term_results.append(
            {
                "term": term,
                "source_count": source_count,
                "output_count": output_count,
                "status": status,
            }
        )

    force_deltas = {
        name: output_force[name] - source_force[name]
        for name in FORCE_PATTERNS
        if output_force[name] != source_force[name]
    }
    missing_numbers = counter_difference(source_numbers, output_numbers)
    added_numbers = counter_difference(output_numbers, source_numbers)
    placeholders = PLACEHOLDER_RE.findall(output_text)
    review_required = bool(
        missing_numbers
        or added_numbers
        or force_deltas
        or placeholders
        or any(item["status"] in {"missing", "added_not_in_source"} for item in term_results)
    )

    return {
        "diagnostic_only": True,
        "establishes": ["surface token differences"],
        "does_not_establish": [
            "semantic equivalence",
            "pragmatic-force preservation",
            "domain accuracy",
            "recipient comprehension",
        ],
        "source": {
            "numeric_tokens": list(source_numbers.elements()),
            "force_marker_counts": source_force,
        },
        "output": {
            "numeric_tokens": list(output_numbers.elements()),
            "force_marker_counts": output_force,
            "unresolved_placeholders": placeholders,
        },
        "differences": {
            "missing_numeric_tokens": missing_numbers,
            "added_numeric_tokens": added_numbers,
            "force_marker_count_deltas": force_deltas,
            "term_candidates": term_results,
        },
        "manual_review_required": review_required,
    }


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Compare numeric, force-marker, placeholder, and exact-term surface signals."
    )
    parser.add_argument("source", help="UTF-8 source path; use '-' for stdin")
    parser.add_argument("output", help="UTF-8 rewritten-output path")
    parser.add_argument(
        "--term",
        action="append",
        default=[],
        help="Exact term candidate to compare; repeat for multiple terms",
    )
    parser.add_argument(
        "--fail-on-difference",
        action="store_true",
        help="Return status 1 when any diagnostic difference requires review",
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    result = analyze(read_text(args.source), read_text(args.output), args.term)
    json.dump(result, sys.stdout, ensure_ascii=False, indent=2)
    sys.stdout.write("\n")
    return 1 if args.fail_on_difference and result["manual_review_required"] else 0


if __name__ == "__main__":
    raise SystemExit(main())
