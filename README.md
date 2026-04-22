# Self-Evolving Agent

A Claude Code skill that gives your agent a memory. It writes down what
worked after each task and re-reads those notes before the next one.

## What it does

The first time you use this skill, Claude creates a notebook file and
works a task like normal. Second time, it skims the notebook first, sees
that the last time it tried approach X the user pushed back, and quietly
tries approach Y instead. Over 20 or 30 runs the agent develops preferences
that match your workflow without you ever editing a system prompt.

You get steadier performance and a notebook you can actually read to see
what the agent has learned. The notebook caps itself so it cannot grow
into a pile of junk.

## Install

```bash
git clone https://github.com/Justin2259/claude-skill-self-evolving-agent.git ~/.claude/skills/self-evolving-agent
```

That's it. Claude Code picks up the skill automatically the next time you start a session.

## Use it

In any Claude Code session, try:

> Use the self-evolving agent to refactor this Python function. Check the notebook first.

Or invoke directly:

```
/self-evolving-agent <task description>
```

## Example run

See [examples/example-run.md](examples/example-run.md) for an annotated transcript.

## Configuration

| Parameter | Default | Description |
|---|---|---|
| notebook_path | .claude/notebook.md | Where lessons are stored |
| size_cap_lines | 80 | Maximum notebook length before pruning |
| promotion_threshold | 3 | Success count needed for a lesson to be trusted |

## License

MIT. See [LICENSE](LICENSE).

---

Built by Justin. I help businesses ship AI automation like this.

Email: Justin@vonimate.com
