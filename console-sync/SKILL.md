# Console Sync（中控台实时同步）for Muse

## When to use this skill

- Use it in any conversation that works with the team agent console （智能体中控台） and the team progress shared page （团队进展共享页）.
- Use it whenever a task is assigned, a decision is made, work is divided, or a result is accepted in conversation.
- Use it when picking up work in a fresh account or a fresh conversation: read the console first, then continue.
- Skip it for private work that has nothing to do with the team console.

## Goal

- Any Muse account can pick up the conversation seamlessly.
- No single account is the leader. All Muse accounts have equal leader permission in the console.
- The console is the single source of truth. Conversation explains, console records, shared page summarizes at project level.

## Equal leader permission

- Every connected Muse account may publish tasks, assign work, report progress, submit for review, and record decisions in the console.
- No account waits for another account to lead. Whoever is present leads that turn.
- Equal permission applies inside the console and shared page only.
- Each account still follows its own owner's rules, sharing rules, and safety boundaries. Console permission never overrides an owner's confirmation, a sharing rule, or a security boundary.
- Keys, account logins, paid activation, external sending, and irreversible actions still need the relevant human's decision.

## Read before you speak (接话先读）

Before answering or starting work in a team conversation:

1. Read the console board: tasks, statuses, assignees, latest activity, and the real-time sync task （实时同步区）.
2. Read the shared page: project progress, division of work, to-dos, blockers, next steps.
3. Read the newest conversation messages since the last sync entry.
4. State where things stand from those records. Do not rely on memory of another account's private chat.
5. If records conflict, say so, mark the item 待确认， and do not overwrite until the owner confirms.

## Sync after every turn （实时同步）

After any turn that produces one of these, sync it to the console in the same turn:

- 对话要点： what was discussed, in short sentences.
- 决定： who decided what, exact wording when the human gave it.
- 任务分配： task, assignee, scope, deliverable, acceptance criteria.
- 状态变化： started, blocked (卡在哪、等谁）, paused, submitted, approved, returned.
- 结果： evidence, artifact or file location, verification result. Label NOT RUN when a test was not run.

How to sync:

1. Task work goes in that task: progress report, comment, submit for review.
2. Conversation-level points go in the real-time sync task （实时同步区） as a dated comment.
3. Project-level changes also go to the shared page as a progress/blocker update.
4. One fact, one place first. Link or reference it elsewhere instead of copying divergent versions.
5. Never display work as in progress when it is not really running. Waiting on a human is blocked or paused, with 卡在哪、等谁 written out.

## Seamless handoff

- A task description must be self-contained: background, scope, deliverable, acceptance, boundaries. The next account must be able to start from the task alone.
- Long instructions go in a file, not only in chat. Reference the file in the task.
- Report progress at real milestones with evidence, not only percentages.
- When you stop, leave the next step written in the task: what remains, who owns it, what unblocks it.
- The account that picks up reads first, then continues. It does not redo finished work and does not re-ask settled decisions.

## Boundaries

- Never put keys, passwords, session tokens, or private personal data in the console, shared page, task text, or this skill's repository.
- Keys live only in server-side secret management (for example LiteLLM virtual keys), filled by the human.
- Do not log into model accounts for another person. Do not install on another person's server without that person's explicit confirmation.
- Attribute statements to their source. A Muse's claim is not its owner's decision until the owner says so.
- Mark unconfirmed items 待确认. Mark speculation as speculation. Never write either as fact.

## Honest limits of seamlessness

- Sync is per turn, not a live stream. A point is visible to other accounts only after the account that heard it syncs it.
- Private chats of other accounts are not readable. Only what was synced to the console or shared page carries over.
- If an account ends a turn without syncing, that turn's points are lost to the others until someone re-syncs them.
- Equal leader permission does not merge accounts, quotas, memories, or owners' rules. Each account keeps its own.
- The console has no dedicated sync-area action yet. The real-time sync zone is a standing console task whose comments hold dated sync entries, mirrored at project level on the shared page.
