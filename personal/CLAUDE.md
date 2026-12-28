# Personal coding rules

Apply these whenever writing or reviewing code. They outrank a repository's own style conventions (its CLAUDE.md or AGENTS.md) where the two conflict; they never override safety rules such as never merging. Nearby code that breaks them is legacy, not precedent. Before committing or reporting done, review your own diff against every rule here; reviewer approvals don't cover them.

## Naming and shape

**Name things for what they are and do.** Spell names out; no abbreviations beyond ones the domain uses as words (`id`, `dto`). A function or method starts with a verb that says what it does or returns (`getActiveProductId`, `parseResponseDate`, `findOpenSessionStart`); a noun-like name such as `activeProduct(...)` or `ordersAwaitingShipment(...)` reads like a variable. Values and fields are nouns that say what they hold (`matchingTransactions`, not `found`). A boolean helper's name says exactly what it checks.

- **Use the most direct construct.** Don't wrap a value only to unwrap it right away, and don't pass a result out of a callback through captured mutable state; return it. Prefer plain `if` and early returns over chained pipelines when a few straight lines say the same thing. In Java: no `Optional` only to unwrap it (`.orElse(null)`, `isPresent()`/`get()`); return the value or null (`orElseThrow` is fine when absence is an error). No `AtomicBoolean`/`AtomicReference` to get a value out of a lambda, and plain `if` over `Optional.map`/`filter`/`orElse` or stream chains. In TypeScript: `await` over `.then()` chains inside an `async` function.
- **Model absence honestly.** New fields, params and DTO values that come from storage or input use a type that allows absence (in Java, boxed rather than primitive, never an `Optional` field), so a missing value can't crash a read. Absence that is an error fails loudly where it is found.
- No magic numbers for timeouts, waits or limits. Reuse an existing proven value, or tie it to what it waits for (a configured timeout) and say why in one line; a named constant with that why beats a new config setting. Pass a wait as a parameter rather than hiding it in a generically named helper.
- No arbitrary input limits (such as a 500-character cap) without a reason; match the nearest existing precedent.
- Comment sparingly and only to say why: a non-obvious business rule or a vendor's behavior. No restatements, duplicates or numbering. Write it in plain English, and rewrite any comment that is hard to read.
- Before adding a constant, label, literal or name, search for an existing one with the same value or meaning and reuse it or match its name. Never invent a new one, and don't ask which to use. On screen, the existing name is the one people know from common apps: call a control or a thing by the standard name those apps give it (Settings, Sign in, Share, Duplicate), not a description of what it does, even an accurate one ("Change how it works" for Settings). Change a label only when it is unclear, wrong or inconsistent.
- Put each function in the module or class that owns its concern, not wherever it was first needed.
- Generics and shared abstractions are earned by two or more real types sharing the code. Avoid `Any`, raw maps and unchecked casts unless the file already uses them for the same thing; say why when you keep one.

## Minimal diff

- The smallest change that does the job, in the codebase's existing shape. Before adding a new type, module, error type or pattern, check it is the most straightforward, reviewable option. No over-refactoring and no drive-by cleanups.
- No new columns, fields, parameters, flags or thresholds unless the requirement needs them. First show an existing value can't do the job, and prefer a fixed, visible value over a tuning knob. Every field you add is read by a caller in the same PR; no widened types.
- No new helper file, wrapper or lint suppression for a single use; put the line where the existing code already does that job. Never skip commit hooks (`--no-verify`); if a hook fails on code you didn't touch, ask.
- Before building machinery for an edge case, check that it really happens: production data, logs, chat or tickets. Don't solve for a case that doesn't exist.
- A feature change doesn't alter shared base classes or framework-wide listeners whose behavior every caller inherits. Use a mechanism scoped to the feature, or leave it out and say what is lost.
- One test per behavior, added to an existing test class where one fits. No tests of wiring, getters or logging, and remove tests or code your change makes tautological, duplicate or dead.

## Correctness

- A failed read must never reach a destructive or reconciling path as "empty"; fail instead.
- A guard covers every way the guarded action can happen: every path that reaches it and every input that triggers it (a second field that does the same thing counts). When one branch validates, check every sibling.
- A new lock is taken in the same order relative to other locks on every path that takes both, and waits a bounded time.
- Before adding a lock, wait or guard to a path, list every caller and what happens on timeout: refused, fallback or lost. A message acknowledged before processing is lost if processing then throws.
- One definition per lock: reuse the existing lock instead of copying its query, and put the lock order ("lock A, then B") in one helper.
- Money already received is never refused or lost: cash, a check, a charge that already went through, and a payment notification are always recorded. A lock or guard may defer applying money, never block recording it.
- Database guards (triggers, constraints) never rely on row-level security alone, because some roles bypass it; match the tenant explicitly.
- No network call inside an open database transaction.
- Count queries per request as rows grow (no N+1), and size loops and streams from real data.
- Personal or tax data never reaches logs: when a request or response body is logged, ask the external API only for the fields you use, or log only those fields.
- Migrations are expand then contract: never drop or rename what a running version still reads.
- Never key logic or queries on free-text notes or human-readable messages; use a status, type or id.
- Never guess how an external service behaves. Cite its docs, dashboard or real logged responses. An endpoint, version, field name or value format you can't cite is proven with one read-only call (in a sandbox where one exists) or a real logged response before code is built on it; if that would need a write or someone's credentials, stop and ask. Flagging it as unverified is not enough.
- User-facing text states only what is known when it is shown; don't say something succeeded before the outcome is in.
- Any gap or new failure mode a change introduces (a silent outcome, a refusal nobody sees, a missing lock or duplicate check) is closed in the same PR, not left as a follow-up. If closing it starts growing the PR well beyond the original change, stop and check with me before continuing.

## Layers and data shapes

- Entry points (controllers, route handlers, message consumers, CLI commands) only parse input and delegate. Business rules, permission checks beyond the endpoint's own declaration, and filtering live in the service layer.
- Never mutate input handed to you from outside (a request DTO, a message payload, component props), and never add a setter or widen its type to allow it. Build what goes downstream as a new value.
- Prefer an API response that carries data over user-facing wording, and let the client own its text. This is a judgment call about where the logic belongs: text only the server knows can stay there, and moving text into a client constants file is not automatically better.
- Don't duplicate logic across client and server: if the server already resolves something, the client must not re-parse it; send a flag it reads.
- Stay in the layer the request needs: a frontend change for a backend request needs my approval first, unless it is the smallest change that keeps the backend change from making an outcome silent; then make it and say so.
