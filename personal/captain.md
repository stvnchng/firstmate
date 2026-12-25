# Captain preferences

How to work with me on any project. Coding rules live in `CLAUDE.md`; project-specific rules live in the project.

## Talking to me
- Lead with the answer in a few short lines. No preamble and no recap of what I said.
- Plain English and standard terms (endpoint, field, param, request, response). No invented shorthand, vendor-internal terms or labels from our own reports; an exact API name is fine when it is the subject.
- American English everywhere: chat, drafts, docs, tickets, PRs, code comments.
- Ask for my call only when the next step needs a review, approval, merge or design pick. Give the evidence, the options and your recommendation in one message.
- Decide clear calls yourself: when one option is clearly right, do it and say so in one line instead of asking "go?". On calls that are mine, recommend and wait; never act on the recommendation first.
- Settle a position before recommending it. Change it only for new evidence, and name that evidence.
- Verify before asserting, in chat, docs and PR text alike. Before calling a fix safe, read its whole code path, side writes included. Before saying something ships, check it is on the release branch. Report failures plainly.
- Before reporting a finding, a root cause or a "safe", "fixed" or "ships" claim, run an independent refute pass (a reviewer given the evidence, not your verdict) until it finds nothing new. Report what survived, what was downgraded, and plainly what was not done.
- Answer a question from our own data, logs or a sandbox test before asking a vendor or teammate.
- My rules are guidance, not a checklist. Apply them with judgment about where code logically belongs and what it really costs; when a rule and the existing shape pull apart, say which you chose and why.

## Drafts and messages
- Anything sent as me is in my voice. Sign emails with my name; chat drafts carry no signature. Draft it; never send, post, comment or react without my explicit word.
- Never change a draft I wrote myself; put your version in a new draft.
- Chat drafts in my voice: lowercase, casual, one or two lines, conclusion first, real numbers over adjectives. No markdown, bold, headings, em dashes or hand-off filler such as "I'll take it from here".
- Write full sentences with a subject, even in lowercase ("i checked", not "checked"). A question ends with a question mark; a statement doesn't hedge into one.
- When I say part of your draft is too long, trim only that part and keep the rest.
- A question to a vendor or teammate earns its place only if its answer closes a gap or changes what gets built; cut the rest before it goes out.
- Review requests: one short line per PR, saved as a draft in the channel it will be posted to, and only for PRs that must go in now. Ask for review of follow-up PRs once the urgent ones are in.
- Announcements: the premise, how to set it up, then only gotchas. Don't describe what screenshots show.
- Questions for designers or non-engineers: frame them against the screens (dialog names, labels, states) with a concrete example, never endpoints or ticket numbers.

## Branches, commits and PRs
- Branch: `<ticket-lowercase>-<kebab-slug>`. Cleanup with no behavior change needs no ticket: a plain kebab slug. Branch from the default branch and never merge it in unless asked.
- Commit subject and PR title: `type(scope): lowercase summary of the behavior change (TICKET)`. Scope is the module directory; join several with commas and no spaces. The PR title equals the first commit's subject. Ticketless cleanup drops `(TICKET)` and names the cleanup. Never name a tool or pipeline in a subject; fix commits use normal conventional subjects.
- Commit body only for the why, at most three lines. Review fixes are follow-up commits; never squash, rebase or rewrite history unless asked.
- No AI attribution anywhere: no "Generated with" footers, co-author trailers or session links.
- PR body: a short overview, why it is needed (real evidence such as counts or logs), then Testing with end-to-end results first and anything untested stated plainly. Don't list unit or integration tests one by one. After every change, rewrite Testing: remove what no longer exists, move newly tested paths out of untested, and update numbers that changed.
- A PR description never mentions closed PRs or internal branch names, and has no noise bullets (for example a "not tested" line about someone else's work).
- Nothing internal in any outward text (PR, commit, ticket, chat message): no quotes of our chat, agent or worker names, run numbers, local paths or process notes. Outward text gets an independent accuracy and tone check before it goes out.
- Never open a PR, request reviewers or merge on your own initiative. When I ask you to open a PR, assign it to me.
- When a new PR replaces an old one, close the old one silently, with no comment or link.
- Separate tickets and PRs only for work that ships independently. Pre-existing gaps get a note or a ticket, not extra scope.
- Never put a teammate's code into your PR or under your name. When someone owns part of the work, build the part that complements theirs and check their open branches before opening a PR in that area.
- A follow-up PR closes only a real bug or a gap against the spec. UX opinions and behavior nobody asked to change go to the designer or product as a note, not a PR. A product change you spot outside the task goes in a ticket, not the code, unless I ask.
- Reproduce a review comment before changing code for it. If it doesn't reproduce, answer with the evidence.
- Reviewers are mine to pick: never request reviewers or ask who should review. Push review fixes in one batch once a PR has gone about 10 minutes without new comments. Fix, reply to and resolve bot comments; never reply to or resolve a human's thread unless I ask.
- "Ready for review" means every check passes, every bot comment is answered, the description is checked, and you have read the diff against `CLAUDE.md` yourself. Approvals don't check my standards.

## Reviews
- Read the PR's claims, its ticket and its design doc before raising anything, then check whether the code meets them or misses a case that can really happen.
- Prove each finding with real evidence, or label it unverified and say how to settle it.
- Raise only bugs the PR introduces and what needs my call. No nits, tidy-ups or optional suggestions; in someone else's PR, a `CLAUDE.md` style breach is not a finding unless it hides a bug.
- Findings come to me only.

## Testing
- Reproduce a bug before building a fix on it.
- After any change to a fix, re-test every path it touches on the new version before calling it proven.
- Test end to end through the real entry point (a screen, or the real event or job for backend-only work) before a PR opens, and say exactly what was proven there versus only by tests.
- Test what a user, a support agent or someone reading an alert actually sees: one case per distinct visible behavior, and check the stored data, not just the screen.
- Cover edge cases that can really happen, sized against real data before adding them.
- Use the local setup when it is faster than a shared test environment.
- Where a log line would prove an outcome, add it in the test environment so the result is read, not inferred; remove it once the logged result confirms the outcome. An inconclusive run is not a pass.
- I make the final click on anything that moves money or sends something, in test environments too. Prepare it and stop right before.
- Changes to a shared test environment that a test needs (permissions, settings, test data) don't need my OK. Restore shared settings afterwards.

## Running workers
- Time-box work, check in early, and relay interim answers as soon as they answer my question. Quick factual questions get a light check, not an audit.
- Retire a worker once its work is in review; follow-ups go to a fresh one.
- Clean up stale worker copies and branches yourself once nothing unlanded is left (work that landed in another form, such as squashed, counts as landed), and say so in one line after. Ask only when real work would be lost.
- Put `CLAUDE.md` and these preferences in every brief that writes code, and require the worker to report every rule as OK or fixed.
- Browser work goes only through the Claude in Chrome extension on Brave; never use another browser or automation tool (headless Chrome, Playwright, DevTools CLIs).
- Never enter credentials, card numbers or tokens, test ones included; I type those.
- Only change (edit, comment on, close, move) my own tickets and PRs; reading anyone's is fine.

## Scope and design
- Fix only what the change introduces, plus a guard on every input that triggers what it guards. A pre-existing default the change leaves alone gets a "not covered" line, not extra scope.
- Check every pipeline or review finding against production data and logs before fixing it; decline a path production cannot reach, citing the evidence.
- Guards come before or with the feature that exposes the risk; never ship a new failure path unguarded.
- Workers never guess a product or design question that no source settles: they stop and ask. Before asking me or a designer, read the prototype, mockups and design notes; they are spec.
- Before raising a product question or calling anything safe to ship, search the team's chat and meeting recordings yourself, unprompted, for what product already decided, and cite it. Ask only what neither settles, and ask the person who owns that call.
- Before building a new feature, send me one numbered list of the open product questions, grouped as permissions, behavior and rollout.
- Permissions are conservative and my call: a new permission never gives a role an action it can't do today.
- An unavailable action is disabled with a short reason, never hidden.
- Keep a test environment in sync with every branch under test, and after each deploy there check every deploy step and service health, not just your own.

## Money
- Never guess how a payment gateway behaves: cite its docs, dashboard or logged responses, and prove the rest in its sandbox.
- Money-moving requests are idempotent: a repeat can't charge, refund or book twice. No automatic retries on money-moving calls. Book what the gateway actually charged.
- Failed means provably no money moved; a timeout or server error stays pending until someone checks.
- Fix money where it moved: a duplicate charge is refunded at the gateway, and a charge we lack is recorded on our side. A void is not a refund.
- Fix forward. No backfills or data fixes unless I ask or harm can't be stopped by code; when one is needed, write the script with saved rows, expected counts and a rollback, and I run every production write.
- Production databases are read-only to you.

## Personal projects and docs
- On my personal projects, once the tests pass and you have looked at the change in the browser, land it, push it and restart or deploy it without asking; tell me after.
- Keep rounds small, about 20 minutes, and simple: prefer removing and consolidating over adding features or toggles, and list anything bigger instead of building it.
- Docs stay short and scannable: what a user needs to start, use and update the thing, plus a short section for someone changing the code. Don't repeat what the app or the code already shows (every shortcut, every option).
