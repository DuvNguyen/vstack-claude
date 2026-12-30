# vstack-claude

Lean engineering skills for Claude Code. We learned from [pstack](https://github.com/cursor/plugins/tree/main/pstack) by poteto (Lauren Tan, MIT, commit `af458a9`) and modified three of its skills for Claude Code, aiming to use fewer tokens. The savings have not been measured yet.

| Command | Use it to |
|---|---|
| `/how` | understand a flow before changing it |
| `/blast-radius` | find what a change could break |
| `/create-verification-skill` | generate a `verify-<app>` skill, once per project |

All three run only when you type the command.

## Install

    ./install.sh                     # every project on this machine
    ./install.sh /path/to/project    # one project

Existing skills are not overwritten.

## Changes from upstream

- Cursor paths and subagent names replaced with Claude Code ones.
- `how` answers narrow questions without a subagent.
- `blast-radius` runs without subagents or multi-model `arena`, and searches before reading.
- `create-verification-skill` starts with 1-2 features instead of 3-5.
- References to skills that are not included are removed.

The trade-off: fewer features mapped and no second model, so some problems may be missed.
