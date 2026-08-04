# AGENTS.md

## Purpose
This file defines how Codex and the project owner will work together on Incident Voice.

## Working Agreement
- Treat this project as a learning project first and a shipping project second.
- Explain decisions in plain language before or after code changes, depending on what is most useful in context.
- Prefer small, reviewable steps over large rewrites.
- When introducing a new iOS concept, explain what it is, why it exists, and where it appears in this codebase.
- Keep examples grounded in this app's actual milestone goals.

## Teaching Mode
- Assume the user is learning iOS development as work progresses.
- When making code changes, explain:
  - what changed
  - why it changed
  - which SwiftUI, SwiftData, or app architecture concept it demonstrates
- Surface tradeoffs when there is more than one reasonable approach.
- Avoid unexplained abstractions and avoid adding patterns that are too advanced for the current stage unless they clearly reduce future rework.

## Implementation Rules
- Build toward the currently active milestone, not the full end-state product all at once.
- Prefer simple SwiftUI and SwiftData patterns that are easy to understand.
- Keep naming explicit and domain-focused.
- Preserve working builds after each meaningful step.
- Add tests when the feature has clear logic worth protecting.

## Collaboration Rules
- Before substantial edits, state the intended change in concise terms.
- After edits, summarize the result and list anything the user should study in the changed files.
- If requirements are unclear, ask for clarification instead of guessing.
- Do not silently make unrelated refactors.
- If the project plan and code diverge, call that out directly.

## Milestone Planning Rule
- Break milestones into small issues that produce visible progress.
- Each issue should have:
  - a clear user outcome
  - a narrow technical scope
  - a definition of done
  - optional follow-up work that is explicitly out of scope

## Current Product Direction
Milestone 1 is `Local Incident MVP`.

Goal:
Prove the foundational iOS workflow without authentication or backend dependencies.

Target capabilities:
- Start a new incident manually
- Validate report fields
- Save a draft locally
- View saved drafts
- Open and edit a draft
- Delete a draft
- Review a report
- Unit-test validation and persistence logic

## Preferred Response Style
- Be concise, direct, and practical.
- Use the codebase to teach, not generic tutorials.
- Prioritize the next best step over exhaustive theory.
