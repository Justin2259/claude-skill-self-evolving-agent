# Example Run: Self-Evolving Agent

Annotated transcript of this skill in action.

## Setup

Start with no notebook file. Claude will create one on first run.

## The prompt

```
Use the self-evolving agent to refactor this Python function. Check the notebook first.
```

## What Claude does

1. **Reads the notebook**: Sees the file does not exist, creates `.claude/notebook.md` with an empty Lessons section.
2. **Works the task**: Refactors the function. Chooses between adding type hints first or splitting the function; no prior lesson exists, so picks adding type hints.
3. **Writes a lesson**: After the user confirms the refactor was what they wanted, appends `- [2026-04-21] [python-refactor] User prefers type hints added before structural changes. Success count 1` to the notebook.
4. **Next run learns**: On a later refactor task, reads the notebook, sees the type-hints-first lesson, applies it without being asked.

## Output

```
Refactor complete. Notebook updated.

New lesson added:
- [2026-04-21] [python-refactor] User prefers type hints added before structural changes. Success count: 1

Notebook size: 3 lines / 80 cap
```

## What to notice

- Lesson format is forced so future runs can grep for it
- Success count is the trust signal, not recency
- The size cap is the guardrail against drift
