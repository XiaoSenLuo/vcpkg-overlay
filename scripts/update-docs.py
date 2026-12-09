#!/usr/bin/env python3
"""Refresh the exported Learn docs under docs/ from learn.microsoft.com.

Every docs/*.md file carries a canonicalUrl in its YAML frontmatter. On the
Learn page, the "Copy Markdown" button fetches the URL from
<meta name="markdown_url">, which is the canonicalUrl plus the query
parameter accept=text/markdown. This script fetches that endpoint per file
and overwrites the file with the response body verbatim (the body already
contains the full frontmatter), normalizing CRLF to LF to match the corpus.

Usage: python -I scripts/update-docs.py [docs-dir]
"""

import re
import sys
import time
import urllib.request
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
CANONICAL_RE = re.compile(r"^canonicalUrl:\s*(\S+)\s*$", re.MULTILINE)
USER_AGENT = "vcpkg-overlay-docs-updater/1.0"
THROTTLE_SECONDS = 0.3


def markdown_url(canonical_url: str) -> str:
    sep = "&" if "?" in canonical_url else "?"
    return f"{canonical_url}{sep}accept=text/markdown"


def read_canonical(path: Path) -> str | None:
    # Search only the head of the file: the frontmatter lives at the top, and
    # bodies may reference learn URLs elsewhere. Tolerate a dirty prefix from
    # a broken earlier export -- refreshing overwrites the whole file anyway.
    text = path.read_text(encoding="utf-8", errors="replace")
    match = CANONICAL_RE.search(text[:1024])
    return match.group(1) if match else None


def fetch(url: str) -> bytes | None:
    request = urllib.request.Request(
        url,
        headers={"User-Agent": USER_AGENT, "Accept": "text/markdown, */*"},
    )
    for attempt in (1, 2):
        try:
            with urllib.request.urlopen(request, timeout=30) as response:
                return response.read()
        except Exception as exc:  # noqa: BLE001 - report any network failure
            if attempt == 2:
                print(f"    error: {exc}", flush=True)
                return None
            time.sleep(2)


def refresh(path: Path) -> bool | None:
    """True=updated, False=unchanged, None=failed."""
    canonical_url = read_canonical(path)
    if canonical_url is None:
        print(f"SKIP (no canonicalUrl in frontmatter): {path}", flush=True)
        return None

    body = fetch(markdown_url(canonical_url))
    if body is None:
        return None

    if not body.startswith(b"---"):
        print(f"FAIL (response is not markdown with frontmatter): {path}", flush=True)
        return None

    match = CANONICAL_RE.search(body[:8192].decode("utf-8", errors="replace"))
    if match and match.group(1) != canonical_url:
        print(f"WARN redirected canonical: requested {canonical_url}, got {match.group(1)}", flush=True)

    content = body.replace(b"\r\n", b"\n")
    if not content.endswith(b"\n"):
        content += b"\n"
    if content == path.read_bytes():
        print(f"unchanged: {path}", flush=True)
        return False

    path.write_bytes(content)
    print(f"updated:   {path}", flush=True)
    return True


def main() -> int:
    docs_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else REPO_ROOT / "docs"
    files = sorted(docs_dir.rglob("*.md"))
    if not files:
        print(f"no markdown files found under {docs_dir}")
        return 1

    seen: dict[str, Path] = {}
    counts = {"updated": 0, "unchanged": 0, "failed": 0}

    for path in files:
        canonical_url = read_canonical(path)
        if canonical_url:
            if canonical_url in seen:
                print(f"WARN duplicate canonicalUrl {canonical_url}: {seen[canonical_url]} and {path}", flush=True)
            else:
                seen[canonical_url] = path

        result = refresh(path)
        if result is None:
            counts["failed"] += 1
        elif result:
            counts["updated"] += 1
        else:
            counts["unchanged"] += 1
        time.sleep(THROTTLE_SECONDS)

    total = len(files)
    print(f"\n{total} files: {counts['updated']} updated, {counts['unchanged']} unchanged, {counts['failed']} failed")
    return 1 if counts["failed"] else 0


if __name__ == "__main__":
    sys.exit(main())
