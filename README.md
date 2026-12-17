# lizzy-claude-kit

This is how I like to work with Claude Code: the rules, skills, hooks and workflow I have built up and enjoy using. I chose every item here myself, and I know what each one does and why it is here.

## How I work with Claude

My [`CLAUDE.md`](CLAUDE.md) loads into every chat. In short:

- **Short answers first.** A one-line summary, then at most three bullets. I ask for more detail when I want it.
- **Explain the why.** Every step comes with a one-line reason, written so a newcomer can follow.
- **Plain, professional wording.** Standard terms, no hype.
- **Feedback on my writing.** Each reply ends with one or two notes that help me write more concisely.
- **I approve anything that leaves my machine.** Claude asks before it sends, publishes, deploys or deletes, even when a skill says it can go ahead.

## My workflow

1. **Plan before code.** Claude writes a one-page plan: the goal, what is out of scope, the build order and the risks.
2. **Get grilled.** `/grill-me` questions the plan one round at a time, with a recommended answer for each question, until every decision is settled.
3. **Track the work.** The plan becomes a task board, a `TASKS.md` file. Claude sessions claim tasks from it, and independent tasks can run in parallel.
4. **Build small.** Larger changes go through potato mode. All code follows ponytail, so it stays as simple as it can be.
5. **Review everything.** Each task ends with Claude explaining the code to me. I mark it done only after I understand it.

## What's here

| Item | What it does | Why I use it |
|---|---|---|
| [`CLAUDE.md`](CLAUDE.md) | My working rules, loaded into every chat | Short, clear answers are easier to follow |
| [`skills/grill-me`](skills/grill-me) and [`skills/grilling`](skills/grilling) | `/grill-me` interviews me about a plan until we agree on every decision | Gaps show up before any code is written |
| [`skills/pstack`](skills/pstack) | Careful engineering workflows. The main one is `/pstack:poteto-mode` ("potato mode") | For larger work only, because it uses many more tokens |
| [`skills/ponytail`](skills/ponytail) | Makes Claude write the simplest code that works. Switch with `/ponytail:ponytail lite`, `full`, `ultra` or `off` | I don't want complex code |
| [`hooks/notify.sh`](hooks/notify.sh) | Shows a Mac pop-up, titled with the chat's name, when Claude finishes or needs me | I don't have to keep checking |
| `hooks/Claude Pop-ups.app` | The small app that shows the pop-up | `notify.sh` needs it |
| [`install.sh`](install.sh) | Links everything into `~/.claude` | One command sets up a new Mac |

## Set up on a Mac

1. Install [jq](https://jqlang.org), which the pop-up script uses, and [Node.js](https://nodejs.org), which ponytail uses.
2. Clone this repository and run `./install.sh`. It links these files into `~/.claude`. If a real file is in the way, it renames that file instead of deleting it.
3. To turn on the pop-ups, add this to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Notification": [
      { "hooks": [{ "type": "command", "command": "~/.claude/hooks/notify.sh \"Claude needs your input\"" }] }
    ],
    "Stop": [
      { "hooks": [{ "type": "command", "command": "~/.claude/hooks/notify.sh \"Done, waiting for you\"" }] }
    ]
  }
}
```

## Rules for this repository

- Every item gets a line in the table above.
- Edit files here, not in `~/.claude`, because the files there are links to these.
- Never commit `settings.json`, passwords or API keys.
- Add a skill of my own only after I have typed the same instructions about three times.

## Credits

The skills below are other people's work, shared under the MIT license. Each folder keeps its original license file. These are copies, so they do not update on their own.

| Skill | Author and source | Version | What I left out |
|---|---|---|---|
| grill-me, grilling | Matt Pocock, [mattpocock/skills](https://github.com/mattpocock/skills) | `61703f8` | Nothing |
| pstack | Lauren Tan and Michael Denyer, [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude) | 0.9.188 (`0a79310`) | Files for other AI tools |
| ponytail | DietrichGebert, [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 5.4.0 (`c018488`) | Files for other AI tools, and the task board that logs sessions |
