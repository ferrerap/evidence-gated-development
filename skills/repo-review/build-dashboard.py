#!/usr/bin/env python3
"""Merge review-data.json into dashboard-template.html.

The same substitution as the PowerShell command in SKILL.md, for machines without PowerShell.

    python3 build-dashboard.py <dashboard folder>
"""
import json
import pathlib
import sys


def main():
    if len(sys.argv) != 2:
        sys.exit("usage: build-dashboard.py <folder containing review-data.json>")
    out = pathlib.Path(sys.argv[1]).expanduser()
    template = pathlib.Path(__file__).resolve().parent / "dashboard-template.html"
    data = (out / "review-data.json").read_bytes().decode("utf-8-sig")
    json.loads(data)  # stop here if the data is not valid JSON
    html = template.read_bytes().decode("utf-8-sig")
    html = html.replace("__REVIEW_DATA__", data.replace("</", "<\\/"))
    target = out / "dashboard.html"
    target.write_bytes(html.encode("utf-8"))
    print(f"Dashboard: {target.as_posix()}")


if __name__ == "__main__":
    main()
