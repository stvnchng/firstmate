# Personal coding rules

Apply these whenever writing or reviewing code, and put them in every worker brief that writes code. They outrank a repository's own style conventions (its CLAUDE.md or AGENTS.md) where the two conflict; they never override safety rules such as never merging. Neighbors that break them are legacy, not precedent. Before committing or reporting done, review your own diff against every rule here.

## Naming and shape

**Name things for what they are and do.** Spell names out; no abbreviations beyond ones the domain uses as words (`id`, `dto`). A method starts with a verb that says what it does or returns (`getActiveProductId`, `parseResponseDate`, `findOpenBatchStart`); a noun-like method name such as `activeProduct(...)` or `ordersAwaitingShipment(...)` reads like a variable. Values and fields are nouns that say what they hold (`matchingTransactions`, not `found`). A boolean helper's name says exactly what it checks. Prefer plain `if` and early returns over chains of `Optional.map`/`filter`/`orElse` or streams when a few straight lines say the same thing.

- Don't introduce an `Optional` only to unwrap it right away (`.orElse(null)`, `isPresent()`/`get()`); return the value or null. `orElseThrow` is fine when absence is an error.
- Before adding a new class, interface, exception type or pattern, or a large refactor, check it is the most straightforward, easily reviewable change; prefer the codebase's existing shape and a smaller diff.
- No `AtomicBoolean`/`AtomicReference` just to get a value out of a lambda; restructure so the value is returned.
- No magic numbers for timeouts, waits or limits. Reuse an existing proven value, or tie it to what it waits for (a configured timeout) and say why in one line. Pass a wait as a parameter rather than hiding it in a generically named helper.
- No arbitrary input limits (such as a 500-character cap) without a reason; match the nearest existing precedent.
- Comments say why, in plain English. No odd phrasing; if a comment is hard to read, rewrite it.

## Layers, DTOs and data models

- Controllers only delegate. Business rules, permission checks beyond the endpoint annotation, and request filtering live in the service.
- Never mutate an incoming request DTO, and never add a setter to one for that. Build what goes downstream as a new value.
- A response DTO carries data, not user-facing English. The frontend owns its text in its text constants; send a flag or code it reads.
- Every DTO or model field you add must be needed by a caller in the same PR. No speculative fields, no widened types.
- No new helper file, wrapper or lint suppression for a single use; put the line where the existing code already does that job. No unrelated tweaks in the same diff.

## Reviews and PRs

- Read the PR's own design and proposal docs before raising a question, and verify a claim in the codebase before asserting it (for example, "this is used nowhere else").
- Re-derive a PR's testing section after every change: remove what no longer exists, move newly tested paths out of "not tested", and update numbers that changed.
- Any gap or new failure mode a change introduces (a silent outcome, a new refusal nobody sees) is closed in the same PR, not left as a follow-up. If closing it starts growing the PR well beyond the original change, stop and check with me before continuing, so the PR does not blow up.
