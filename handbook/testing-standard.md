# The testing standard

Tests make a change repeatable and reviewable. Start with an example of the
behavior the user expects, then use automated checks to catch regressions.
Reviewers still need to decide whether the example captures the right rule.

## The order of work

1. **Write down what done means, before starting.** In the task packet, as numbered
   criteria. See "Criteria carry ids" below.
2. **Write the test, and watch it fail.** A test written after the code records what the
   code does, not what it should do. For a bug it must fail for the right reason first.
3. **Write the code until the test passes.**
4. **Check the gates.** They are listed below and they all run on the pull request.

## Opt-in conversation workflow

Projects with `"workflow": "conversation-v1"` in `.athena/config.json` add the
following steps for substantial changes. Existing required checks still apply.
Trivial edits need only a short plan and the relevant check. A bug fix always
requires a regression test that fails before the fix.

**Start with business examples.** BDD means agreeing on inputs, actions, and observable
outcomes, including failures, before implementation. TDD means watching the relevant
test fail for missing or wrong behavior, then implementing it. Use the existing runner;
Given/When/Then syntax does not require a new framework. For substantial work, an
independent tester derives expectations from the approved scenarios and public interfaces
before seeing the proposed patch. Record the meaningful failing run and test paths/hashes
before handoff. The reviewer compares the final tests with that baseline; test repairs
must preserve the approved expectation. A missing import is not a behavioral red run.
Baselines document review; shared file access is not a tamper-proof boundary.

For new substantial work, follow the installed Artemis delivery reference. Use
`node .athena/delivery.mjs <slug> baseline` before handoff. Capture the complete
approved command with `verify --` and have a fresh reviewer record evidence hashes
and each accepted test repair for that run. The final readiness check compares
the declared inputs, reports and approval. It cannot certify their meaning or
cover omitted inputs. Keep the project's existing CI gates.

**Exercise the UI independently.** When a UI exists, author critical journey checks
from approved scenarios before UI implementation, then exercise the actual browser
result. Cover keyboard/focus, a narrow viewport, and applicable loading, empty, error,
validation, navigation, and save/reload states. Compare with the approved design reference;
record visual judgment separately from automated assertions. Keep useful failure
screenshots/traces. For a new design the original designer also compares the live
result to the approved mockup. Use private loopback ports for parallel checks and
isolate reports. Screenshots alone do not prove behavior. A missing browser or
independent reviewer leaves that check incomplete; changing one agent's role is not
independence.

**Review requirement impact.** For each accepted requirement revision, update affected
tests, evaluations, docs, and the explainer, or record a specific no-impact reason.
Keeping an `AC-N` id does not make old evidence prove a changed expectation. The
acceptance gate links criteria IDs to passing test names; it does not prove that the
assertions express the intended business rule or were written first.

**Use one full local verification command.** Record it in `.athena/project.md`, reusing
an existing entry point when it covers all required checks. Run the full local suite
after integration, retaining applicable mutation, property, coverage, security, and
deployment smoke checks. Focused or quick success is PARTIAL.

Print a compact summary with run ID, mode, suite status/duration, final status, and
artifact paths. Preserve full logs and runner reports on disk; inspect targeted searches
and bounded excerpts, widening them when needed. Check completion and exit status
independently of output length: a failure beyond the excerpt still fails. Missing,
skipped, interrupted, timed-out, or not-run required checks never mean full green.
Report local, browser, and GitHub CI evidence separately; local success proves no
GitHub-only gate passed. Reduced output must not reduce coverage.

## Criteria carry ids

Write each acceptance criterion with a stable id:

```
- AC-1: an expired token is rejected with a 401 rather than a 500
- AC-2: the retry stops after three attempts
```

A test claims a criterion by naming it, in whatever spelling the language allows:

```ts
it('AC-1: rejects an expired token with a 401', () => { ... });
```

```python
def test_ac_1_rejects_an_expired_token(): ...
```

Python function names cannot contain `-` or `:`, so the claim is spelled as an identifier.
One concept, two spellings, each idiomatic where it is used.

The separator after the number is what distinguishes a claim from a mention, so a test
*discussing* AC-10 is not counted as covering it. An id inside a longer word claims nothing
either — `test_mac_10_address` is not evidence for AC-10. In TypeScript the id may sit on the
`it` or on a `describe` wrapping several tests; in Python it can be on the test function or
its module.

The `acceptance` check then fails the build for any criterion with no passing test, any
criterion whose only tests fail, any test claiming an id the packet does not list, any
reused id, and any packet with no criteria at all.

**A criterion that can only be checked by hand gets no id.** Leave it off deliberately and
say in the pull request how you checked it. A gate that silently counts manual criteria as
covered is worse than no gate, because it reports confidence it never earned.

## The gates, and what each one is for

| Gate | Answers |
|---|---|
| `lint` | Does the code follow project conventions? |
| `typecheck` | Do the types hold? |
| `test` | Do the tests pass? |
| coverage floor | Did the tests at least *run* the code? |
| diff coverage | Are the lines **this pull request changed** covered? |
| `mutation` | Would a test have **noticed** if the code were wrong? |
| `acceptance` | Does every criterion someone wrote down have a passing test? |
| `security` | Secrets, known-vulnerable dependencies, dangerous patterns. |
| smoke | Does the **deployed** thing work, not just the code? |

**Coverage** measures execution. An assertion that never checks the result
can still produce high coverage. Diff coverage focuses on changed lines and
runs inside `ci / test`. Projects without a Cobertura report receive a skip
notice for that check.

**Mutation testing** makes small changes to the code and counts how many
cause a test to fail. For example, if changing `<` to `<=` leaves the suite
green, check for a missing boundary case.

**Smoke tests** exercise the deployed URL. They can catch issues such as
missing security headers caused by routing or deployment configuration.

## Floors are measured, then ratcheted

Measure coverage and mutation scores before setting the initial thresholds.
Leave a small margin for ordinary variation.

- **Raise a floor when the number rises.** That is the ratchet.
- **Never lower one to turn a red build green.** Add the missing test instead.
- Re-baselining is allowed when a repo grows real code and the scaffolding's numbers stop
  being meaningful. Do it as a deliberate edit that shows up in a diff, with the new
  measurement in the commit message. Never as a reflex.
- Re-derive the number by running the tool. Never edit a stale figure to match a guess.

## When a branch genuinely cannot be tested

Document the uncovered case and its impact in the review, and track it for
follow-up. Check whether a smaller interface or an injectable dependency
would let a test reach the branch without duplicating implementation details.

## What these gates do not catch

Being clear about this is what keeps the rest trustworthy.

- **Wrong requirements.** If the criteria describe the wrong product, every gate goes green
  on the wrong thing. This is why the criteria are written by a person, before the work.
- **Tests that encode the same misunderstanding as the code.** When one author writes both,
  they can be wrong together. Mutation testing proves a test is *sensitive*; it cannot
  prove it asserts the *right* thing. The defence is that criteria come from outside the
  implementation.
- **Architecture and taste.** No gate will tell you a design will be painful in six months.
- **Whether the thing is worth building.**

Review the acceptance criteria alongside the implementation and test changes.
