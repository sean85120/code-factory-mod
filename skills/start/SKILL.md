---
name: start
description: Start the code factory's build loop on the approved todo list, the same as /factory-start. Only the person runs it.
disable-model-invocation: true
---

# Start the code factory

The person typed `/code-factory:start`. The code-factory plugin starts the build loop itself when this turn ends, exactly as `/factory-start` does: it checks the approval, takes the repo lock, opens a new run and opens the dashboard. A toast shows the result.

Reply with exactly one line and call no tools:

Starting the code factory when this turn ends; the toast shows the result.

Do not start, edit, commit or review anything yourself in this turn. If the person said more after the command, answer it in one more line at most; the loop starts anyway.
