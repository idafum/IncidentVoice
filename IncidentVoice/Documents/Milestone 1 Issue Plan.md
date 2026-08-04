# Milestone 1 Issue Plan

Milestone: `Local Incident MVP`  
Target due date: August 15, 2026

## Milestone Goal
Deliver a local-only iOS workflow where a user can create an incident manually, save it as a draft, reopen it later, edit it, review it, and delete it.

## How To Use This Document
- Create each issue in the `idafum/IncidentVoice` repository
- Assign each issue to the `Local Incident MVP` milestone
- Add each issue to the `Incident Voice Development` project
- Use the checklist below to track what has been created
- Copy each issue body section directly into GitHub

## Issue Creation Checklist
- [ ] Issue 1: Milestone 1: Create local incident draft data model
- [ ] Issue 2: Milestone 1: Build manual incident entry form
- [ ] Issue 3: Milestone 1: Save and edit incident drafts locally
- [ ] Issue 4: Milestone 1: Display saved incident drafts
- [ ] Issue 5: Milestone 1: Reopen and continue saved draft
- [ ] Issue 6: Milestone 1: Delete saved incident draft
- [ ] Issue 7: Milestone 1: Validate manual incident report fields
- [ ] Issue 8: Milestone 1: Add incident review screen
- [ ] Issue 9: Milestone 1: Test incident validation and local persistence

## Recommended Labels
- Issues 1 through 8: `type: feature`
- Issue 9: `type: test`

## Recommended Creation Order
1. Issue 1
2. Issue 2
3. Issue 3
4. Issue 4
5. Issue 5
6. Issue 6
7. Issue 7
8. Issue 8
9. Issue 9

---

## Issue 1
Title: `Milestone 1: Create local incident draft data model`

```md
## User outcome
The app has a real incident draft model instead of the starter template item list.

## Problem
The current project still uses the default SwiftData sample model (`Item`) with only a timestamp. That does not represent the real data needed for an incident reporting workflow.

## Scope
- Replace the sample `Item` model with an incident-focused SwiftData model
- Add fields for:
  - report title
  - incident description
  - location
  - incident date
  - draft status
  - created date
  - updated date
- Add sensible defaults for a new draft
- Update app wiring so the new model is used by the local model container

## Acceptance criteria
- The app builds successfully with the new model
- A new incident draft record can be created in SwiftData
- The old timestamp-only sample model is removed from the active app flow
- Naming reflects the incident domain, not generic sample data

## Out of scope
- Incident form UI
- Validation rules
- Review screen
- Backend or authentication work
```

## Issue 2
Title: `Milestone 1: Build manual incident entry form`

```md
## User outcome
A user can start a new incident and manually enter the core report information.

## Problem
There is currently no incident entry experience. The app still shows the default sample list UI, which does not support the product goal.

## Scope
- Create a SwiftUI form for entering:
  - report title
  - incident description
  - location
  - incident date
- Add a navigation entry point for creating a new incident draft
- Bind the form to editable draft state
- Keep the screen structure simple and easy to understand

## Acceptance criteria
- A user can open a screen to start a new incident
- A user can type into all core form fields
- A user can change the incident date
- The new incident form is reachable from the app’s main screen
- The app builds successfully after the new screen is added

## Out of scope
- Validation messages
- Review screen
- Draft persistence behavior
- Voice input
- Attachments
```

## Issue 3
Title: `Milestone 1: Save and edit incident drafts locally`

```md
## User outcome
A user can save an incident draft locally, close the app, reopen it later, and continue editing the same draft.

## Problem
Even with a data model and form, the app is not useful unless draft data can be persisted and updated locally.

## Scope
- Save a new incident draft using SwiftData
- Support editing an existing draft without creating duplicates
- Track `createdAt` and `updatedAt`
- Ensure saved drafts persist across app relaunches
- Keep the persistence flow clear and simple for Milestone 1

## Acceptance criteria
- A user can save a new incident draft locally
- A saved draft still exists after relaunching the app
- Editing an existing draft updates the same record
- `updatedAt` changes when a draft is modified
- The app builds successfully with the persistence flow in place

## Out of scope
- Draft list filtering
- Search and sorting controls
- Submission to a backend
- Sync behavior
- Multi-user support
```

## Issue 4
Title: `Milestone 1: Display saved incident drafts`

```md
## User outcome
A user can see their previously saved incident drafts from the main screen.

## Problem
Saved drafts are not useful if there is no clear way to view them after they have been created.

## Scope
- Replace the sample list UI with a drafts list
- Show useful summary information for each draft, such as:
  - title
  - incident date
  - last updated date
  - draft status
- Add a clear empty state when no drafts exist
- Use a simple default sort order

## Acceptance criteria
- Saved incident drafts appear in a list on the main screen
- Each row shows enough information to identify the draft
- A meaningful empty state is shown when there are no drafts
- The app builds successfully with the new list UI

## Out of scope
- Search
- Advanced filtering
- Custom sorting controls
- Assigned or submitted incident views
```

## Issue 5
Title: `Milestone 1: Reopen and continue saved draft`

```md
## User outcome
A user can tap a saved draft and continue editing it.

## Problem
Viewing drafts is only partially useful unless a user can reopen a specific draft and continue from where they left off.

## Scope
- Add navigation from the drafts list into the incident form
- Load the selected draft into the editing flow
- Prepopulate the form with the draft’s existing values
- Keep create and edit flows understandable and distinct

## Acceptance criteria
- Tapping a draft opens it for editing
- Existing values appear correctly in the form
- Changes made during edit can be saved back to the same draft
- The app builds successfully with the reopen flow in place

## Out of scope
- Concurrent editing rules
- Multi-user state
- Remote sync
```

## Issue 6
Title: `Milestone 1: Delete saved incident draft`

```md
## User outcome
A user can remove drafts they no longer need.

## Problem
Draft storage needs a cleanup path, otherwise the app will accumulate stale or unwanted drafts.

## Scope
- Add delete support for drafts from the main list
- Use standard iOS list deletion behavior
- Add confirmation if the final UI supports it

## Acceptance criteria
- A user can delete a draft from the drafts list
- Deleted drafts no longer appear in the list
- Deleted drafts are removed from local persistence
- The app builds successfully with deletion support

## Out of scope
- Undo support
- Bulk delete
- Trash or archive behavior
```

## Issue 7
Title: `Milestone 1: Validate manual incident report fields`

```md
## User outcome
A user gets clear feedback when required report information is missing or incomplete.

## Problem
Without validation, users can save or review incomplete incident reports with unclear quality.

## Scope
- Define the minimum required fields for Milestone 1
- Prevent invalid data from progressing where appropriate
- Show clear validation messages near the relevant fields or actions
- Keep validation rules simple and local to the app

## Acceptance criteria
- Required fields are clearly identified in behavior or UI
- A user cannot proceed through protected actions with incomplete required data
- Validation messages explain what needs to be fixed
- The app builds successfully with validation in place

## Out of scope
- Advanced business rules
- Server-side validation
- Role-based validation differences
```

## Issue 8
Title: `Milestone 1: Add incident review screen`

```md
## User outcome
A user can review the full incident content in a read-only summary before considering the draft complete.

## Problem
Forms are useful for entry, but users also need a cleaner summary view to confirm what they entered.

## Scope
- Create a read-only review screen for the current draft
- Display the key incident fields in a clear summary layout
- Allow the user to return to editing from the review screen
- Keep the review flow local-only

## Acceptance criteria
- A user can open a review screen for the current draft
- The review screen reflects the latest draft values
- A user can return from review to edit the draft
- The app builds successfully with the review flow in place

## Out of scope
- Backend submission
- Approval workflows
- Attachments
- Voice transcript review
```

## Issue 9
Title: `Milestone 1: Test incident validation and local persistence`

```md
## User outcome
Core draft behaviors are protected by automated tests, reducing regressions as the app grows.

## Problem
Milestone 1 introduces local persistence and validation logic that should be verified automatically instead of only by manual testing.

## Scope
- Add unit tests for incident draft validation rules
- Add unit tests for local persistence flows where practical:
  - create
  - load
  - update
  - delete
- Use the Testing framework already appropriate for the project
- Keep tests focused on logic with clear pass/fail outcomes

## Acceptance criteria
- Tests run successfully in the project
- Validation logic has meaningful automated coverage
- Local draft persistence behavior has meaningful automated coverage
- Tests are understandable and tied to Milestone 1 behavior

## Out of scope
- Full UI automation coverage
- Backend integration tests
- Performance testing
```

## Branch Planning Notes
- You do not need one branch per issue, but that is a good default for smaller tasks
- If two issues are tightly coupled, it is acceptable to complete them on one branch
- Avoid putting the whole milestone on a single long-lived branch

## Suggested Branch Names
- `issue-1-incident-draft-model`
- `issue-2-incident-entry-form`
- `issue-3-local-draft-save-edit`
- `issue-4-display-saved-drafts`
- `issue-5-reopen-saved-draft`
- `issue-6-delete-saved-draft`
- `issue-7-validate-incident-fields`
- `issue-8-incident-review-screen`
- `issue-9-test-validation-persistence`
