# Shared Claude Code / Codex PreToolUse guard: never write to Goob-Station upstream.
# Our fork is TheLacrox/Estacion-Capibara. gh falls back to the fork parent when no repo is
# given, which already opened a PR on Goob by mistake (Goob-Station/Goob-Station#7637).
import json
import re
import sys

FORK = "thelacrox/estacion-capibara"
UPSTREAM = "goob-station/goob-station"

# T3 tools that resolve the repo themselves (can't be pinned to the fork): always blocked.
ALWAYS_BLOCKED_TOOLS = {"mcp__t3-code__pull_request_create"}
# T3 tools that write to a PR/issue: blocked when they point at upstream.
WRITE_TOOLS = {
    "mcp__t3-code__pull_request_respond",
    "mcp__t3-code__pull_request_review",
    "mcp__t3-code__pull_request_merge",
    "mcp__t3-code__pull_request_update",
    "mcp__t3-code__create_issue",
    "mcp__t3-code__comment_on_issue",
    "mcp__t3-code__set_issue_state",
}

GH_WRITE = re.compile(
    r"\bgh\s+(pr|issue|release|repo)\s+"
    r"(create|comment|review|merge|edit|close|reopen|ready|lock|unlock|delete|fork|sync)\b"
)
GH_API_WRITE = re.compile(r"\bgh\s+api\b.*(\s(-x|--method)\s*(post|patch|put|delete)\b|\s(-f|-F|--field|--raw-field|--input)\s)")
# `upstream` as its own argument (the remote), not inside a branch name or --set-upstream.
GIT_PUSH_UPSTREAM = re.compile(
    r"""\bgit\s+(?:-c\s+(?:"[^"]*"|'[^']*'|\S+)\s+)*push\b[^|;&]*\s["']?"""
    r"""(?:upstream|\S*github\.com[/:]goob-station/goob-station(?:\.git)?/?)["']?(?=\s|$|[;&|])""",
    re.IGNORECASE,
)


def deny(reason):
    print(json.dumps({
        "hookSpecificOutput": {
            "hookEventName": "PreToolUse",
            "permissionDecision": "deny",
            "permissionDecisionReason": reason,
        }
    }))
    sys.exit(0)


def main():
    data = json.load(sys.stdin)
    # Codex exposes the same T3 tools under mcp__t3_code__.
    tool = data.get("tool_name", "").replace("mcp__t3_code__", "mcp__t3-code__", 1)
    tool_input = data.get("tool_input", {}) or {}

    if tool in ALWAYS_BLOCKED_TOOLS:
        deny("Blocked: pull_request_create resolves to Goob upstream in this repo. Use "
             "`gh pr create --repo TheLacrox/Estacion-Capibara --base master ...`, then link_pull_requests.")

    if tool in WRITE_TOOLS:
        blob = json.dumps(tool_input).lower()
        if "goob-station" in blob:
            deny("Blocked: this would write to Goob-Station upstream. Only TheLacrox/Estacion-Capibara is allowed.")
        return

    if tool not in ("Bash", "PowerShell"):
        return

    cmd = re.sub(r"\b(gh|git)\.exe\b", r"\1", str(tool_input.get("command", "")), flags=re.IGNORECASE)
    low = cmd.lower()

    if GIT_PUSH_UPSTREAM.search(low):
        deny("Blocked: never push to the `upstream` remote (Goob-Station). Push to origin only.")

    # GH_API_WRITE keeps case: -f (field) vs -F (typed field) both count as writes.
    if GH_WRITE.search(low) or GH_API_WRITE.search(cmd) or GH_API_WRITE.search(low):
        if UPSTREAM in low:
            deny("Blocked: gh write against Goob-Station upstream. Only TheLacrox/Estacion-Capibara is allowed.")
        if FORK not in low:
            deny("Blocked: gh write commands must name the fork explicitly: "
                 "`--repo TheLacrox/Estacion-Capibara` (or repos/TheLacrox/Estacion-Capibara/... for gh api). "
                 "Without it gh targets the fork parent, Goob-Station.")


if __name__ == "__main__":
    main()
