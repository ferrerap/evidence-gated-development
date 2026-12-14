# Evidence-gated development

Four Claude Code skills that take one feature from an unfamiliar repository to working, verified
code, with a person making the decisions and approving the approach before any code changes.

| Skill | What it does | Changes code? |
|---|---|---|
| `/repo-review` | Reads an unfamiliar repository and maps how it actually works, onto a local dashboard | No |
| `/feature` | Turns a feature request into decisions, an approved approach, code, tests and a demonstration | Only after you approve |
| `/inspect` | Pauses to challenge one proposal or failure, or to walk through one piece of code | No |
| `/closeout` | With time running out, states what is and is not done, and finishes what you select | Only after you approve |

## Why I built this

A coding agent can write a plausible change faster than a person can understand the system it is
changing. My way of working is to define the problem, the architecture and the standard of proof,
and then direct the agent to build. These skills write that down, so the discipline does not
depend on my remembering to ask for it under time pressure.

They were designed for a time-boxed (about 60 minutes), screen-shared session, such as a live
AI-assisted technical interview: unfamiliar code, one bounded feature, other people in the room,
and a result that has to be explained as well as built.

## Principles

- **Understand before changing.** The first stage is read-only, and claims about behavior cite a
  file and line.
- **Keep evidence apart from assumption.** Observed, inferred and illustrative are labelled
  differently. A command that was not run is marked as not run.
- **Understanding before agreement.** A decision is shown on a concrete case, with its cause and
  trade-off, before anyone is asked to choose.
- **Humans decide, the agent handles mechanics.** Questions are reserved for choices that change
  what gets built. Routine choices get a stated default.
- **Approval is explicit.** It is given in the conversation. A click on the dashboard or a pasted
  handoff is input, not permission to edit code.
- **Smallest change that fits.** Follow the repository's architecture and conventions; no new
  dependency or redesign by default.
- **Verify the path, not only the output.** Check that intermediate values survive and that agreed
  decisions govern what happens downstream. Localize a failure before changing anything, and never
  loosen a test to make it pass.
- **Say what is unfinished.** Every requirement ends as completed, partially completed, unverified
  or not started, and deferral never upgrades it.

## How the skills work together

```
/repo-review ──▶ /feature ──────────────────────────────────────▶ /closeout
  read-only        Understand ▶ Decide ▮approve▮ Build ▶ Verify ▶ Demonstrate
      │                              ▲
      │                          /inspect   (pause at any point, read-only)
      ▼                              ▼
      one review-data.json  ──▶  one local dashboard, kept current
```

- `/repo-review` writes its findings to a JSON file outside the target repository and merges it
  into a fixed HTML template. The model never writes the dashboard's HTML.
- `/feature` reuses that review, data file and dashboard. A question already answered is not asked
  again. If there is no review yet, it runs one first.
- `/inspect` uses the session's context and patches only the dashboard entry it affects.
- `/closeout` assesses each original requirement against what was observed, then re-plans around
  the time left.

`skills/repo-review/facilitation.md` holds the shared rules for how findings are presented.

## Where human judgment enters

| Moment | What you decide |
|---|---|
| Review walkthrough | Whether the agent's picture of the system is right; you record corrections |
| Decision cards | Product and engineering choices, each with options and a recommendation |
| Setup | One go-ahead before an environment is created or dependencies installed |
| Approval gate | Whether any application code changes, and on what approach |
| `/inspect` | Whether to keep, change or drop a proposal |
| `/closeout` | What to resolve and what to defer |
| Each time | Commit, push, new dependency, paid or real-model API call, anything outside the project |

These gates are instructions the model follows. They are not a sandbox: Claude Code's own
permission settings remain the enforcement layer.

## Install

Requirements: [Claude Code](https://code.claude.com/docs), git, and PowerShell (Windows) or
Python 3 (macOS, Linux). Python is also needed for the optional dashboard server below. The
repository you work on brings its own requirements.

```sh
git clone https://github.com/ferrerap/evidence-gated-development
cd evidence-gated-development
```

Windows:

```powershell
.\install.ps1
```

macOS or Linux:

```sh
sh install.sh
```

The installer copies four folders into `~/.claude/skills/` and stops if any of them already
exists (`-Force` or `--force` backs them up first). `/feature` and `/inspect` are common names, so
check what you already have. The skills expect to be installed at this personal level. Start a new
Claude Code session afterwards.

If PowerShell's execution policy blocks the script, first confirm that none of the four folders
exists in `~/.claude/skills/`, then copy them yourself:

```powershell
New-Item -ItemType Directory -Force $HOME\.claude\skills; Copy-Item -Recurse .\skills\* $HOME\.claude\skills\
```

**Optional: dashboard beside the conversation** (Claude Code desktop app). Add the entry from
[`launch.example.json`](skills/repo-review/launch.example.json) to `.claude/launch.json` in the
folder you start sessions from, with your own absolute path (on macOS or Linux, `python3`).
It serves your dashboards on `127.0.0.1:8771`. Without it, the dashboard opens in your normal
browser.

## Use

```
/repo-review <github-url-or-local-path> [feature brief, or a path to one]
/feature     [feature request]
/inspect     [proposal, failure or code; empty = the latest]
/closeout    [time remaining, e.g. 15 min]
```

A GitHub repository is cloned to `~/repo-review-workspace/`; a local path is used in place.
Review data and dashboards go to `~/repo-review-workspace/_repo-review/<repo>/`, never into the
target repository.

## Example

[`rank_bm25`](https://github.com/dorianbrown/rank_bm25) is a small, Apache-2.0 search-ranking
library. Its `get_top_n` returns the highest-ranked documents without their scores. Running it
needs Python with NumPy; its existing tests also need pytest. The skills ask before installing
anything.

```
/repo-review https://github.com/dorianbrown/rank_bm25 Add a way to get each returned document together with its score, without changing what get_top_n returns today.
```

1. **Review.** Read the dashboard's walkthrough: one query traced through the library, where the
   change would land, and the choices the request leaves open.
2. Type `/feature`. It shows the current behavior on an example, proposes an approach and **stops**.
3. Answer the decision cards (for instance, a new method or an optional argument), then approve in
   the chat. It builds on a local branch, adds tests and shows before-and-after output.
4. At any point, type `/inspect` to have the latest recommendation challenged.
5. Type `/closeout 15 min` to get each requirement's true state and a plan for the time left.

Nothing is committed or pushed unless you say so. In one dry run, an agent following the skill
files added a `get_top_n_with_scores` method, and `/inspect` pointed out that documents scoring
zero are still returned. Your run will differ in its choices and wording.

## Limitations

- **Rehearsed, not proven.** Used in practice sessions on small public repositories. There is no
  systematic evaluation, no benchmark and no production use.
- **Model-followed, not enforced.** A model can depart from its instructions. Review the diff.
- **Opinionated setting.** The wording assumes a time-boxed, shared-screen session and a reader who
  knows applied-AI architecture better than the repository at hand. Edit those sections of the
  `SKILL.md` files and `repo-review/facilitation.md` to suit you.
- **Scope.** One bounded feature. Not an architecture review or production hardening.
- **Platform.** Developed on Windows with the desktop app. The installer and Python dashboard build
  were checked on Linux; full sessions on Linux or macOS have not been run.
- **Packaging.** A clean Claude Code 2.1.345 configuration discovers all four commands. The
  end-to-end dry run followed the skill files directly, not the typed commands, without pytest.
- **Dashboard.** A static local page. What you record stays in that browser until you copy or save
  it and give it to Claude. Repository text containing `<!--<script` can leave the page blank.
- **Untrusted code.** The skills treat repository content as data and read a script before running
  it, but running a stranger's tests is still running their code.

## License

[MIT](LICENSE).
