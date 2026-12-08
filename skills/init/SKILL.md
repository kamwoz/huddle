---
name: init
description: Fit the huddle team to this project. Reads the repo, asks only what it can't find out, then proposes which library roles join the bench, which leave it, and new roles when none fit. Writes .huddle/team.md after the user approves.
disable-model-invocation: true
---

# Huddle init

Write everything the user reads in the user's language.

## 1. Read the project

Find out as much as you can yourself before asking anything:

- what the product is and who uses it: README, CLAUDE.md, docs, landing page copy
- every app in the repo, including each one in a monorepo: web, mobile, desktop, API, CLI, library
- the stack: manifests (package.json, pyproject.toml, go.mod, Gemfile, pubspec.yaml, Podfile, build.gradle and so on), frameworks, database, hosting, CI
- languages and markets: translation files, locales, currencies
- sensitive areas: auth, payments, personal data, user-generated content, admin tools
- public web pages that search engines index

If `.huddle/team.md` exists, read it too: this run updates it.

## 2. Ask what is missing

Ask only what the repo did not answer and what changes the team, in ONE round: number the questions and give your best guess for each, so the user can just say yes. Typical gaps: who the customers are (B2B, B2C), markets and languages, how the product makes money, team size, rules it must comply with, what matters most to the user. Skip anything the user already told you. Wait for the answers.

## 3. Propose the bench

Read the library in the plugin's `roles/` folder, two levels above this skill's base directory, plus `.huddle/roles/*.md` if any. Get every role's frontmatter in one call, with Grep for `^(invite|when|model):` over the folder, and the role names from the `# ` headings the same way. A role is `always`, `auto` (joins a huddle when its `when` fits the task) or `manual` (joins only when called with `+slug`).

Decide from what you found, not from fixed rules: a mobile-only app may not need SEO, while a monorepo with a web app and a mobile app does.

- **Join the bench:** `manual` library roles this project needs; they become `auto`.
- **Leave the bench:** `auto` roles this project will rarely need; they become `manual` and stay callable with `+slug`. `always` roles never leave.
- **New roles:** only for a need no library role covers, at most 5, each with a slug, its `when` and what it looks at.

Show the user the project profile, then the three lists, each role with one line on why. Ask them to approve or change it. Write nothing before they approve.

## 4. Write

After approval, write `.huddle/team.md`:

```markdown
---
promote: [slug, ...]
demote: [slug, ...]
---

# Project

<the approved profile: what it is, who uses it, apps and platforms, stack, markets and languages, sensitive areas, what matters most>
```

Write each approved new role to `.huddle/roles/<slug>.md` in the library's format: frontmatter `invite: auto`, `when` and `model: sonnet`, then a `# Title` heading, one line on who the role is, and a "Look at:" list of 3 to 6 points specific to this project.

On a re-run, show what changes against the existing files, and keep the user's own roles unless they agree to remove them.

Finish by telling the user that `.huddle/team.md` and `.huddle/roles/` can be committed, and that the next step is `/huddle <task>`.
