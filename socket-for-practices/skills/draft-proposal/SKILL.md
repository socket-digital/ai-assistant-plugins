---
name: draft-proposal
description: Draft a new proposal in Socket from call notes, a transcript or an email. Use when someone at an accounting or advisory practice wants to turn a discovery call into a proposal, quote or price up a prospect, or put together services for a new client. For a client who already has services in Socket and needs renewing, repricing or updating, use renew-client instead.
---

# Draft a proposal

Turn what the user knows about a client into a draft proposal in Socket. Socket builds the plan from the practice's own pricing menu. Your job is to give it good notes, explain what it produced, fill the gaps with the user, and create the draft once they agree.

## Rules

- Create nothing until the user has seen the plan and said yes. Creating the draft can also add clients and contacts to the practice's records.
- Never say or imply that anything has been sent to a client. The result is a draft for the practice to review and send in Socket.
- Never estimate or add up a total. Give a price only when Socket returns that proposal's total, exactly as Socket gives it. Otherwise, send the user to the draft for it.
- Use only what the user and Socket have told you. If a detail is missing, ask for it.
- If Socket's tools are not available, tell the user to connect Socket in their assistant's connector settings, then stop. Do not answer from memory.

## Steps

### 1. Check there is enough to start

You need to know who the client is and what they need. If either is missing, ask for it and wait. Otherwise start without asking anything: Socket will find the remaining gaps.

### 2. Check whether they are already a client

Search with Socket's `search-clients` tool, using the distinctive part of the name without its legal ending ("Harbour Lane", not "Harbour Lane Ltd"). If the notes include an email address, search for that too, because it finds a client who trades under a different name.

For a match that is clearly the same business, call `get-client-active-services` with today's date as `asAt`. If they already have services, tell the user and offer to renew the client instead. Wait for their answer before going on. If they still want a separate new proposal, carry on.

If you are not sure a match is the same business, ask.

### 3. Ask Socket for a plan

Call `generate-proposal-plan` with the notes as `transcript`. Pass on everything relevant the user gave you, in their words. Keep the `agentRunId` it returns.

Call `get-proposal-plan` with that id until `status` is `completed` or `failed`. Wait at least `retryAfterSeconds` between calls, and share `progress.description` so the user can see what is happening. It usually takes under a minute. If it stays `pending`, keep checking and do not start another.

- **Refused because this is a group practice:** proposals are held by its individual practices. Tell the user to connect to the one the proposal belongs to, and stop.
- **Completed with a plan:** go to step 4.
- **Completed with no plan:** pass on `unsubmittedReason` and ask for what is missing. Do not send the same notes again.
- **Failed:** tell the user. If `canRetry` is true, offer to try once more.

### 4. Show the plan and ask about the gaps

Keep it short:

- **Clients:** each one, and whether Socket will use an existing record or add a new client. Say if an existing client's entity type would change. Name any contact without an email address, because Socket will not add them.
- **Services:** grouped by section, with how each is billed. Point out any marked low confidence, and any marked as an optional extra.
- **One-off projects:** anything in `customProjects`, with the hours or fee the plan gives it. Say that these were suggested by Socket's AI and need checking.
- **Questions:** one list covering everything in `missingFields`, plus anything in `notes` the user needs to decide.

If a service needs a typed fee (`manual_fee`), ask the user for it. Never suggest a figure. If they don't have one yet, offer to leave the service out so they can add it to the draft in Socket.

Ask only about what Socket found missing. End by asking whether to create the draft.

### 5. Check for duplicates

Before creating, every client in the plan without an entry in `clientMatches` needs checking with `search-clients`, by name and by contact email. If one looks like an existing client, ask the user. One person can act for several businesses, so a shared email address is a question and not proof.

### 6. Create the draft

After the user says yes, call `create-proposal-from-plan` with the `agentRunId`:

- **No changes:** send the `agentRunId` alone.
- **Contact details, an existing client, a removed service, an optional extra or a changed pricing answer:** send `edits`.
- **A typed fee, a removed project, or a missing detail that `edits` does not cover:** send the full `plan` with the change made. First remove `existingClient` from every entry in `clientMatches`, because Socket does not accept it back.

If Socket refuses:

- `possible_duplicate_clients`: show the user what it found and ask. If it is the same business, link the client in Socket. If the match is only in the practice's connected system, such as Xero, use `adoptIntegrationClients` with the details Socket gave, so no second copy is made there. Use `allowNewClients` only once they confirm it is a different business.
- `plan_validation_failed`: explain the problem in plain English, fix it with the user and try again.
- **A draft already exists for this plan:** give the user that one. Do not start again to get round it.
- **Anything else:** pass on the reason and follow the hint. Do not repeat the same call.

### 7. Hand over

Give the user the `proposalUrl` link. List the clients and contacts that were added and the ones that were reused. Say that it is a draft and that nothing has gone to the client. Unless Socket returned the total, say that the price is on the draft in Socket.
