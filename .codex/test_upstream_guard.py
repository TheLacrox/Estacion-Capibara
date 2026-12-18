# SPDX-FileCopyrightText: 2026 Capibara Station Contributors
# SPDX-License-Identifier: AGPL-3.0-or-later

"""Check both clients' PreToolUse filters. Example commands are JSON data only."""

import json
from pathlib import Path
import re
import subprocess
import sys
import unittest


ROOT = Path(__file__).resolve().parents[1]
GUARD = ROOT / ".claude/hooks/block_upstream_writes.py"


def matcher(path):
    settings = json.loads((ROOT / path).read_text(encoding="utf-8"))
    return re.compile(next(
        group["matcher"] for group in settings["hooks"]["PreToolUse"]
        if any(GUARD.name in hook["command"] for hook in group["hooks"])
    ))


CODEX = matcher(".codex/hooks.json")
CLAUDE = matcher(".claude/settings.json")


class UpstreamGuardTest(unittest.TestCase):
    def check_call(self, tool, args, deny):
        self.assertRegex(tool, CODEX)
        if not tool.startswith("mcp__t3_code__"):
            self.assertRegex(tool, CLAUDE)
        result = subprocess.run(
            [sys.executable, "-I", str(GUARD)],
            input=json.dumps({"tool_name": tool, "tool_input": args}),
            text=True, capture_output=True, check=True, timeout=10,
        )
        if deny:
            output = json.loads(result.stdout)["hookSpecificOutput"]
            self.assertEqual(output["hookEventName"], "PreToolUse")
            self.assertEqual(output["permissionDecision"], "deny")
        else:
            self.assertEqual(result.stdout.strip(), "")

    def test_shell(self):
        self.check_call("PowerShell", {"command": "git push upstream HEAD"}, True)
        for command, deny in [
            ("git fetch upstream", False),
            ("git push --set-upstream origin upstream-sync-goob", False),
            ("git push upstream HEAD", True),
            ("git.exe push 'upstream' HEAD", True),
            ('git -C "repo path" push -u upstream HEAD', True),
            ("git push https://github.com/Goob-Station/Goob-Station.git HEAD", True),
            ("git push git@github.com:Goob-Station/Goob-Station.git HEAD", True),
            ("gh pr view 12 --repo Goob-Station/Goob-Station", False),
            ("gh pr create", True),
            ("gh.exe pr create --repo Goob-Station/Goob-Station", True),
            ("gh pr create --repo TheLacrox/Estacion-Capibara --base master", False),
            ("gh api -X POST repos/Goob-Station/Goob-Station/issues", True),
        ]:
            with self.subTest(command=command):
                self.check_call("Bash", {"command": command}, deny)

    def test_t3(self):
        for prefix in ("mcp__t3_code__", "mcp__t3-code__"):
            for name, repo, deny in [
                ("pull_request_create", "TheLacrox/Estacion-Capibara", True),
                ("pull_request_read", "Goob-Station/Goob-Station", False),
                ("pull_request_merge", "Goob-Station/Goob-Station", True),
                ("create_issue", "Goob-Station/Goob-Station", True),
                ("comment_on_issue", "TheLacrox/Estacion-Capibara", False),
            ]:
                with self.subTest(tool=prefix + name, repo=repo):
                    self.check_call(prefix + name, {"repo": repo}, deny)


if __name__ == "__main__":
    unittest.main()
