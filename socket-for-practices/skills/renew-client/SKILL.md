---
name: renew-client
description: Renew an existing client's services in Socket by comparing what they have now with today's pricing menu, then drafting the renewal. Use when someone at an accounting or advisory practice wants to renew a client, move them to current pricing, or update an existing client's services or details such as turnover or headcount. Handles one client at a time. For someone who has no services in Socket yet, use draft-proposal instead.
---

# Renew a client

Compare one client's current services with the practice's pricing menu today, agree the changes with the user, and create a draft renewal in Socket.

## Rules

- Create nothing until the user has seen the changes, confirmed the type of renewal and said yes.
- Never say or imply that anything has been sent to the client. The result is a draft for the practice to review and send in Socket.
- Never estimate or add up a total, and never work out a fee increase. Give a price only when Socket returns that proposal's total, exactly as Socket gives it. Otherwise, send the user to the draft for it.
- Work on one client at a time. If the user names several, tell them so and ask which to do first. Wait for the answer before you look anyone up or start a plan, even if they say nothing has changed for any of them.
- If Socket's tools are not available, tell the user to connect Socket in their assistant's connector settings, then stop. Do not answer from memory.

## Steps

### 1. Find the client

Use Socket's `search-clients` tool. If several match, ask which one. Never pick for the user.

### 2. Look at what they have

Call `get-client-active-services` with the client's id and `asAt` set to null. That gives the services in place at the start of next month, which is when Socket starts the renewal.

- **No proposals in force:** there is nothing to renew. Say so and offer to draft a new proposal.
- **More than one:** ask which to renew. Refer to each by its number and version, such as "#1042 v2".
- **A renewal is already under way:** if an entry in `pendingActivity` has a `supersedesId` equal to the proposal being renewed, stop. Socket allows one at a time. Tell the user to finish that one, or delete it if it is still a draft.
- **Other pending activity:** mention it and carry on.

If the user wants a different start date, tell them the draft will start on the first of next month and that they can change the date on it in Socket.

### 3. Ask one question

Ask "What has changed?" and wait. "Nothing" is a fine answer. Skip the question if the user has already told you.

### 4. Ask Socket for the renewal plan

Call `generate-proposal-plan` with:

- `transcript`: what the user said has changed. If nothing has, say that: "Nothing has changed. Renew the current services on today's pricing menu."
- `renewalContext`: `clientId`, and the chosen proposal's id as `baseProposalId`. Without this Socket drafts a new proposal instead of a renewal.

Call `get-proposal-plan` with the `agentRunId` until `status` is `completed` or `failed`. Wait at least `retryAfterSeconds` between calls, and share `progress.description`. If it stays `pending`, keep checking and do not start another.

If it is refused because this is a group practice, proposals are held by its individual practices. Tell the user to connect to the right one, and stop.

If it completes with no plan, pass on `unsubmittedReason` and ask for what is missing. If it fails, tell the user, and offer one retry if `canRetry` is true.

### 5. Show what will change

The changes are in `plan.renewalDiff`:

- **Changing:** services being replaced, removed or updated, each with its reason.
- **New:** services in `additions`, each with its reason.
- **Staying the same:** a short list.
- **To add in Socket:** any new or replacement service with a typed fee, because a renewal plan can't carry one. Services that are staying keep the fee they have. One-off services on the old proposal are not carried over, so mention that if the user expects one.

Also ask about anything in `missingFields`, and pass on anything in `notes` the user needs to decide. A renewal doesn't save contact details, so if one is missing or wrong, ask the user to update it on the client in Socket.

### 6. Confirm the type of renewal

Show the type Socket recommends in `recommendedApproach`, say what it means, and ask the user to confirm it:

- **Minor adjustment** (`minor_adjustment`): a new version of the same proposal. The client does not sign again. It needs the Pro Features add-on.
- **Full renewal** (`full_renewal`): a new proposal, which the client needs to sign.

A minor adjustment is only for keeping services or updating their details. If anything is being added, replaced or removed, it has to be a full renewal, because the client should agree to the new services. This includes changes the user asks for after seeing the plan. If the user still wants a minor adjustment, explain that you can't draft it that way and that they can make the change themselves in Socket.

Changing a minor adjustment to a full renewal is always fine.

### 7. Create the draft

After the user says yes, call `create-proposal-from-plan` with the `agentRunId`:

- **No changes, and the recommended type:** send the `agentRunId` alone.
- **Small changes, and the recommended type:** send `edits`.
- **A different type:** send the full `plan`. Set `renewalDiff.recommendedApproach` to the new type and rewrite `recommendedApproachRationale` to match. First remove `existingClient` from every entry in `clientMatches`, because Socket does not accept it back.

If Socket refuses because a renewal or adjustment is already in progress, do not retry. Tell the user to finish that one or delete it if it is a draft. For anything else, explain the reason in plain English and follow the hint.

### 8. Hand over

Give the user the `proposalUrl` link. Say that it is a draft starting on the first of next month and that nothing has gone to the client. Unless Socket returned the total, say that the new price is on the draft in Socket.
