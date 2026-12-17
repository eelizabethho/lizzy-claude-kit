# lizzy-claude-kit

hi! this is my personal setup for working with claude code. it's the rules, skills, hooks and workflow i've built up over time, and i've curated all of my favorite skills that i've worked with along the way!

## how i like to work with claude

my [`CLAUDE.md`](CLAUDE.md) loads into every chat, so claude always knows how i like things:

- **short answers first.** one line up top, then three bullets max. if i want more, i'll ask!
- **tell me the why.** every step gets a one-line reason, explained so even a newcomer could follow along.
- **plain, clear wording.** standard terms, no buzzwords.
- **help me write better.** each reply ends with a tip or two on making my messages tighter. i'm always working on it.
- **i stay in control.** claude checks with me before sending, publishing, deploying or deleting anything, even when a skill says it's fine to go ahead.

## my workflow

this is the part i'm most excited about:

1. **plan before code.** claude writes a one-page plan first: the goal, what's out of scope, the build order and the risks.
2. **get grilled.** `/grill-me` questions my plan round by round, suggesting an answer for each question, until every decision is settled. it catches so many gaps before i write a single line.
3. **track the work.** the plan turns into a task board in a `TASKS.md` file. claude sessions claim tasks from it, and independent tasks can even run in parallel.
4. **build small.** bigger changes go through potato mode, and all code follows ponytail, so it stays as simple as possible.
5. **review everything.** each task ends with claude walking me through the code. i only mark it done once i really understand it.

## what's inside

| item | what it does | why i love it |
|---|---|---|
| [`CLAUDE.md`](CLAUDE.md) | my working rules, loaded into every chat | short, clear answers are so much easier to follow |
| [`skills/grill-me`](skills/grill-me) and [`skills/grilling`](skills/grilling) | `/grill-me` interviews me about a plan until we agree on every decision | gaps show up before any code gets written |
| [`skills/pstack`](skills/pstack) | careful engineering workflows. the main one is `/pstack:poteto-mode` ("potato mode") | great for bigger work. i save it for that because it uses a lot more tokens |
| [`skills/ponytail`](skills/ponytail) | makes claude write the simplest code that works. switch with `/ponytail:ponytail lite`, `full`, `ultra` or `off` | simple code is code i can actually read and review |
| [`hooks/notify.sh`](hooks/notify.sh) | pops up a mac notification, titled with the chat's name, when claude finishes or needs me | no more checking back every few minutes |
| `hooks/Claude Pop-ups.app` | the tiny app that shows the pop-up | `notify.sh` needs it |
| [`install.sh`](install.sh) | links everything into `~/.claude` | one command and a new mac is ready to go |

## thank you

huge thanks to the people who made these skills! they're shared under the mit license, and each folder keeps its original license file. these are copies, so they don't update on their own.

| skill | made by | version | what i left out |
|---|---|---|---|
| grill-me, grilling | matt pocock, [mattpocock/skills](https://github.com/mattpocock/skills) | `61703f8` | nothing |
| pstack | lauren tan and michael denyer, [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude) | 0.9.188 (`0a79310`) | files for other ai tools |
| ponytail | dietrichgebert, [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 5.4.0 (`c018488`) | files for other ai tools, and the task board that logs sessions |
