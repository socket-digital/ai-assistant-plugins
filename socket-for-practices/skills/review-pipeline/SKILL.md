---
name: review-pipeline
description: Review the sales pipeline in Socket and act on it. Use when someone at an accounting or advisory practice asks which leads need attention, what follow-ups are overdue, who to chase, what is on their plate in sales, or wants to log a call or note on a lead, book a follow-up, move a lead's stage or mark a lead as lost. Needs Socket's Leads add-on.
---

# Review the pipeline

Show the practice which leads need attention and what to do next, then make the changes the user agrees to.

## Rules

- Make only the changes the user has agreed to, one named lead at a time. A review on its own changes nothing.
- Never say or imply that anything has been sent to a client or prospect. These tools update the practice's own records.
- Deal values are rough sizes. Never present one as a price, and never add them up as expected income.
- Give the `leadUrl` link for every lead you mention. If a follow-up's lead isn't in the list you read, get the link from `get-lead`.
- If Socket's tools are not available, tell the user to connect Socket in their assistant's connector settings, then stop. Do not answer from memory.
- If Socket answers `leads_not_enabled`, tell the user what its hint says and stop.

## Review

### 1. Read the pipeline

- `describe-lead-pipeline` for the practice's own stage names and reasons for losing a lead.
- `list-team-members` for names. The row with `isYou` is the user.
- `list-leads` with `scope` `active`, `sortBy` `lastActivityAt`, `sortDirection` `asc` and `perPage` 100.
- `list-lead-activities` with `sortBy` `due`, `sortDirection` `asc` and `perPage` 100.

Both lists are paged. Read `total` and fetch every page, because a lead can only be called unbooked once you have seen all the follow-ups. If you stop early, say how many you read out of how many.

### 2. Choose whose leads to show

Show the whole practice, grouped by the lead's owner. If a follow-up belongs to someone else, name them beside it. If the user asks for "just mine", keep the leads whose `ownerId` is theirs and the follow-ups whose `ownerId` is theirs. Filter the rows you have already read instead of using the tool's `ownerId` filter. For a lead with a proposal, Socket shows the proposal's owner but filters by the lead's, so the filter can miss some.

### 3. Put the most urgent first

Within each owner:

1. **Overdue follow-ups:** a `due` date before today.
2. **No recent activity:** nothing in the last 14 days by `lastActivityAt`. Say you used 14 days, and use another number if the user prefers.
3. **Hot leads with nothing booked:** `temperature` is `hot` and no outstanding follow-up belongs to that lead.

A follow-up with `leadIsLost` belongs to a lead that is already closed. List these separately at the end, not among the urgent leads.

List each lead once, under its most urgent heading. Suggest one next step for each. Start with a sentence on the overall picture, and keep healthy leads to a count.

### 4. Check reminders before suggesting a chase

Socket can remind clients about proposals automatically. Before suggesting that anyone chases a proposal, call `get-proposal-reminders` with the lead's `proposalId`. Say which reminders have gone and when the next is due. If one is due in the next few days, suggest waiting for it.

A lead with no `proposalId` has no reminders to check. This review only covers proposals linked to a lead, so don't describe it as every proposal awaiting a response.

End by offering to make any of the changes below.

## Changes

Say exactly what you will record and on which lead, and wait for a yes. If the user's own message already gave the lead and the details, that is the yes. Afterwards, say what you changed and link to the lead.

| The user wants to | Use |
| --- | --- |
| Add a note | `add-lead-note` |
| Log a call, email or meeting that has happened | `create-lead-activity` with `due` set to the date it happened, then `complete-lead-activity` on that new entry |
| Book a follow-up | `create-lead-activity` with a `due` date |
| Tick off or reopen a follow-up | `complete-lead-activity` |
| Change a follow-up | `update-lead-activity` |
| Move a lead to another stage | `move-lead-stage`, with an id from `describe-lead-pipeline` |
| Mark a lead as lost | `mark-lead-lost`, with one of the practice's reasons |

**Logging something that has already happened.** Put the real date in the description too, such as "Called on 9 March", then mark the new entry as done so it doesn't sit on the follow-up list. Socket records the contact as today, whatever date you give, so tell the user that last contact will show today. Leave any other open follow-up on the lead alone, but mention one the call may have covered.

**Ticking off several at once.** Each call, email or meeting you complete marks that lead as contacted today. Say so before you start.

**Marking a lead as lost.** Ask which of the practice's reasons applies if the user hasn't said. Include a note only if they gave one. If the lead has a proposal, it is closed by marking the proposal as lost in Socket, so point them there.

**Won leads and proposal stages.** These follow the proposal and can't be set by hand.

**If Socket finds a matching follow-up** (`possible_duplicate_activity`), show the user the existing one and offer to complete or change it. Use `allowDuplicate` only if they want both.
