#!/usr/bin/env python3
"""Preserve the pcquenza-vscode profile without account or workspace state."""
import json
from pathlib import Path
import shutil
import sqlite3

destination = Path(__file__).resolve().parent
user = Path.home() / ".config/Code/User"
storage = json.loads((user / "globalStorage/storage.json").read_text())
profile = next(p for p in storage["userDataProfiles"] if p["name"] == "pcquenza-vscode")
source = user / "profiles" / profile["location"]
settings = (source / "settings.json").read_text()
with sqlite3.connect((source / "globalStorage/state.vscdb").as_uri() + "?mode=ro", uri=True) as db:
    row = db.execute("SELECT value FROM ItemTable WHERE key = ?",
                     ("extensionsIdentifiers/disabled",)).fetchone()
disabled = {item["id"].lower(): item for item in json.loads(row[0] if row else "[]")}
extensions = []
for entry in json.loads((source / "extensions.json").read_text()):
    identifier = entry["identifier"]
    item = {"identifier": identifier}
    metadata = entry.get("metadata", {})
    if identifier["id"].lower() in disabled:
        item["disabled"] = True
    if metadata.get("isApplicationScoped"):
        item["applicationScoped"] = True
    if metadata.get("pinned"):
        item["version"] = entry["version"]
    elif metadata.get("isPreReleaseVersion"):
        item["preRelease"] = True
    extensions.append(item)
seen = {entry["identifier"]["id"].lower() for entry in extensions}
extensions += [{"identifier": identifier, "disabled": True}
               for key, identifier in disabled.items() if key not in seen]
extensions.sort(key=lambda item: item["identifier"]["id"].lower())
export = {"name": profile["name"],
          "settings": json.dumps({"settings": settings}),
          "extensions": json.dumps(extensions)}
target = destination / "profiles" / profile["name"]
target.mkdir(parents=True, exist_ok=True)
(target / "settings.json").write_text(settings)
if (source / "keybindings.json").exists():
    keybindings = (source / "keybindings.json").read_text()
    export["keybindings"] = json.dumps({"keybindings": keybindings})
    (target / "keybindings.json").write_text(keybindings)
(destination / "pcquenza.code-profile").write_text(json.dumps(export, indent=2) + "\n")
shutil.copyfile(user / "settings.json", destination / "settings.json")
print(f"Preserved {profile['name']} settings and {len(extensions)} extension selections.")
