#!/usr/bin/env python3
"""Capture installed service units and their enablement in both scopes."""
from datetime import datetime, timezone
import os
from pathlib import Path
import subprocess

env = dict(os.environ, LC_ALL="C", SYSTEMD_COLORS="0")
lines = [f"# Service inventory captured {datetime.now(timezone.utc):%Y-%m-%d} UTC",
         "# Installed unit files and enablement; this is not running-service state.",
         "# Refresh: python3 systemd/update-service-inventory.py", ""]
for scope, options in (("system", []), ("user", ["--user"])):
    result = subprocess.run(
        ["systemctl", *options, "list-unit-files", "--type=service",
         "--no-legend", "--no-pager", "--full"],
        env=env, text=True, capture_output=True, check=True)
    records = [line.split() for line in result.stdout.splitlines() if line.strip()]
    lines += [f"[{scope}]", "UNIT FILE\tSTATE\tPRESET"]
    lines += ["\t".join(record) for record in sorted(records)
              if record[1] != "transient"]
    lines.append("")
Path(__file__).with_name("list-of-services.txt").write_text("\n".join(lines))
