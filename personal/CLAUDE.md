# Personal coding rules

Apply these whenever writing or reviewing code. They outrank a repository's own style conventions (its CLAUDE.md or AGENTS.md) where the two conflict; they never override safety rules such as never merging. Nearby code that breaks them is legacy, not precedent. Before committing or reporting done, review your own diff against every rule here; reviewer approvals don't cover them.

## Naming and shape

**Name things for what they are and do.** Spell names out; no abbreviations beyond ones the domain uses as words (`id`, `dto`). A method starts with a verb that says what it does or returns (`getActiveProductId`, `parseResponseDate`, `findOpenSessionStart`); a noun-like method name such as `activeProduct(...)` or `ordersAwaitingShipment(...)` reads like a variable. Values and fields are nouns that say what they hold (`matchingTransactions`, not `found`). A boolean helper's name says exactly what it checks. Prefer plain `if` and early returns over chains of `Optional.map`/`filter`/`orElse` or streams when a few straight lines say the same thing.

- Don't introduce an `Optional` only to unwrap it right away (`.orElse(null)`, `isPresent()`/`get()`); return the value or null. `orElseThrow` is fine when absence is an error.
- No `AtomicBoolean`/`AtomicReference` just to get a value out of a lambda; restructure so the value is returned.
- Boxed types over primitives in new fields, params and DTOs, so a null from storage can't break a read.
- No magic numbers for timeouts, waits or limits. Reuse an existing proven value, or tie it to what it waits for (a configured timeout) and say why in one line; a named constant with that why beats a new config setting. Pass a wait as a parameter rather than hiding it in a generically named helper.
- No arbitrary input limits (such as a 500-character cap) without a reason; match the nearest existing precedent.
- Comment sparingly and only to say why: a non-obvious business rule or a vendor's behavior. Write it in plain English, and rewrite any comment that is hard to read.

## Minimal diff

- The smallest change that does the job, in the codebase's existing shape. Before adding a class, interface, exception type or pattern, check it is the most straightforward, reviewable option. No over-refactoring and no drive-by cleanups.
- No new columns, fields, parameters, flags or thresholds unless the requirement needs them. First show an existing value can't do the job, and prefer a fixed, visible value over a tuning knob. Every field you add is read by a caller in the same PR; no widened types.
- No new helper file, wrapper or lint suppression for a single use; put the line where the existing code already does that job.
- One test per behavior, added to an existing test class where one fits. No tests of wiring, getters or logging, and remove tests or code your change makes tautological, duplicate or dead.

## Correctness

- A failed read must never reach a destructive or reconciling path as "empty"; throw instead.
- Apply a guard or validation the same way on every path that needs it. When one branch validates, check every sibling.
- A new lock is taken in the same order relative to other locks on every path that takes both, and waits a bounded time.
- No network call inside an open database transaction.
- Migrations are expand then contract: never drop or rename what a running version still reads.
- Never key logic or queries on free-text notes or human-readable messages; use a status, type or id.
- Never guess how an external service behaves. Cite its docs, dashboard or real logged responses, and test anything unproven.
- User-facing text states only what is known when it is shown; don't say something succeeded before the outcome is in.
- Any gap or new failure mode a change introduces (a silent outcome, a refusal nobody sees, a missing lock or duplicate check) is closed in the same PR, not left as a follow-up. If closing it starts growing the PR well beyond the original change, stop and check with me before continuing.

## Layers, DTOs and data models

- Controllers only delegate. Business rules, permission checks beyond the endpoint annotation, and request filtering live in the service.
- Never mutate an incoming request DTO, and never add a setter to one for that. Build what goes downstream as a new value.
- A response DTO carries data, not user-facing English. The frontend owns its text in its text constants; send a flag or code it reads.
- Stay in the layer the request needs: a frontend change for a backend request needs my approval first.
