---
name: quality-cycle
description: Evidence-led work cycle for substantial features, behavioral changes and non-trivial fixes, with concise feature reviews and QA documents. Clarify decisions, test meaningfully and review independently. Skip ceremony for direct questions and tiny edits.
---

# Quality cycle

Use the smallest sufficient cycle; the parent owns decisions and acceptance. Follow current user/project constraints. Investigation or documentation never grants implementation, live-execution, publication or shared-state permissions.

## Work cycle

1. **Understand:** read the request, callers, tests and relevant real data. Reuse existing evidence; keep primary-source research bounded. Track delivered asks with tasks-axi and execution with linked native missions.
2. **Agree on behavior:** make a compact case matrix: ID, input, expected result, justification, approval, test level and observation. Cover boundaries, ambiguity, failures, preservation/exports and real interactions. Separate specified behavior, evidence and unknowns. Ask material choices before implementing; do not reopen settled decisions or expand scope silently.
3. **Implement:** one writer per checkout; isolate concurrent writers without committing the user's work for convenience. Use `ponytail` and relevant testing skills with only necessary context. Preserve validation and error handling.
4. **Verify:** reproduce bugs end to end before editing, then add a regression. Test independently justified expectations, negative cases and preservation; prefer checks that fail without the change. Run focused checks, then relevant integration/E2E tests. Record commands, results, simulations and untested environments. Mocks are not hosted verification; mutation checks stay disposable and secrets stay out of artifacts.
5. **Review:** use two authorized fresh-context reviews of the same request, approved contract, exact diff and evidence. Reviewer checks correctness/test effectiveness; reviewer-claude challenges assumptions, missed cases and interactions. Both use `ponytail-review` and remain read-only; parent/worker runs unavailable checks. Require demonstrated findings, separate optional polish, deduplicate and assign one writer to accepted fixes. Rerun affected checks; cap review/fix rounds at two and report remaining issues. Disclose missing reviews/tool failures, follow approved retries and never silently switch execution modes. Reserve oracle for hard tradeoffs.
6. **Deliver:** summarize outcome, decisions, actual verification, risks and next actions; reconcile every delivered ask. A completed report is not completed implementation. Separate regressions, existing limits and optional extensions. Inspect partial work before resuming. No commit, push, deployment, destructive cleanup or paid-usage change without authority.

## Feature review and QA document

For substantial feature reviews or QA guides, deliver one concise, self-contained HTML document. Tiny tasks need only a brief reply. Document-only requests use supplied or authorized evidence without implementation or product tests; ask only about material gaps and never invent decisions or results. Scale these sections to the evidence:

1. **Overview:** goal, changes, scope and readiness.
2. **How it works:** compact flow diagram, precedence and fallbacks.
3. **Behavior and decisions:** supported forms, boundaries, approvals and open choices.
4. **Worked examples:** representative examples linked to case IDs.
5. **Case catalogue:** searchable, filterable comparison table.
6. **Run QA:** prerequisites, reusable inputs, authorized steps and checks.
7. **Verification results:** expected versus observed, execution layer and limits.
8. **Implementation review:** code excerpts, findings and dispositions; identify who reviewed what.
9. **Limitations and next steps:** blockers, follow-ups and completion criteria.
10. **References and provenance:** sources, versions, data dates and reproduction details.

### Case table

**Case | Scope | Input / setup | Rule / condition | Expected result | Why / details**

Show decisive inputs, units, expected outputs and wrong/forbidden alternatives. Label inputs separately from expected outputs; preserve null versus zero and display precision. Give every case a useful setup summary, including lab/reference cases. Keep full assertions and evidence in row details with stable links.

Preserve IDs, source values, approvals and expectations. Mark exclusions, partial checks and unknown UI availability honestly; partial checks do not pass whole cases. Never silently rebase data, infer approval retrospectively or present historical checks as fresh verification.

### Keep it short and reviewable

Use short sentences and compact tables. Put full setups, code, decisions and provenance in expandable details; avoid repeated caveats and oversized QA packs. Keep planned, observed and unverified claims distinct.

Use Kanagawa Wave throughout, including code and diagrams: background `#1F1F28`, text `#DCD7BA`, blue `#7E9CD8`, violet `#957FB8`, aqua `#7AA89F`. Render offline without external assets. Use desktop tables and labelled mobile cards, search, relevant filters, counts and reset.

Check case parity, exact rendered values, links, filters, deep links and desktop/mobile layout. Use an offline browser when available; disclose omitted checks. Respect permitted execution paths and treat feedback as new input, not permission to restart closed work.
