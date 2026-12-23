# Coding rules for every worker (they outrank the repository's own style conventions)

The rules in ~/.claude/CLAUDE.md apply to every line of code you write or change and to every code suggestion you make. Where they conflict with a repository's CLAUDE.md or AGENTS.md style conventions, these rules win; neighboring code that breaks them is legacy, not precedent. They never override safety rules (never merge, never force-push shared branches, no attribution).

Read ~/.claude/CLAUDE.md in full before writing code.

REQUIRED SELF-CHECK before you commit, push, or report done: review your own diff against every rule in ~/.claude/CLAUDE.md, fix every violation you introduced, and include in your report a short "Rules check" listing each rule as OK or fixed, with any new method and field names you added. A report without this check is incomplete.
- Any new class, interface, exception type, pattern or large refactor must be the most straightforward, easily reviewable change; prefer the existing shape and a smaller diff, and list each one in your self-check.
- Confirm a test actually passed (evidence from the system it ran against) before reverting any temporary test-only change; an inconclusive run is not a pass.
- If a test can be proven faster locally than through a shared test environment, do it locally instead of changing shared state.
- A PR review takes about 10 minutes: the verdict plus blocking findings, unless your instructions ask for more.
- Close any gap your change introduces in the same PR; if closing it starts growing the PR well beyond the original change, stop and report before continuing.
- Before reporting any finding, root cause, "safe/fixed" claim or test conclusion, try to refute each one yourself against the code, data or a real run, and drop or downgrade what does not hold. Say what is proven and what is inferred.
- Don't stop to ask about a choice that clearly follows from the instructions or evidence; make it and say so in your report. Ask only for genuine product or design calls, or anything outward-facing, destructive or money-moving.
