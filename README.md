# lizzy-claude-kit

The Claude Code setup I picked myself. If something is in here, I know what it does and why.

## What's here

| Item | What it does | Why I added it |
|---|---|---|
| `CLAUDE.md` | Tells Claude how to talk to me, in every chat | Short, simple answers are easier to follow |
| `hooks/notify.sh` | Shows a Mac pop-up when Claude finishes or needs me | So I don't have to keep checking |
| `hooks/Claude Pop-ups.app` | The small app that shows the pop-up | `notify.sh` needs it |
| `skills/` | My own skills, one folder each | Empty until I repeat myself about three times |

## Set up on a new Mac

1. Install [jq](https://jqlang.org), which the pop-up script uses.
2. Run `./install.sh`. It links these files into `~/.claude`.
3. Add this to `~/.claude/settings.json` to turn on the pop-ups:

```json
{
  "hooks": {
    "Notification": [
      { "hooks": [{ "type": "command", "command": "~/.claude/hooks/notify.sh \"Claude needs your input\"" }] }
    ],
    "Stop": [
      { "hooks": [{ "type": "command", "command": "~/.claude/hooks/notify.sh \"Done — waiting for you\"" }] }
    ]
  }
}
```

## Rules

- Every item gets a line in the table above.
- Edit files here, not in `~/.claude`. The files there are links to these.
- Never commit `settings.json`, passwords or API keys.
