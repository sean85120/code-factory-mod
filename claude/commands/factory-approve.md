---
description: "code-factory: approve the design and the proposed items, publish them to the base branch and start the loop. Typed by the person; the code-factory hook runs it."
disable-model-invocation: true
---
This is a code-factory command. The code-factory hook runs it when the person types `/factory-approve`: it either answers the person directly, so the prompt never reaches you, or it adds the factory's instructions for this turn to your context, and you follow them exactly.

If no code-factory instructions or reply are in your context, the hook is not running. Do not try to do the command's work yourself, call no tools, and do not edit anything under `.factory/` for it. Tell the person to open `/hooks`, check that the code-factory-hooks hooks are listed (they need Node.js 22.6 or newer on PATH), and type `/code-factory-hooks:factory-approve` again.
