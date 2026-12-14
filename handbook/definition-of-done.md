# Definition of done

Use this checklist before merging. The [testing standard](testing-standard.md)
explains what each check measures and where human judgment is needed.

- [ ] **All required checks pass.** Check `ci / lint`, `ci / typecheck`, `ci / test`,
      `ci / commits`, the `security /` checks and `codeql / analyze` on public repos.
- [ ] **The mutation gate holds** wherever `mutation / mutation` runs. Investigate
      surviving mutations and raise the threshold when the score improves.
      Never lower it to pass a build.
- [ ] **Acceptance criteria are demonstrated.** Map each criterion to a passing test
      or a documented manual check. Where the acceptance gate runs, each numbered
      criterion needs a passing test that claims its ID.
- [ ] **Behavior verified by running it** — the affected flow was exercised and observed,
      not inferred from a green test. "It compiles" is not verification.
- [ ] **Docs updated in the same PR** — README, runbooks, or an ADR, as applicable. New
      config keys are documented where they are read.
- [ ] **The diff is clean** — no debug logging, commented-out experiments, or stray TODOs
      introduced by the change.
- [ ] **Scope matches the task.** Check the diff against the approved scope and
      report any gaps or deviations.

## Additional checks for the opt-in conversation workflow

Projects with `"workflow": "conversation-v1"` in `.athena/config.json` add the
following checks for substantial work. For trivial edits, follow the shorter
process in the testing standard.

- [ ] **Assignments match the owner's approved model mix.** Confirm the host and
      model per role before dispatch. Model approval does not authorize a charge.
- [ ] **Business expectations independently tested and reviewed** — approved scenarios
      produced meaningful failing tests before implementation. A fresh reviewer compared
      final tests with the recorded baseline and exercised the integrated result. Any
      test changes preserve the expectation or reference an approved requirement revision.
- [ ] **Full verification ran after integration** — record the project's full local
      command and its result. Report local, browser, and CI results separately. Quick/focused
      success is partial; missing, skipped, interrupted, timed-out, and not-run required
      checks remain incomplete. Keep full logs on disk with compact summaries and bounded
      excerpts. A UI also needs independent browser journeys and separate visual review.
      A new visual direction needs the original designer's final sign-off.
- [ ] **Evidence is current.** For new substantial revisions, run
      `node .athena/delivery.mjs <slug>` after fresh review. Resolve stale files,
      unaccepted test changes and missing evidence before reporting readiness.
- [ ] **Requirement impact and lessons recorded** — each accepted revision has updated
      tests, evaluations, docs, and the existing explainer, or a specific no-impact reason.
      The explainer describes verified behavior and limits. Demonstrated corrections add
      a concise preventive lesson to relevant source Markdown, never generated files;
      propose it locally if the shared source is outside the authorized scope.
- [ ] **Delivery report is honest** — name completed and incomplete/unverified work,
      deviations and their approval references, full/partial results with failures/skips,
      observed usage/cost or explicitly unknown, lessons, and the next action. Link the
      evidence and explainer; missing independence or browser access is not a passing check.
