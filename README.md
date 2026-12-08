# huddle

**Your one-man army.** A Claude Code plugin that gives a solo developer a whole product team: before anything is built, security, engineering, product, design, marketing and more review the task, their advice becomes one plan, and nothing is built until you approve it.

## What makes it different

1. **Every role checks the result.** After the build, each role whose advice made it into the plan verifies that it was actually done, and blocking findings get fixed.
2. **Conflicts are out in the open.** When roles disagree, the plan says who wanted what and what was chosen. Real trade-offs (speed against polish, cost against scope) are yours to decide, not hidden in a summary.

## How it works

```
/huddle add CSV export to the orders page
```

1. **Team:** Security and Tech Lead are always there. Every other role on your bench joins when the task concerns it: a database change won't get an SEO opinion. The team is shown in one line, and roles from the library that would fit are suggested as `+role`.
2. **Huddle:** all roles review the task in parallel. None sees the others' answers.
3. **Plan:** their recommendations are merged into one plan in `.huddle/plans/`, with conflicts, decisions for you, and what was dropped and why.
4. **Approve:** nothing in your project changes until you approve the plan.
5. **Build:** Claude implements the plan step by step.
6. **Review:** the roles whose advice is in the plan check the result; blocking findings are fixed and checked once more. The outcome is appended to the plan.

Change the team for one task with `+role` and `-role`:

```
/huddle add a referral program +fraud-risk -growth-cro
```

Security and Tech Lead can't be removed. The full form of the command is `/huddle:huddle`; plain `/huddle` works unless another command has the same name.

## Fit the team to your project

```
/huddle:init
```

`init` reads your repo (apps, stack, markets, sensitive areas), asks only what it can't find out, and proposes a bench: library roles that should join, default roles you rarely need, and new roles if nothing in the library fits. It writes `.huddle/team.md` after you approve. Every huddle then gets your project profile as context.

Without `init`, huddle uses the default bench.

## The team

50 roles ship with the plugin in [`roles/`](roles/).

| Joins | Roles |
|---|---|
| Every huddle | `security-engineer`, `tech-lead` |
| Default bench: joins when the task concerns it | `product-manager`, `ux-designer`, `ui-designer`, `accessibility`, `frontend-engineer`, `backend-engineer`, `qa-engineer`, `devops-sre`, `data-analytics`, `marketing`, `seo`, `growth-cro`, `localization`, `legal-privacy`, `customer-support`, `technical-writer` |
| Library: on call with `+role`, or put on the bench by `init` | `skeptic`, `customer`, `mobile-engineer`, `desktop-engineer`, `database-engineer`, `data-engineer`, `ml-ai-engineer`, `performance-engineer`, `api-integrations-engineer`, `cloud-platform-architect`, `developer-experience`, `release-manager`, `test-automation-engineer`, `gis-maps-engineer`, `penetration-tester`, `compliance`, `fraud-risk`, `trust-safety`, `ux-researcher`, `content-designer`, `business-analyst`, `pricing-monetization`, `sales-engineer`, `customer-success`, `billing-tax`, `ecommerce-operations`, `payments-checkout`, `copywriter`, `email-crm`, `social-media`, `app-store-optimization`, `performance-marketing` |

Security Engineer, Penetration Tester, Tech Lead, Product Manager and UX Designer run on your session's model; the other roles default to Sonnet to keep a big huddle affordable.

## Your own roles

Add a role as `.huddle/roles/<slug>.md` in your project:

```markdown
---
invite: auto
when: The task touches the Shopify theme or storefront.
model: sonnet
---

# Shopify Expert

You are the Shopify developer who knows the platform's limits.

Look at:
- what the theme, apps and Liquid can do without custom code
- app proxy and webhook HMAC verification
- checkout extensibility limits
```

- `invite`: `always` (every huddle), `auto` (joins when `when` fits the task) or `manual` (only with `+slug`)
- `when`: one sentence the orchestrator uses to decide
- `model`: optional; leave it out to use your session's model

A file with the same name as a library role replaces that role for your project, so you can tune `security-engineer.md` to your stack.

`.huddle/team.md` and `.huddle/roles/` are your team's configuration; commit them if you like. Plans in `.huddle/plans/` are ignored by git automatically.

## Install

```
/plugin marketplace add kamwoz/huddle
/plugin install huddle@huddle
```

To try a local copy without installing it:

```bash
claude --plugin-dir /path/to/huddle
```

## A note on security

A security review lowers the risk of shipping something exploitable; it does not guarantee that nothing can be attacked. Keep your usual tests, dependency scanning and, for high-stakes code, a human review.

## Evals

Four cases in [`evals/`](evals/) check that a backend task doesn't cast SEO or marketing, a UI task casts UX and accessibility, and `init` decides from the repo (a mobile-only app drops SEO; a web + mobile monorepo keeps it). Each run starts real agents and costs tokens:

```bash
claude plugin eval . --scaffold --allow-tools Write --ablation none --judge-model sonnet
```

## License

[MIT](LICENSE)
