---
name: self-evolving-agent
description: Run a Claude agent that learns from its past runs and gets sharper over time. After every task, the agent writes a short note about what worked and what did not, and future runs read those notes before picking tools or planning steps. Use when the user says "make this agent smarter over time", "have the agent learn from its mistakes", "self-improving agent", "agent with memory of what worked", or invokes /self-evolving-agent.

---

# Self-Evolving Agent

Most AI agents start from zero every time you run them. This one keeps a
notebook. After each task, it writes a few lines about what worked and what
blew up. Before the next task, it reads the notebook and adjusts. Same
model, no fine-tuning, no retraining, but the agent gets noticeably better
week over week because it stops making the same mistake twice.

**Why this works:** LLMs forget everything between sessions. Fine-tuning is slow and expensive.
But a plain text notebook is neither. Giving the agent a structured way to
record lessons and re-read them before acting turns one-shot prompting into
something closer to an employee who remembers last Tuesday.

## Non-negotiable rules

1. Cap how much the notebook can grow. Without a size limit the agent will fill pages with self-referential junk and eventually rewrite itself into uselessness. Default cap is 80 lines.

2. Never let the agent edit the cap, the workflow, or its own system prompt. Notebook entries are about tasks, not about the agent itself.

3. Promote a tool or strategy only after it has succeeded 3 times. One-off wins are noise.


## Default workflow

### 1. Parse the request

Extract from the user's message:
- **Task** the agent is being asked to do (required)
- **Notebook path** where lessons are stored (default `.claude/notebook.md`)
- **Promotion threshold** (default 3 successes)

If the notebook path does not exist, create it with an empty `## Lessons`
section.

### 2. Read the notebook before acting

Open the notebook. Scan for lessons tagged with keywords from the
current task. Lift the top 5 most relevant lessons into working context.
Do not load the whole notebook, lift only what applies.

### 3. Do the task

Plan and execute as normal, but when choosing between two tools or two
approaches, prefer whichever the notebook says has succeeded before on
similar tasks. When no lesson applies, act on first principles and flag
the choice as a candidate for a new lesson.

### 4. Write one lesson at most

At the end of the task, decide whether anything happened that is worth
remembering. If yes, append one entry of the form:

```
- [YYYY-MM-DD] [task-tag] Lesson in one sentence. Success count: 1
```

If a matching lesson already exists, increment its success count instead
of adding a duplicate. If the notebook is over the size cap, drop the
oldest entry with success count 1 before appending.


## Configuration

| Parameter | Default | Description |
|---|---|---|
| notebook_path | .claude/notebook.md | Where lessons are stored |
| size_cap_lines | 80 | Maximum notebook length before pruning |
| promotion_threshold | 3 | Success count needed for a lesson to be trusted |

## Edge cases

- **Notebook contradicts itself.** If two lessons disagree, trust the one with the higher success count. If both are at 1, trust neither and act from first principles.

- **First run.** Empty notebook is fine. Act normally, write the first lesson at the end if anything was worth recording.

- **Agent tries to add a lesson about itself.** Reject. Lessons describe the task domain, not the agent's own prompt or workflow.


## Output files

| File | Description |
|---|---|
| .claude/notebook.md | Append-only log of task-specific lessons |

## Cost / rate-limit considerations

The notebook read adds one file-read per run. No extra model calls. Token
cost scales with notebook size, which is why the size cap matters.
