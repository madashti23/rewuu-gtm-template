#!/usr/bin/env python3
"""Scan public repo files for banned wording before publishing.

Checks every public-facing file in the repository root. The only permitted
occurrence of the word "survey" is the GTM taxonomy category value SURVEY in
the template.tpl categories entry (and its required category label); every
other use of the banned terms below fails the scan.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
PUBLIC_FILES = ["template.tpl", "metadata.yaml", "README.md", "launcher.js"]

BANNED_PATTERNS = {
    "interview": r"\binterview\w*\b",
    "ai survey generator": r"\bai\s+survey\s+generator\b",
    "csat": r"\bcsat\b",
    "nps": r"\bnps\b",
    "ratings": r"\bratings?\b",
    "feedback analytics": r"\bfeedback\s+analytics\b",
    "competitor names": (
        r"\b(typeform|surveymonkey|qualtrics|jotform|survicate|surveysparrow|"
        r"refiner|mopinion|hotjar|usersnap|getsatisfaction|delighted|"
        r"asknicely|nicereply|customer\.io|intercom|zendesk|freshdesk|"
        r"formstack|wufoo|tally|fillout|jotform)\b"
    ),
    "backlink": r"\bbacklinks?\b",
    "dofollow": r"\bdofollow\b",
    "nofollow": r"\bnofollow\b",
    "seo": r"\bseo\b",
    "link building": r"\blink\s+building\b",
    "rankings": r"\brankings?\b",
    "traffic": r"\btraffic\b",
    "survey (outside taxonomy)": r"\bsurveys?\b",
}

ALLOWED_TAXONOMY = re.compile(r'"categories"\s*:\s*\[\s*"SURVEY"\s*\]')


def main() -> int:
    failures = []
    for name in PUBLIC_FILES:
        path = ROOT / name
        if not path.exists():
            failures.append(f"{name}: missing")
            continue
        text = path.read_text(encoding="utf-8")
        allowed_spans = []
        if name == "template.tpl":
            allowed_spans = [m.span() for m in ALLOWED_TAXONOMY.finditer(text)]
            # The ToS block contains the Gallery name only; no taxonomy there.
        for label, pattern in BANNED_PATTERNS.items():
            for match in re.finditer(pattern, text, re.IGNORECASE):
                if any(
                    start <= match.start() < end for start, end in allowed_spans
                ):
                    continue
                line = text.count("\n", 0, match.start()) + 1
                failures.append(
                    f"{name}:{line}: banned term '{label}' -> {match.group(0)!r}"
                )
    if failures:
        print("WORDING SCAN FAILED")
        for item in failures:
            print(" -", item)
        return 1
    print(f"WORDING SCAN PASSED ({', '.join(PUBLIC_FILES)})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
