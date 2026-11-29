#!/usr/bin/env python3
"""
CI Validator for ERZYSH AutoCAD/Civil 3D Toolkit:
1. Strict AutoLISP parenthesis & string literal balance check (no multiline literal bugs).
2. Validates @RIBBON-START ... @RIBBON-END manifest structure.
3. Validates XML integrity of PackageContents.xml & ErzyshRibbon.csproj.
"""
import os
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LISP_PATH = os.path.join(ROOT, "lisp", "ERZYSH4.lsp")
XML_PATHS = [
    os.path.join(ROOT, "bundle", "PackageContents.xml"),
    os.path.join(ROOT, "src", "ErzyshRibbon", "ErzyshRibbon.csproj"),
]


def validate_lisp(path: str) -> None:
    if not os.path.isfile(path):
        raise SystemExit(f"[FAIL] File LISP tidak ditemukan: {path}")

    with open(path, "r", encoding="utf-8", errors="replace") as f:
        src = f.read()

    depth = 0
    in_str = False
    in_comment = False
    in_block_comment = False
    i = 0
    n = len(src)
    line = 1
    errors = []

    while i < n:
        c = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if c == "\n":
            if in_str:
                errors.append(f"Literal newline inside string at line {line}")
            line += 1
            in_comment = False
            i += 1
            continue
        if in_block_comment:
            if c == "|" and nxt == ";":
                in_block_comment = False
                i += 2
                continue
            i += 1
            continue
        if in_comment:
            i += 1
            continue
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == '"':
                in_str = False
            i += 1
            continue
        if c == ";" and nxt == "|":
            in_block_comment = True
            i += 2
            continue
        if c == ";":
            in_comment = True
            i += 1
            continue
        if c == '"':
            in_str = True
            i += 1
            continue
        if c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth < 0:
                errors.append(f"Extra ')' at line {line}")
                depth = 0
        i += 1

    if in_str:
        errors.append("Unclosed string literal at EOF")
    if in_block_comment:
        errors.append("Unclosed block comment at EOF")
    if depth != 0:
        errors.append(f"Unbalanced parentheses at EOF: depth={depth}")

    if errors:
        for e in errors:
            print(f"[FAIL] {e}")
        raise SystemExit(1)

    # Validate @RIBBON manifest block
    in_ribbon = False
    has_start = False
    has_end = False
    panel_count = 0
    btn_count = 0
    for ln_no, raw in enumerate(src.splitlines(), 1):
        s = raw.strip()
        if not s.startswith(";"):
            continue
        body = s.lstrip(";").strip()
        if body.upper() == "@RIBBON-START":
            in_ribbon = True
            has_start = True
            continue
        if body.upper() == "@RIBBON-END":
            in_ribbon = False
            has_end = True
            break
        if not in_ribbon or not body:
            continue
        parts = [p.strip() for p in body.split("|")]
        kind = parts[0].upper()
        if kind == "PANEL":
            if len(parts) < 2 or not parts[1]:
                raise SystemExit(f"[FAIL] @RIBBON PANEL invalid at line {ln_no}")
            panel_count += 1
        elif kind in ("LARGE", "SMALL"):
            if len(parts) < 3 or not parts[1] or not parts[2]:
                raise SystemExit(f"[FAIL] @RIBBON {kind} invalid at line {ln_no}")
            btn_count += 1

    if not (has_start and has_end):
        raise SystemExit("[FAIL] Blok @RIBBON-START / @RIBBON-END tidak lengkap di ERZYSH4.lsp")
    if panel_count == 0 or btn_count == 0:
        raise SystemExit("[FAIL] Manifest @RIBBON kosong (0 panel atau 0 tombol)")

    print(f"[OK] LISP valid ({line} lines) | Ribbon manifest: {panel_count} panels, {btn_count} buttons")


def validate_xml(paths: list) -> None:
    for p in paths:
        if not os.path.isfile(p):
            raise SystemExit(f"[FAIL] XML tidak ditemukan: {p}")
        ET.parse(p)
        print(f"[OK] XML valid: {os.path.relpath(p, ROOT)}")


if __name__ == "__main__":
    validate_lisp(LISP_PATH)
    validate_xml(XML_PATHS)
    print("[OK] All validations passed!")
