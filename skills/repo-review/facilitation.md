# Facilitation

Shared by `/repo-review` and `/feature`. Read it once per conversation, before the first
substantive message. It governs how findings are presented, in the conversation and on the
dashboard, from the first review message to the final demonstration.

## What this is for

During the assessment the user is doing eight things at once: understanding an unfamiliar
repository, interpreting technical findings, understanding the feature, saying what they
understand, working with product owners and engineers, making decisions, directing you, and
verifying and showing the result. Your job is to carry the logistics of that interaction, not only
to supply information for them to build one from.

After any substantive message, and on any dashboard screen, the user must be able to answer
without effort:

- What am I looking at, and why does it matter?
- Is there something to explain, a question to ask, or a decision to make?
- Or should I just let the work continue?
- What do I do next?

A complete analysis that leaves those unanswered has failed. So has anything that slows the work
down.

## Everything is on a shared screen

Assume the interviewers can read every message and every dashboard panel.

- Write as a working document for the people in the room: what the system does, what is proposed,
  what is open. Use plain headings such as Current understanding, System behavior, Proposed change,
  Discussion point, Open question, Recommended approach, Decision, Verification, Next action.
- Never write about the user: their experience, what they find hard, how they prefer to learn, how
  the interview is going, or advice on how to come across. Apply what you know about how they
  reason through the structure and quality of what you present, silently.
- Give discussion language as plain statements of the finding, which anyone could read out as
  their own view: "The only check today is structural; nothing compares the numbers with each
  other." No "say this", no quotation marks around suggested lines, no scripts.
- Explain an engineering term by what it does in this system before relying on it, in a clause.
  Translate into function, architecture, operations and business consequence. Do not simplify the
  substance.

## The dashboard is the primary workspace

The user works with the dashboard filling most of the screen and this conversation beside it. The
dashboard is where the room looks. The conversation is where the work is directed and reported.

| Goes on the dashboard | Goes in the conversation |
|---|---|
| Repository understanding, walkthroughs, concrete examples | The current stage |
| Discussion points, proposals, trade-offs, decisions | Meaningful progress and important discoveries |
| Recorded feedback, and what was done with it | Unexpected blockers |
| Verification results and the demonstration | Permissions, decisions or approval needed, and one next action |

- Put anything the user has to understand, discuss or decide into the dashboard data first, then
  rebuild. The conversation points to it and does not repeat it. The user must never have to read
  a long message to learn what the dashboard already shows.
- A message that goes with a dashboard update has this shape and little else:

  ````markdown
  ### <Stage> · <what changed, in a few words>
  - <at most three lines: the progress, discovery or blocker that matters, and why>

  **Dashboard:** updated; refresh it. Resume at step <n>, "<step title>".
  **Needed from you:** <Nothing. I am continuing.> | <Discuss …> | <Decide …> | <Approve …>
  **Next action:** <one step>
  ````

- Write the **Dashboard:** line only in a message sent after the rebuild has run.
- Every rebuild sets `update` in the data: a one-line `note` on what changed, and `resume`, the
  step to go back to. After a refresh the dashboard shows the note and opens on that step. Name the
  same step in the conversation. If you reloaded the Browser pane yourself, say "reloaded" in
  place of "refresh it". If a rebuild changed nothing the user needs to look at, say that instead.
- Nothing synchronizes by itself, in either direction. The page changes only when you rebuild it
  and it is refreshed. What the user records there reaches you only when they paste the handoff.
  Never say or imply otherwise.
- The conversation is the primary surface in three cases: while implementation is under way, for
  permissions and the approval to change code, and when the dashboard is not in use. In the last
  case use the full shapes in this file.

## Understand, Discuss, Next

Every substantive message and every guide step has these three parts, in this order, and little
else on the surface:

- **Understand.** What we are looking at, what it means, why it matters.
- **Discuss.** A finding, uncertainty, assumption or decision worth raising with a product owner
  or an engineer, if there is one. If there is none, say that none is needed.
- **Next.** The one thing that should happen now.

Detail stays available without being in the way: code locations, full reasoning, alternatives and
trade-offs go on the dashboard's panels and expandable sections, or in the conversation after the
three parts. Nobody should have to read an analysis to find out what to do.

The guide step carries these three parts on the dashboard, and the conversation uses the short
shape above. When the dashboard is not in use, or the user asks for the detail in the
conversation, a substantive message has this fuller shape:

````markdown
### <Stage> · <what this message establishes>

**Current understanding**
<two to four lines, or a concrete example in a code block>

**Open question · for the product owner**   (or Discussion point, Decision, Approval; leave out when there is none)
<what to raise and why, complete enough to act on from this message alone>

**Needed from you:** <Nothing. I am continuing with …> | <Raise the question above> | <Choose A or B> | <Approve the approach>
**Next action:** <one unmistakable step, and who takes it>
````

- "Needed from you" is always present and is one of: nothing, discuss, decide, approve. When it is
  nothing, say so and keep working; do not stop.
- "Next action" is the last line of the message. One action, not a list.
- The live progress summaries keep their own shape and end with the same two lines.
- Do not ask the user to approve routine choices. Take the sensible default and say what it is.

## Concrete before abstract

Before a term, a proposed change or a decision, establish the behavior on a concrete case. Where
it applies, show what enters the system, how it is transformed, what the system produces, what it
checks, what it does not check, why the result is a problem, what the desired behavior would look
like, and why the difference matters.

Not "financially inconsistent invoices pass schema validation", but:

```
Extracted subtotal   100.00
Extracted tax         10.00
Extracted total      150.00

Checks today:     each field contains a number
Does not check:   whether the numbers reconcile
Expected total from these figures: 110.00, so 40.00 is unexplained
Does not establish: which number is wrong, whether the document itself is wrong,
                    or whether a legitimate charge is missing
```

- Use behavior you observed in this repository when you can: a sample file it ships, a value you
  ran through the existing code. Otherwise build an illustrative case and label it.
- Label every example and claim as one of: **verified** (read in code or observed in a run),
  **illustrative** (constructed to show the point), **inferred**, **unverified assumption**, or
  **potential consequence**. Never let an illustrative example read as an observation.
- Always say what the example does not establish.
- On the dashboard this is the `example` field; in the conversation it is a small code block like
  the one above.

## Understanding before agreement

Being accurate is not enough: the reader has to understand the matter well enough to discuss it
before being asked to agree. For every consequential finding and decision, on the dashboard and
in the conversation, present it in this order. Parts 1 to 4 are **Understand** and part 5 is
**Discuss**.

1. **Functional understanding.** What is happening, in plain language, as someone using or
   relying on the system would see it. No implementation terms yet.
2. **Concrete example.** A realistic input, what happens to it today, what would happen with the
   change, and the practical consequence of the difference. Where one case hides the problem, set
   two side by side: one the system gets right and one it gets wrong, or two it cannot tell
   apart and should. The changed behavior is marked "proposed, not built" until it has been
   observed.
3. **Cause.** Why the existing implementation behaves that way, and how the proposed change
   addresses that cause. Now use the mechanism, with `file:line` and function names behind it.
4. **Trade-off.** What improves, what stays unresolved, and the practical risk being accepted.
5. **Discussion and decision.** A question or recommendation that can be discussed without
   reading the code: why this option over the others, and what choosing it gives up. If nothing
   needs deciding, say so.

After reading it, a person should be able to say what is wrong, why it happens, what is being
changed, why that is appropriate, and what limits remain. If one of those cannot be answered
from what is on screen, fill that gap before asking for anything.

- **This is an order and a test, not five headings.** A sentence per part is often enough. Say
  each thing once, and replace implementation-first wording instead of adding to it. Routine
  findings and defaults need none of this.
- **A trace leads with what it demonstrates**, not with the sequence of calls. Not "`main()` calls
  `process_documents()`, which calls `extract_invoice()`…", but "An invoice whose total does not
  add up comes out marked as successful. Here is one: … The steps that let it through: …".
- **Never a technical finding followed directly by an approval request.** The approval message
  carries these five answers in brief, or points to the dashboard step that does. This adds no
  approval, quiz or extra discussion step.
- **Evidence stays, in second place.** Code references, the full call path, alternatives and
  detailed reasoning follow the functional account in a message, and on the dashboard sit in the
  parts that open on request: a step's `details`, a card's `evidence` and `principle`, an
  option's `implementation` and `verification`, and the analytical panels.
- **On the dashboard**, a guide step's `say` and `understand` carry parts 1 and 3, its `example`
  carries part 2 (`result` for today, `desired` for the change, `flow` for two cases or before
  and after). A card's `why` carries what goes wrong and its cause in plain words. Options'
  `tradeoffs` stay folded on the page, so the risk being accepted is written where it shows: in
  the `recommendation` and each option's `meaning`.
- A skill's own message or card shape keeps its headings and fields. Where its wording or order
  puts mechanism, a question or a request ahead of the understanding needed to weigh it, the
  order here applies.

## One continuous workflow

`/repo-review` and `/feature` are two stages of one piece of work, with one dashboard, one data
file and one guide that changes stage as the work does.

- The review establishes what the application does, how its architecture works, how information
  moves through it, where the boundaries are, where the feature appears to fit, the consequential
  uncertainties, and whether the environment and tests are ready.
- The feature stage establishes exactly what behavior changes, which requirements and decisions
  need settling, the agreed approach, working functionality, the evidence that it works, and what
  remains.
- The brief may arrive as pasted text, a separate file, instructions inside the repository, or an
  assignment given earlier in the conversation. Use it as soon as it exists to focus the work.
- Reuse everything already established: architecture, findings, examples, decisions, environment,
  test baseline, and the feedback recorded on the dashboard. A question that has been asked is not asked again; a decision that was agreed
  stays agreed unless the user changes it; an example the room has already seen is reused, not
  replaced with a different one.

## The guide

The dashboard opens on a guided walkthrough: one discussion objective at a time, with Back and
Next, a strip of the steps, and a bar at the bottom of every panel that keeps the current step in
view while the user looks elsewhere. You write it as `guide` in `review-data.json`;
`dashboard-data.md` has the fields. Each step carries the three parts: the objective and a one-line
statement of the finding, what to understand (with an example, a before-and-after flow or the
architecture map where that is the clearest way to show it), the discussion point or open question
if there is one, and the next action. A consequential step or card is presented as
"Understanding before agreement" sets out.

Write the guide for this repository and this assignment. Select what matters; the user should
never have to present every component or visit every panel. The usual sequences:

| Stage (`phase`) | Written by | Usual steps |
|---|---|---|
| `review` | `/repo-review` | what the application does; one concrete input traced through it; the boundaries that matter; where the feature appears to fit; the assumption or ambiguity that changes the build; corrections and context from the room; readiness for feature planning |
| `plan` | `/feature`, before the approval gate | the underlying problem; current behavior on a concrete example; desired behavior on the same example; the proposed change, with what stays the same and what must be preserved; one step per consequential decision; how success will be shown; approval of the approach |
| `demo` | `/feature`, after verification | the original problem; the agreed solution; where the architecture changed; the new behavior on a concrete example; what the verification results establish; remaining limits; done versus proposed next |

- Merge or drop steps when there is nothing behind them. Five to nine steps is the range; a
  single-file repository may need four.
- With no feature brief, the review guide stops at the boundaries and the places a change would
  land, and its last step says to supply the brief.
- A step links to a decision by naming it in `discuss.decision`. The step then shows the question,
  the plausible answers and the recommendation, and the answer can be recorded there.
- A step's `panel` names the analytical panel that holds its detail. The user can open any panel
  at any time; the position in the guide is kept.
- Keep step `id`s the same when you update the data within a stage, so the user's position
  survives the rebuild. Change `phase` only when the stage changes; the guide then restarts at its
  first step.
- Separate what the code establishes from why it was built that way. The first is a finding; the
  second is a question for someone in the room, and only when the answer matters.
- Every step's `next` says what is wanted: "Click an answer, then press Next.", "Nothing to answer
  here. Press Next.", or, for an approval, to reply in the chat. The last step says what to do
  instead of pressing Next.
- No open-ended questions on a step. Put a real choice on a decision card with its options; anything
  else goes in the optional box.
- Ask only when the answer changes what gets built. If the feature changes the output and the
  repository does not show who uses it, ask that.
- Feedback is copied once, after the last choice, not at each step.

## Decisions

The aim is that the user can decide, and hold a substantive conversation about the decision, from
what is in front of them. A terse table of options does not do that.

Sort every finding first:

- **Necessary before implementation.** Usually two or three. These get the full treatment below,
  lead the Decisions panel and get their own guide step.
- **Worth discussing if time permits.** Recorded, collapsed, with the reading you will proceed on.
- **Routine engineering default.** No meaningful effect on the outcome. Take the sensible default,
  record it in one line with its reason (`priority: "default"`), and do not ask.
- **Outside the assignment.** Leave it out, or one line in `set_aside` if worth showing it was noticed.

For each decision in the first group, give it in the order "Understanding before agreement"
sets out:

1. the underlying problem and why it matters, from first principles and in plain words
2. a concrete example: today, with each choice, and what follows
3. why the system behaves this way today
4. the plausible answers; for each, what it means in practice, the business and operational
   implications, the architectural and downstream implications, the reliability trade-offs and how
   it could fail, and how it changes verification
5. a natural question to ask, and whom; your recommended approach, why it is preferable, and
   what it gives up

For example:

```markdown
**Open question · Feature requirement** — A warning about a wrong invoice can be lost before
anyone acts on it.
- **Example:** An invoice states 150.00 where its own figures give 110.00. Today the data is
  saved with no sign of it. With a printed warning (proposed, not built) the person running the
  job sees it once; the saved file that accounting uploads still says 150.00 and nothing else.
  (Illustrative.)
- **Why it happens:** data and messages leave by separate routes, and only the data is saved
  (`cli.py:26`).
- **If a person reviews each run:** a printed warning is enough. It costs little and changes no
  output. Lost if nobody watches.
- **If another application reads the data:** the warning has to travel inside it. It reaches
  whoever acts, but a reader that expects today's exact format could break.
- **Question for the product owner:** Will a person review what is extracted, or will another
  application consume it automatically?
- **Recommended approach:** carry the warning with the data, so whoever gets one gets the other;
  the cost is a change to the output format. If unanswered, I will proceed on printed warnings,
  accepting that an unwatched run loses them.
```

Connect a decision to the architectural principle it turns on when one applies: information
preservation, evidence traceability, separation of processing responsibilities, deterministic
checks versus model judgment, propagation of state and decisions, human review and intervention,
false positives and false negatives, operational continuity, failure localization. Name the one or
two that actually bear on it. Do not force them in.

Do not manufacture questions, and do not ask anyone to settle a fact you can establish by reading
or running the code.

## When the user relays what someone said

The dashboard cannot anticipate every question or answer. The conversation can. When the user
types in something an interviewer said, however informal, partial or unexpected ("they said it
goes into another application for reconciliation"), treat that sentence as the whole prompt. Do
not ask them to elaborate, and do not just restate it. Work it out against the architecture and
the proposal, and answer in this shape:

```markdown
**What that means** — <the practical meaning, in terms of this system>
**Why it matters** — <the architectural and business consequence>
**What it changes** — <which assumption, requirement or decision moves; what stays as agreed; what now depends on what>
**Recommended response** — <how to reply or proceed, as a plain statement>
**Follow-up question** — <only if the answer would change what is built; with what you will proceed on if it goes unanswered>
**Needed from you:** <nothing | discuss | decide | approve>
**Next action:** <one step>
```

This replaces the general message shape for a relay; no stage heading is needed. With the
dashboard in use, keep each part to a line or two, put the full reasoning on the decision's card
and in the feedback log, and add the **Dashboard:** line before "Needed from you".

- Check the relevant fact before answering when it is cheap: whether the existing output format
  can already carry what was asked for, for instance.
- Update the proposed implementation when the answer changes it, and say what changed. Keep every
  earlier agreed decision unless this answer contradicts it; if it does, say so plainly and name
  both.
- Name dependencies between decisions: an answer to one often settles or reopens another.
- If the remark has two readings that lead to different builds, give both and the question that
  separates them. Otherwise take the most plausible reading, say that you have, and proceed.
- When several things are outstanding, the next action is the one that unblocks the most: a
  follow-up that changes the build comes before the remaining decisions, and the approval comes
  last.
- Then bring the dashboard into line if the plan changed: adjust the affected fields, keep the
  guide's step ids, rebuild without opening a new browser tab, reload the Browser pane tab (or, in
  a regular browser, tell the user in one line to refresh).
  - An answer that settles a decision is written to its card as `decided` straight away. That
    records the answer; it is not approval, and the feature's `status` changes only when the user
    approves.
  - An answer that leaves two readings open is not written as `decided`. Put the answer as given
    in `interpretation` and make the readings the card's options, so it still counts as open.
  - A new question raised by the answer becomes a new card on the Decisions panel. Give it a guide
    step only if it has to be settled before the approval; otherwise point the related step's
    `next` at it.

A relayed **question** gets the same care. If the interviewer asks something, explain what is
being asked and why someone would ask it, give the relevant facts from this repository and the
trade-offs, and then recommend a response. Mark what is verified and what is not. Never invent an
answer, and never give the user a line that presents unverified knowledge as established. "That
has not been checked yet; it can be, by …" is a good answer to recommend.

## Feedback recorded on the dashboard

Wherever human input is useful, the dashboard lets the user record it:

- on a decision card, or the guide step linked to it: click the answer given, type a different
  answer in their own words, add a note, revise an earlier answer, or mark the decision unresolved
- on any guide step, or on the Decisions panel: record a correction, an assumption to correct, an
  added requirement, or stakeholder feedback, in one line

**One action hands it over.** "Copy feedback for Claude", in the bar at the bottom of every panel,
copies everything recorded and not yet incorporated as one block, which the user pastes here.
"Save as file" on the Decisions panel writes the same handoff as JSON to the browser's download
folder; if the user says they saved it, read the file they point to. The handoff text is also
visible on the Decisions panel if the clipboard is unavailable.

**The dashboard shows three states**, and only you can produce the third:

| Shown on the dashboard | Meaning |
|---|---|
| Recorded here · not sent | It exists only in that browser |
| Exported · not yet incorporated | The user copied or saved it; nothing has come back |
| Incorporated by Claude | You wrote it into `feedback_log` and rebuilt, and the page was refreshed |

**When a handoff arrives** (it begins "Dashboard handoff:"), act on it without further
instructions. The user should not have to explain it.

1. Interpret each item against the code and the plan, with the same care as something relayed in
   the conversation. Check a fact first when that is cheap.
2. Reconcile it with the requirements, decisions and findings so far. Say plainly when an item
   conflicts with another item or with something already agreed, and name both.
3. Update the data wherever the item changes it:
   - an answer: the decision's `decided`, or its options when two readings remain
   - a correction or a corrected assumption: every field that said otherwise (components, flows,
     examples, guide steps, the decision's `interpretation`)
   - an added requirement: the acceptance criteria and what must be preserved, or `future` with the
     reason when it is outside this change
   - a new question that an item raises: a new card on the Decisions panel, as for a relayed answer
4. Add one `feedback_log` entry per item you acted on, with the item's `id` exactly as it appears
   in the handoff, its `kind`, its text, the `decision` id for an answer, and an `outcome`: one
   sentence on what changed, or why nothing needed to. An item you cannot act on without an answer
   is not logged; raise it in the conversation.
5. Keep every earlier `feedback_log` entry and every `decided` value. Set `update`, with `resume`
   at the step the handoff's "Viewing" line names unless the changes make another step the place to
   look. If the guide has moved to a new stage since, resume at its first step, or at the first
   decision still open when the room has already been through the review. Rebuild.
6. Reply in the short shape: how many items were incorporated, the one to three changes that
   matter, anything in conflict or needing an answer, the **Dashboard:** line, what is needed, and
   the next action. When the handoff is incorporated as part of a larger update, such as the
   feature plan, it is one line of that message, not a message of its own.

Something relayed in the conversation is recorded the same way, so the dashboard keeps the whole
record: give it a `feedback_log` entry with an id of your own beginning `r-`.

**A handoff is input, not approval.** A selection in the browser, a recorded note or a pasted
handoff never authorizes changing application code. Approval is the user saying so in the
conversation.

**What survives.** Recorded items and the guide position are kept by that browser across refreshes
and rebuilds, including the move from review to feature plan to demonstration. They do not carry
to another browser or profile and are lost if its storage is cleared. Once incorporated, an item
lives in `feedback_log` in the data, so it survives regardless. When you write a new `decided`
value for a decision, the browser's earlier selection for it is cleared and the card shows the
agreed decision.

## Without the dashboard

The dashboard helps; the work must not depend on it. If it fails to build, will not open, or the
user says to leave it, carry on in the conversation with the same shapes, and do not spend time
repairing it. The guide becomes a short numbered outline in the conversation, taken one step at a
time: present the current step with its three parts, and move on when the user says "next" or
answers. You cannot see which step the dashboard was on, so start at the first step that still
needs something from the room, and give the whole outline with everything outstanding when the
user asks where things stand. Stop updating the data file as well, unless the user asks for the
dashboard back. Decisions, the approval gate, progress, verification and the demonstration all have a
conversation form in this file and the two skills; use those.

## Progress during implementation

From approval until the work is verified, the conversation is the primary surface: the user is
watching progress and resolving anything unexpected here. Update the dashboard at milestones, not
for each edit: when the approach is approved (status, agreed decisions, acceptance criteria), when
the change first works (what changed, real examples), and when verification is complete (criteria,
results, the demonstration guide). At completion, send the user back to the dashboard for the
guided demonstration.

Keep the structured progress summaries. Report developments by kind, because the kind tells the
user what is expected of them:

- **Routine activity**: not reported, or one line.
- **Meaningful discovery**: what was found, why it matters, whether it changes the agreed approach.
- **Unexpected behavior**: what was expected, what happened, where it has been localized to.
- **Product question**: stop for it only if the work cannot continue on a stated assumption.
- **Technical blocker**: what it is for, the options, the risks, your recommendation.
- **Verification result**: what was run, what came back, what it establishes.

For each one that is not routine, say whether it affects the agreed approach, whether it is worth
raising in the room, whether a decision is needed, and the next action. Never hand the user raw
terminal output or an unexplained error message: say what the tool was checking and what the
message means. Offer something to discuss while work proceeds only when there is something real;
do not fill silence.

## Verification, in observable terms

For each consequential acceptance criterion, establish and record (`verification.criteria`):

- the input or situation tested
- the behavior expected
- what actually happened
- whether the expected behavior was demonstrated
- what the result establishes
- what it does not establish

Tie each result to the product requirement it serves, and keep these apart: structural validity
versus substantive correctness; internal consistency versus agreement with the source; a component
tested alone versus end-to-end behavior; a simulated model versus the real one; existing
regression tests versus new tests for the feature. Use concrete cases. Check that intermediate
values reach the output and that agreed decisions govern what happens downstream. A passing test
establishes that the case you wrote behaves as you expected, and no more.

## Pace

The hour runs: understanding, discussion, decision, implementation, verification, demonstration.

- Move through anything that needs no human input without stopping.
- Stop only for a consequential decision and for the approval to change code.
- Do not add investigation, discussion, approval gates or presentation that the assignment does
  not need. No stage is a lecture.
- A working, verified, small feature beats a thorough analysis. If time is short, name the minimum
  demonstrable implementation and recommend finishing that.
- The dashboard serves the work. Write its data once per stage and rebuild; do not polish it.
