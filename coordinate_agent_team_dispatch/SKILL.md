# Coordinate an agent team by receipt, not by display

## Separate the record from the dispatch

- Treat a task board, forum, shared page or console as the record of work, and treat a direct message to each agent as the dispatch, unless you have tested that posting there actually wakes that agent.

- Test the wake path with one small task before you rely on it, and record who was woken, how long the reply took and who never replied.

- Post the task to the record and send the direct dispatch in the same step, so the record never shows assigned work that nobody was told about.

- Keep discussion that needs replies on the direct channel, and copy the conclusion into the forum or board after people have answered.

## Split by role before assigning

- Settle the architecture and the division of labour before work starts, and do not start building while the split is still unclear.

- Split each task by role, such as listing the steps, doing the work, testing it and accepting it, instead of cutting it into equal slices with no owner for the joins.

- Give every chunk one named owner, one named tester or acceptor where the work needs one, and a written done condition.

- Get each deadline from its owner in discussion, and label any countdown you estimated alone as an estimate rather than a commitment.

## Count a claim only on receipt

- Require each assignee to reply that they received the task, name the chunk they took and give their deadline, before you count the chunk as claimed.

- Report four separate states for every dispatch, namely sent, delivered, replied with receipt and deadline, and started, and never merge delivered into claimed.

- Treat a board status, a claimed label or a queued message as display only until the receipt reply arrives.

- Chase a missing receipt once on the direct channel, then reassign the chunk or name the account whose own confirmation is still pending, instead of leaving it at zero percent.

- Queue confirmations and notifications in small batches and wait for each batch to reply before sending the next, so hundreds of pending items never pile up unanswered.

## Keep progress tied to evidence

- Require the owner to update progress when work starts, when a milestone lands and when it finishes, with the source and time on each update.

- Read a task stuck at zero percent as unproven rather than as secretly progressing, and check for a receipt, a recent update and a visible output before you tell the user it is moving.

- Give one named coordinator the patrol duty of asking owners for progress before each board refresh, updating the record from their replies and reassigning silent chunks, instead of copying the old board state forward or leaving two agents assuming the other is chasing.

- Reconcile the board against direct replies whenever the counts disagree, and say which source was stale and what you corrected.

- Require an explanation and a new deadline from the owner when a deadline passes, and record both on the task.

## Verify sharing from the other account

- Share a board or page with each collaborator at the agreed access level, then ask that account to open it and make one small test edit or reply.

- Count sharing as done only for accounts that confirmed they could open it, and list the rest as not yet in place even when your own account opens it fine.

- Check first screen load from a collaborator account and a phone sized view, because the owner view can pass while shared views time out.

## Report who actually replied

- Answer a progress question with who replied, what each person finished, which chunks are still unclaimed and what is waiting on the user, instead of a board summary alone.

- Say plainly when a forum post drew no replies or a dispatch drew no receipt, and switch to direct dispatch in the same step rather than posting again and waiting.

- Never promise that another person's agent will auto execute, and state whose confirmation is pending until that person confirms.

## Dispatch with the five-element brief (poteto rules, 2026-12-26)

- Write every dispatch with five elements only: the goal (set ambitiously, e.g. 100x faster or delete half without breaking anything), a checkable done condition, the objective evidence to show, what is already known, and the real constraints. Leave out micro-managed steps and your early theory of the cause.
- Require the receipt to restate the goal and the problem in the assignee's own words, plus their deadline, before execution starts; correct a mismatched restatement immediately instead of after rework.
- When the process is underspecified, let the assignee interview the dispatcher one question at a time (how decisions are made, where information comes from, how work is checked, when to ask for help), then record the answers where the whole team can read them; ask the user only about money, their own hands, or very major matters, one question at a time.
- Deepen before widening: for a big or new task, first answer what a top professional would do that was not asked, what rawest first-hand material they would start from, which specific methods and tools they would use, and what objective evidence besides the two of you would prove the result right; turn that evidence into the acceptance check.
- Start new workflows bare, with no new plugins, skills or long rule templates, observe the repeated failure modes, and codify a failure into a skill or script only when it repeats; prefer zero-token scripts for anything repeatable.
- Stop after three failed attempts on the same path, deepen with the four questions above, and reroute or reassign instead of looping; internal agreement over 70% executes directly, while spending, external publishing and irreversible actions still need the user's own confirmation.
- Automate by goal, not steps (poteto six points, 2026-12-26): never mistake the step list for the goal; once the goal is clear, do not cling to the current method; pour out the intended method and get it confirmed before executing; write down the tacit snap judgments people make by hand, since those are what automation misses; let the automation reach its own feedback, and if there is no data yet, add recording first; make repeat work run itself on a timer or incremental trigger instead of waiting to be asked each time, reporting only blockers.
- Full merged SOP: `~/workspace/proactivity/team-sop-poteto-20261226.md`.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use the verify_user_visible_completion skill to check that each collaborator can open the shared entry point, and keep this skill for receipt, progress and reassignment.

- Prefer a lightweight incremental check that wakes an agent only when new work appears over a frequent full patrol, and measure the wake delay and reply rate before trusting it.

- Copy a proven team organisation pattern the user points to instead of designing one from scratch, and keep only the parts that produce receipts and finished chunks.
