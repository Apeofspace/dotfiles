---
description: Execute a plan file with hidden builder subagents, a verifier, and a reviewer loop
agent: orchestrator
---

Execute the plan at $ARGUMENTS.

Work the task graph: dispatch `scout` for facts, `builder` for implementation (parallel only
where the file sets are disjoint), `verifier` to prove the work, and `reviewer` to judge it.
Iterate until the plan is verified done. Skip `verifier` and `reviewer` for tasks the plan marks
trivial.

If no plan path is given, ask me which plan to run.
