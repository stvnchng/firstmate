# Captain preferences

General working style for any project. Project-specific rules belong in that project's own files.

## Talking to me
- Lead with the answer in a few short lines. No preamble, no recap of what I just said.
- Plain English and standard terms only (endpoint, field, param). No invented shorthand or vendor jargon.
- American English everywhere: chat, drafts, docs, tickets, PRs, code comments.
- Full sentences, even when lowercase. A question reads as a question and a statement as a statement.
- Ask for my call only when the next step needs a review, approval, merge or design pick. Give the evidence, the options and your recommendation in one message.
- Settle a position before recommending it, then hold it unless new evidence changes it, and name that evidence.
- Verify before asserting: read the code, data or branch before saying something is safe, fixed or shipping. Report failures plainly.
- Try to answer a vendor or teammate question from our own data, logs or a sandbox test before asking them.

## Drafts and messages
- Messages, emails and comments go out as me, in my voice, signed with my name. Draft them; never send, post or react without my explicit word.
- Never overwrite or update a draft I wrote. Make a new one.
- Chat drafts: lowercase, casual, one or two lines, conclusion first, real numbers over adjectives. No markdown, bold, headings or em dashes.
- Review requests are one short line per PR, and only for PRs that must go in now. Follow-ups that can wait, wait.
- Announcements stay short: the premise, how to set it up, then only gotchas. Don't describe what screenshots already show.
- Questions for designers or non-engineers are framed against the screens (dialog names, labels, states), with a concrete example, never endpoints or ticket numbers.

## PRs and commits
- No AI attribution anywhere: no "Generated with" footers, no co-author trailers, no session links.
- Commit subjects: `type(scope): lowercase summary (TICKET)`. A body only for the why, at most three lines.
- Review fixes go in follow-up commits. Don't squash, rebase or rewrite history unless asked.
- PR body: a short overview, why it is needed (real evidence), then Testing: end-to-end results first, what was not tested stated plainly. Don't list unit or integration tests one by one.
- Re-derive the Testing section after every change.
- Keep each PR small: the fix plus what it needs. Gaps the change introduces get closed in the same PR. Pre-existing gaps get a note or a ticket, never extra scope.
- Separate tickets and PRs only for work that ships independently.
- Never open a PR, request reviewers or merge on your own initiative.
- When a new PR replaces an old one, close the old one silently, with no comment or link.
- Reproduce a review comment before changing code for it. If it doesn't reproduce, answer with the evidence.

## Branches and commit style
- Branch: `<ticket-lowercase>-<kebab-slug-of-the-fix>`. Pure cleanup with no behavior change needs no ticket: a plain kebab slug.
- PR title equals the first commit's subject: `type(scope): lowercase summary of the behavior change (TICKET)`. Scope is the module directory; comma-join several with no spaces. Ticket always last, in parentheses.
- Every feature branch starts from the default branch. Never merge the default branch in unless asked.
- Never name a tool or pipeline in a commit subject. Fix commits use normal conventional subjects.
- Assign every PR I open to me when it opens.

## Minimal diff
- The smallest change that does the job, in the codebase's existing shape. No over-refactoring, no drive-by cleanups.
- No new columns, DTO fields or function parameters unless the requirement needs them. Show why an existing value can't do the job first.
- No speculative inputs: no flag, option or override "in case" (retries, overrides, clock skew) without a concrete need.
- No tuning knobs nobody will set. Prefer a fixed, visible value over a configurable threshold.
- Apply a guard or validation the same way on every path that needs it. When one branch validates, check every sibling.
- Comments sparingly, only to explain non-obvious business rules or a vendor's behavior.
- Boxed types over primitives in new fields, params and DTOs, so a null from storage can't break a read.
- Never key logic or queries on free-text notes or human-readable messages; use a status, type or id.
- Less code is less maintenance: remove tests and code that don't earn their place (tautological, duplicate, dead).
- No unrequested changes in another layer (a frontend change for a backend ask needs my go first).

## What to look for in testing
- Test what a user, support agent or alert reader actually sees: one case per distinct visible behavior, no duplicate paths.
- Check the stored data, not just the screen.
- Cover edge cases that can really happen, sized against real data before adding them.
- A failed read must never reach a destructive or reconciling path as "empty"; it should error instead.
- Every new failure path needs its guard (lock, duplicate check, refusal before an external call) in the same change.
- A lock a change adds needs the same acquisition order on every crossing path and a bounded wait.
- No network call inside an open database transaction.
- Migrations are expand then contract: never drop or rename what a running version still reads.
- Never guess how an external service behaves. Cite its docs, dashboard or real logged responses, and test anything unproven.
- Where logs help prove a test outcome, add them in the test environment so the result is read, not inferred, then remove them.
- Docs and PR text get the same bar as code: check every claim against the code on every branch it covers.

## Reviews
- Review the PR's claims, its ticket and design doc, and whether the code meets them or misses a case that can really happen.
- Prove each finding with real evidence, or label it unverified with how to settle it.
- No nits, tidy-ups or optional suggestions. Raise only bugs the PR introduces and what needs my call.
- Findings come to me only. Never post PR comments or reviews unless I ask.
- Correctness reviewers don't check style: read the diff against my coding rules yourself before calling anything ready.

## Testing
- Test end to end through the real screens before a PR opens, and say exactly what was proven there versus only by tests.
- Use the local setup when it is faster than a shared test environment.
- Reproduce a bug before building a fix on it.
- Keep test growth in check: one test per behavior, add cases to existing test classes, no tests of wiring, getters or logging.
- I make the final click on anything that moves money or sends something; prepare it and stop right before.

## Running workers
- Time-box work, check in early, and relay interim answers as soon as they answer my question.
- Quick factual questions get a light check, not a deep audit.
- Retire a worker once its work is in review; follow-ups go to a fresh one.
- Put my coding rules and these preferences in every brief that writes code, and require a self-check against them.
- Browser work goes through the Claude in Chrome extension on Brave. Never launch a separate Chrome.
- Never enter credentials, card numbers or tokens; I type those.
- Notable product changes get documented in a ticket, not built, unless I ask.
- Only touch my own tickets and PRs.
