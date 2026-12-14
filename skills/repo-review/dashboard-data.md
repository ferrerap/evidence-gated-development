# Dashboard data

`dashboard-template.html` draws the seven panels from one JSON object. You write that object to
`review-data.json`; the build command in `SKILL.md` merges it into the template. You never write
HTML or CSS.

The object is the review's findings and nothing else. Every field is optional except `components[].id`
and `components[].name`. Leave out anything the review did not establish: the template shows an
explicit empty state ("None surfaced", "No existing tests were recorded") instead of a blank, and
that honest empty state is better on a shared screen than filler.

Text fields are plain prose. Wrap code identifiers in backticks and they render as code. Keep
strings short; the layout is built for a sentence or two per field.

## Shape

```json
{
  "generated": "2026-12-13 21:40",
  "repo": {
    "name": "repo-folder-name",
    "source": "https://github.com/owner/repo, or omit for a local path",
    "path": "C:/absolute/local/path",
    "branch": "main",
    "commit": "abc1234",
    "state": "Clean working tree"
  },
  "feature": "The feature brief in its own words (or its opening lines and where the full text is), or null when none was given",
  "coverage": "What was and was not read, in one sentence",

  "overview": {
    "purpose": "Two or three sentences.",
    "architecture_type": "Short label, e.g. 'Single-file command-line script'",
    "stack": ["Python 3.12", "FastAPI", "SQLite"],
    "model_use": "Where models are called, or 'None: every operation is deterministic.'",
    "readiness": [
      { "item": "Run",  "status": "ready", "note": "Why", "command": "exact command", "ran": false },
      { "item": "Test", "status": "needs-setup", "note": "Why" }
    ],
    "facts": [ { "label": "Tracked files", "value": "4" } ]
  },

  "components": [
    {
      "id": "short-id",
      "name": "Name as it should read on the map",
      "kind": "deterministic",
      "sub": "Optional one-line caption for the map node",
      "basis": "verified",
      "purpose": "Architectural purpose in the user's vocabulary.",
      "locations": [ { "path": "src/app.py", "line": 42, "symbol": "handle_request()" } ],
      "inputs": ["What it consumes: shape and meaning, not who sends it"],
      "outputs": ["What it produces"],
      "depends_on": ["Libraries, config, environment it needs beyond the flows"],
      "failure_modes": ["What breaks downstream and how it shows up"],
      "verification": ["Where a value can be inspected or a dependency confirmed"],
      "terms": [ { "term": "sys.argv", "meaning": "what it does in this system" } ]
    }
  ],
  "flows": [
    { "from": "short-id", "to": "other-id", "label": "what crosses", "basis": "verified" }
  ],
  "map_note": "Optional single line under the map",

  "feature_impact": {
    "summary": "One or two sentences on the smallest change.",
    "affected": ["component ids"],
    "steps": [ { "text": "Plain-terms step", "component": "short-id", "location": { "path": "src/app.py", "line": 42 } } ],
    "preserve": ["Existing behavior that must not change"],
    "acceptance": ["Acceptance criteria that matter"],
    "checkpoints": ["Intermediate values worth inspecting"],
    "risks": ["Likely failure locations"]
  },
  "landing_spots": [
    { "change": "Kind of change", "component": "short-id", "location": { "path": "src/app.py", "line": 42 }, "why": "Why it lands there" }
  ],

  "decisions": {
    "product": [
      {
        "id": "short-id",
        "kind": "requirement",
        "priority": "before",
        "question": "The uncertainty, as a plain-English question",
        "why": "Why it matters for the assigned task",
        "example": "A concrete case with values, as a sentence or two, or an example object (see Examples)",
        "principle": ["The underlying problem from first principles, in one or two short paragraphs"],
        "evidence": ["What you observed, with `path:line`", "What the brief does or does not say"],
        "interpretation": "Your current reading or working assumption",
        "ask": "The exact question to put to the product owner or engineer",
        "ask_whom": "product owner",
        "options": [
          {
            "answer": "a person reviews it",
            "meaning": "What that answer means in practice, in a sentence",
            "business": "Business and operational implications",
            "implementation": "Architectural effect: what changes in the code and what depends on it downstream",
            "tradeoffs": "Reliability trade-offs and how this option could fail",
            "verification": "How it changes what has to be verified",
            "requirement": "The acceptance criterion this answer adds"
          },
          { "answer": "an application consumes it", "meaning": "…", "business": "…", "implementation": "…", "tradeoffs": "…", "verification": "…", "requirement": "…" }
        ],
        "recommendation": "The recommended approach and why; with a time estimate or material risk where it bears on the choice",
        "components": ["component ids it touches"]
      }
    ],
    "engineering": [
      { "kind": "engineering", "priority": "before", "question": "…", "why": "…", "evidence": ["…"], "ask": "…", "ask_whom": "engineer", "options": [], "recommendation": "…" },
      { "kind": "setup", "priority": "before", "question": "Prepare the project so it can run and be tested", "detail": "What it touches, what you checked, the recommendation", "commands": [ { "command": "exact command", "ran": false } ] }
    ],
    "technical": [ { "kind": "behavior", "question": "…", "status": "resolved", "detail": "What reading the code showed" } ],
    "set_aside": ["A one-line observation that is real but outside the assigned feature"]
  },

  "guide": {
    "phase": "review",
    "title": "Repository walkthrough",
    "steps": [
      {
        "id": "trace",
        "objective": "One invoice, traced through the system",
        "short": "Trace an invoice",
        "say": "One plain sentence that states the finding",
        "heading": "System behavior",
        "understand": ["What we are looking at and what it means", "Why it matters"],
        "example": {
          "title": "Invoice 1042, as the system handles it today",
          "basis": "verified",
          "source": "How it was observed, or that it is constructed",
          "rows": [ { "label": "Extracted total", "value": "150.00", "note": "100.00 + 10.00 = 110.00", "mark": "gap" } ],
          "checks": ["What the system checks today"],
          "not_checked": ["What it does not check"],
          "result": "What the system produces today",
          "problem": "Why that is a problem",
          "desired": "What the desired behavior would look like",
          "caveat": "What this example does not establish"
        },
        "flow": [ { "title": "Today", "steps": [ { "label": "Shape check", "note": "fields and types only", "mark": "gap" } ] } ],
        "visual": "map",
        "discuss": { "type": "question", "decision": "short-id" },
        "next": "The one thing to do now",
        "panel": "feature",
        "details": [ { "title": "Code references", "items": ["`src/app.py:42` does …"] } ]
      }
    ]
  },

  "verification": {
    "tests": [ { "name": "test_parse_args", "location": { "path": "tests/test_cli.py", "line": 10 }, "covers": "What behavior it pins down" } ],
    "tests_note": "One line when there are none, or on what the tests leave uncovered",
    "commands": [ { "command": "pytest -q", "purpose": "Runs the unit tests", "ran": false, "result": "" } ],
    "checkpoints": [ { "what": "What to inspect", "location": { "path": "src/app.py", "line": 57 }, "component": "short-id", "establishes": "What a pass does and does not show" } ],
    "verified": ["What this review confirmed by reading the code"],
    "not_verified": ["What it did not: nothing was executed, files not read, behavior only inferred"]
  },

  "next_action": {
    "headline": "One concrete step, as an imperative sentence",
    "detail": "Why this first",
    "location": { "path": "src/app.py", "line": 42 },
    "command": "optional exact command",
    "ran": false,
    "then": ["The step after that", "And the next"]
  }
}
```

## How the fields drive the panels

- **Components and flows are the architecture map.** Each component is a node; each flow is an
  arrow from one component `id` to another, labelled with what crosses (three words or fewer reads
  best). Columns are laid out automatically, left to right, from the flows, and a flow with more
  stages than fit across the screen wraps onto further rows. Set a numeric `col` (1 = first) on
  components only if the automatic order misleads. `"on_map": false` keeps a
  component in the explorer but off the map.
- **Include the edges of the system as components**: where information enters and where it leaves
  (command line, HTTP client, file system, a third-party API, the terminal). They are usually
  `external` with just a `name`, a `purpose` and no `locations`. Without them the map has no
  beginning or end.
- **`kind`** is one of:
  - `deterministic`: ordinary code.
  - `llm`: a step that calls a model.
  - `state`: a store that is written and read back (database, file, cache, session, in-memory registry).
  - `external`: a boundary with something outside the repository.
  - `human`: a point where a person reviews, approves or decides inside the system's own flow.

  Use only the kinds this repository has. The legend lists only kinds that appear, so a map with
  no `llm` node correctly tells the viewer there is no model reasoning.
- **`basis`** is `verified` when you read the code that does it, and `inferred` otherwise. Inferred
  components and flows are drawn dashed. This is the dashboard's version of the observed-versus-inferred rule.
- **Feature impact**: `feature_impact.affected` rings those components on the map and marks them
  in the explorer. `steps` is the smallest likely implementation path, in order. With no feature
  request, set `feature` and `feature_impact` to `null` and fill `landing_spots` instead.
- **Decisions** is where the user and the people in the room settle things, so each entry is
  written to be read aloud and answered on the spot. The three lists are sorted by who settles it:
  `product` (the product owner), `engineering` (an engineer, or a go-ahead from the user) and
  `technical` (facts settled, or settleable, by reading the code). Within them:
  - `kind` says what sort of uncertainty it is and is shown as a tag: `behavior` (what the system
    does today is unclear), `intent` (whether an existing design choice is deliberate),
    `requirement` (the feature brief leaves something open), `engineering` (a technical choice that
    needs engineering judgment) or `setup` (routine setup awaiting a go-ahead).
  - `priority` is `before` when it has to be settled before implementation, `if-time` when it is
    worth raising only if time permits, and `default` for a routine engineering default you have
    taken (put the choice in `question` and the reason in `detail`). `before` items are counted on
    the tab and shown open; `if-time` and `default` items are collapsed, and a `default` never
    counts as needing an answer. Leave it out and it is treated as `before`.
  - `why` says why it matters, `example` gives the concrete case, and `principle` holds the
    first-principles explanation, shown as an expandable section before the question.
  - `evidence` is what you observed, `interpretation` is your current reading, `ask` is the exact
    question to put to `ask_whom` ("product owner" or "engineer"), and `recommendation` is the
    interpretation you would proceed on and why, with any time estimate or material risk.
  - `options` are the plausible answers. Word `answer` as the answer someone would give ("a person
    reviews it"), because the card reads "If a person reviews it". `meaning` is what that answer
    means in practice and is always visible; `business`, `implementation`, `tradeoffs`,
    `verification` and `requirement` open under "Implications". The user can click an option to
    record the answer given, type a different answer, add a note, or mark the decision unresolved.
    "Copy feedback for Claude" puts everything recorded into one block to paste into the session.
  - `id` is optional and lets a guide step refer to the decision. Without it, a step can refer to
    the decision by the opening words of its `question`.
  - For routine setup, `question` is the plain-English action, `detail` says what it touches, what
    you checked and the recommendation, and `commands` lists the exact commands with `"ran": false`.
  - A `technical` item with `"status": "resolved"` is shown as settled and collapsed.
  - A decision that names `components` puts a "?" marker on those map nodes, which is how open
    human decision points show up in the flow.
  - `set_aside` holds real observations that have nothing to do with the assigned feature. They sit
    in one collapsed line at the bottom of the panel. Keep it to the few the user might want to
    mention; most unrelated observations belong nowhere on the dashboard.
- **Guide** is the walkthrough the dashboard opens on: one discussion objective per step, shown
  at the top of the Overview, with a strip of the steps, Back and Next, and a bar at the bottom of
  every panel that keeps the current step in view. `facilitation.md` says which steps to write for
  each stage. For the guide as a whole:
  - `phase` names the stage: `review`, `plan` or `demo`. The user's position is kept across
    rebuilds while `phase` and the step `id`s stay the same, and restarts when `phase` changes.
  - `title` is shown above each step ("Repository walkthrough", "Feature plan", "Demonstration").
    `start` is the `id` of the step to open on, when it is not the first.

  For each step:
  - `objective` is the heading: what this step establishes. `short` is the two- or three-word
    version for the strip and the Next button.
  - `say` is one plain sentence stating the finding. It is shown as the lead line and on the bottom
    bar, so it must read as a statement about the system, not as an instruction to a speaker.
  - `understand` is one to three short points: what we are looking at, what it means, why it
    matters. `heading` is the label over them; leave it out for "Current understanding", or use
    "System behavior", "Proposed change" or "Verification" where that fits better.
  - `example`, `flow` and `visual` are the ways to show it; use the one that makes the point.
    `"visual": "map"` puts the architecture map in the step, and `"focus": true` dims everything
    the feature does not touch.
  - `discuss` is what to raise, if anything. `{ "decision": "<id>" }` links a decision: the step
    shows its question, the plausible answers with what each means, and the recommendation, and the
    answer can be recorded there. Otherwise give `type` (`point` for something worth raising,
    `question` for something a stakeholder must answer, `decision` for a decision that is the
    user's, `approval` for the go-ahead to change code), `text`, and where it helps `question` and
    `whom`. Leave `discuss` out and the step says no stakeholder input is needed.
  - `next` is the one thing to do now. It is always shown.
  - `panel` is the panel that holds the supporting detail (`map`, `components`, `feature`,
    `decisions`, `verification`, `next`), with `component` to preselect one. `details` adds
    expandable lists inside the step.
- **Examples** make behavior concrete before any terminology. An `example` is either a sentence or
  two, or an object: `rows` are the values (label, value, optional note; `"mark": "gap"` for the
  value that is wrong, `"new"` for one the change adds); `text` is raw output when that is clearer;
  `checks` and `not_checked` say what the system verifies today; `result`, `problem` and `desired`
  say what happens, why it matters and what should happen; `caveat` says what the example does not
  establish. `basis` is required: `verified` (read in code or observed in a run), `illustrative`
  (constructed), `inferred` or `assumed`, with `source` saying how it was observed.
- **Flows** show before and after as chains of steps: each chain has a `title` and `steps` (a
  label, an optional note, and `"mark"`: `new`, `changed`, or `gap` for where the problem is).
- **Walkthrough** is the older form of the guide (six fixed steps keyed `understand`, `trace`,
  `impact`, `decide`, `verify`, `implement`, each with `attention`, `note` and `cue`). Data that
  has it still loads and is shown as a guide. Write `guide` instead.
- **Readiness `status`** is `ready`, `needs-setup`, `blocked` or `unknown`. Use `unknown` rather
  than guessing.
- **`ran`** on any command is `false` unless you actually ran it in this session, in which case
  put what happened in `result`.
- **`locations[].path`** is relative to the repository root; the dashboard joins it to `repo.path`
  when the user clicks to copy.

## Limits

- Do not put numbers on the dashboard that you did not observe. `overview.facts` is for observed
  facts such as file counts or the test runner's name, not estimates or scores.
- The only counts the template derives itself are counts of items in this file (components, open
  decisions, tests, checkpoints).
- Keep it proportionate. A small repository has four or five components; do not split one function
  into several nodes to make the map look fuller.

## Fields for a feature in progress

`/feature` edits this same file as a feature moves from proposal to working code, and rebuilds the
same dashboard. These fields are all optional and the review can ignore them.

```json
{
  "feature_impact": {
    "status": "proposed",
    "problem": {
      "today": "What the system does now, as observed",
      "desired": "The behavior the feature is meant to produce, and its practical value",
      "gap": "The difference between the two",
      "shown_by": "How the problem was demonstrated: the command run and what it printed, or 'read in code, not run'"
    },
    "changes": [ { "path": "src/app.py", "line": 42, "symbol": "handle_request()", "what": "What changed here, in plain terms" } ],
    "examples": [ { "label": "What this example shows", "command": "exact command", "ran": true, "before": "output before the change", "output": "output after the change", "note": "…" } ],
    "limitations": ["What the implementation does not handle, and what production use would need"],
    "future": ["A proposed improvement that was not done"]
  },
  "decisions": {
    "product": [
      {
        "principle": ["The underlying problem, from first principles, in one or two short paragraphs"],
        "options": [ { "answer": "A. …", "implementation": "…", "verification": "…", "tradeoffs": "What this option costs and how it could fail" } ],
        "decided": "A. Warn and continue. Agreed with the product owner."
      }
    ]
  },
  "verification": {
    "tests": [ { "name": "test_warns_on_conflict", "location": { "path": "tests/test_cli.py", "line": 30 }, "status": "passed", "covers": "…", "establishes": "What a pass does and does not show" } ],
    "criteria": [
      {
        "criterion": "The acceptance criterion, as observable behavior",
        "result": "demonstrated",
        "tags": ["New feature test", "End to end", "Simulated model"],
        "situation": "The input or situation tested",
        "expected": "The behavior expected",
        "actual": "What actually happened",
        "establishes": "What the result establishes",
        "does_not_establish": "What it does not",
        "location": { "path": "tests/test_cli.py", "line": 30 }
      }
    ]
  },
  "guide": { "phase": "demo", "title": "Demonstration", "steps": [] }
}
```

- `feature_impact.status` is `proposed` while the approach awaits approval, `approved` once the user
  has agreed it, and `implemented` once the code is written and has been run. It appears beside the
  feature in the header and on the Feature impact panel.
- `problem` sits under the feature's own words. `shown_by` is where observed behavior is separated
  from assumption: say what was run and what came back, or say that it was read and not run.
- `changes` replaces the implementation path on the panel once there is real code: one entry per
  file and function touched, new files included.
- `examples` are real runs. `output` is what the command actually printed; `before` is what the same
  command printed before the change, when that was captured. Never write an output that was not observed.
- `limitations` and `future` keep finished work apart from ideas: `future` is shown under
  "Proposed next, not done".
- `principle` is the expandable first-principles explanation on a decision card. `tradeoffs` adds a
  line under an option. `decided` records the agreed answer: the card shows "Agreed", stays open, and
  no longer counts as needing an answer.
- `tests[].status` is `passed`, `failed` or `not-run`, from an actual run. `establishes` says what a
  pass shows and what it does not.
- `criteria` is the Verification panel's first section: one entry per consequential acceptance
  criterion. `result` is `demonstrated`, `partly`, `not-demonstrated` or `not-run`, from what was
  actually observed. `tags` say what kind of evidence it is: new feature test or regression,
  component or end to end, simulated model or real model.
- The `guide` changes with the stage: `/feature` replaces the review's steps with the `plan` steps
  before the approval gate and with the `demo` steps after verification.

## Feedback and updates

Two optional fields connect the dashboard to the conversation. Both are written by the session,
never by the page.

```json
{
  "feedback_log": [
    {
      "id": "a-who-consumes-mpd1",
      "kind": "answer",
      "decision": "who-consumes",
      "text": "Who consumes the output: an application consumes it",
      "outcome": "Decision 2 is agreed. Findings now travel inside each invoice's JSON."
    },
    {
      "id": "f-1kz4er",
      "kind": "correction",
      "text": "Most invoices arrive as scanned PDFs, not text files",
      "outcome": "Recorded as a limitation: scanned PDFs are outside this change.",
      "step": "trace",
      "phase": "review"
    }
  ],
  "update": {
    "at": "2026-12-14T09:10",
    "note": "Feedback from the review is incorporated: decision 2 is agreed.",
    "resume": "d1"
  }
}
```

- **`feedback_log`** is the record of what was recorded on the dashboard and what was done with
  it. Add one entry for each item of a pasted handoff that you acted on.
  - `id` is the item's id exactly as the handoff gives it in square brackets (`a-…` for an answer
    to a decision, `f-…` for a note). The page uses it to show that item as "Incorporated by
    Claude" and to drop the browser's own copy.
  - `kind` is `answer`, `correction`, `assumption`, `requirement` or `feedback`. `text` is what
    was recorded. `decision` is the decision's `id`, for an answer; its card then shows the outcome.
  - `outcome` is one sentence on what changed, or why nothing needed to.
  - `step` and `phase` are copied from the handoff when it gives them ("recorded at review step
    trace: …" is phase `review`, step `trace`). While the guide is in that phase the entry is also
    shown on that step; in every phase it is listed on the Decisions panel.
  - Something relayed in the conversation gets an entry too, with an id you make up beginning
    `r-`, so the record of feedback is complete.
  - Never remove entries. They carry the recorded feedback from the review through the feature
    plan to the demonstration.
- **`update`** tells the user what a rebuild changed and where to look. `note` is one line, shown
  in a banner above the guide until dismissed. `resume` is the `id` of the guide step to open on;
  the page goes there the first time it loads this update and afterwards keeps the user's own
  position. `at` is any value that differs from the previous update, such as the time; without a
  new `at`, a repeated note is not shown again.
- The page shows three states for anything recorded on it: "Recorded here · not sent",
  "Exported · not yet incorporated" (the user pressed Copy or Save) and "Incorporated by Claude"
  (the id is in `feedback_log`, or the decision has a new `decided`). Nothing moves between the
  page and the session automatically.
