---
name: huddle
description: Team huddle before building. The project's team of roles (security, tech lead, product, UX, frontend, backend, marketing and more) reviews a task in parallel, their recommendations become one plan, the work is built only after the user approves the plan, and the roles then check the result.
argument-hint: <task> [+role] [-role]
disable-model-invocation: true
---

# Huddle

Input: $ARGUMENTS

Split the input into the task and role changes: a word `+slug` adds a role, `-slug` removes one, everything else is the task. If the task is empty, ask for it and stop.

Write everything the user reads (team line, plan, questions, report) in the language the task is written in.

## 1. Build the bench

A role is a markdown file with frontmatter `invite` (always, auto or manual), `when`, and an optional `model`. Its file name without `.md` is its slug.

1. Read the library in the plugin's `roles/` folder, two levels above this skill's base directory. Get every role's frontmatter in one call, with Grep for `^(invite|when|model):` over the folder; read a role's full file only once it is on the team.
2. Read the project's own roles in `.huddle/roles/*.md` the same way, if any. A project file with the same name as a library file replaces it; any other project file adds a role.
3. If `.huddle/team.md` exists, read it. Slugs in its frontmatter `promote` become `auto`, slugs in `demote` become `manual`. An `always` role is never demoted. Its body is the project profile.

## 2. Pick the team

- every `always` role
- every `auto` role whose `when` fits this task; leave out roles with nothing to say about it
- every `+slug`, whatever its `invite`; for an unknown slug, say so and go on without it
- remove each `-slug` that is `auto` or `manual`; an `always` role cannot be removed: say so and keep it

Show the team in one line, each role with a few words on why. If a `manual` role's `when` clearly fits the task, add `Consider: +slug` after the line, without adding the role yourself. If there is no `.huddle/team.md`, end with `Tip: run /huddle:init to fit the team to this project.` Then go on without waiting.

## 3. Gather context

Write a context brief of at most 300 words: the project profile from `team.md`, or else what CLAUDE.md, README and the manifests say about the project; what the task touches; the constraints you found. Read only what the task needs. Do not plan yet.

## 4. Huddle

In ONE message, start one `huddle:reviewer` agent per team role with the Agent tool, so they run at the same time and none sees another's answer. When the role file has a `model`, pass it as the agent's model. Give each:

- the full text of its role file
- the task, word for word
- the context brief
- this answer format:

```
### <Role>
**Verdict:** go | go with changes | rethink (one line on why)
**Recommendations:** at most 5, most important first, each concrete enough to act on
**Risks:** what goes wrong if the plan ignores this role
**Questions:** only those whose answer would change the plan
```

## 5. Write the plan

Create `.huddle/plans/` if needed, and inside it a `.gitignore` containing `*` if there is none, so plans stay out of git. Write the plan to `.huddle/plans/<YYYY-MM-DD>-<task-slug>.md`:

- **Goal:** one sentence.
- **Team:** the roles, and why each was there.
- **Steps:** in order, each small enough for one commit, each tagged with the roles whose recommendations it carries.
- **Conflicts:** where roles disagree: who wants what, what you chose and why.
- **Decisions needed:** conflicts that are real trade-offs for the user (speed against polish, cost against scope), each with the options and your recommendation. Don't decide these yourself.
- **Dropped:** recommendations left out, and why (out of scope, too costly, later).
- **Open questions:** the roles' questions the code can't answer.

Keep the plan as small as the goal allows. An idea that grows the scope goes under Dropped unless the user asked for it.

## 6. Stop for approval

Show the user the goal, the steps, the decisions needed, the open questions, and the plan file's path. Ask them to approve, change or cancel. On changes, update the plan file and show it again. Touch no project file other than the plan until the user approves.

## 7. Build

If the project uses git, note the current commit first. Implement the approved plan step by step, following the project's conventions. If a step turns out to be wrong, stop and tell the user instead of quietly changing the plan.

## 8. Review

In ONE message, start one `huddle:verifier` agent for every role with at least one recommendation in the steps, passing the role's `model` as before. Give each its role file, the plan, its adopted recommendations, and what changed: `git diff` against the commit you noted plus new files, or else the list of changed files.

Fix every blocking finding. Then run `huddle:verifier` once more for each role whose blocking findings you fixed, on those findings only. Stop there: whatever still fails goes in the report.

Append a **Review** section to the plan file: per role, the verdict, what was fixed and what remains.

Finish with a short report: what was built, what each role checked, what was fixed, and what remains or was not verified.
