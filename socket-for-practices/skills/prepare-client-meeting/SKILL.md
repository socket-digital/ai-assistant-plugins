---
name: prepare-client-meeting
description: Prepare a one-page briefing on one client from Socket, covering their services, fees, billing, anything in progress and what is worth raising. Use when someone at an accounting or advisory practice has a client meeting, call or review coming up, or asks what they should know about a client, what a client has with them or what a client pays.
---

# Prepare for a client meeting

Give the user a one-page briefing on one client, from what Socket holds.

## Rules

- This skill only reads. Change nothing while preparing the briefing.
- Report Socket's figures as they are given, with any warning that comes with them. Do not work out new ones.
- Use the practice's own currency and tax term as Socket returns them.
- Never say or imply that anything has been sent to the client, unless Socket's record shows it.
- If Socket's tools are not available, tell the user to connect Socket in their assistant's connector settings, then stop. Do not answer from memory.

## Steps

### 1. Find the client

Use Socket's `search-clients` tool. If several match, list them and ask which one. Never pick for the user.

### 2. Read the record

- `get-client-active-services` with `asAt` set to today's date. If you leave it out, Socket answers for the start of next month.
- `get-billing-report` with the `client-billing` report and the client's id.
- `list-leads` with `search` set to the client's name and `scope` `active`. The search also matches titles and people, so keep only rows whose `clientName` is this client. Use `get-lead` to read the notes and follow-ups on a match.
- `list-form-responses` with the client's id. This leaves out responses nobody has linked to the client, such as most from public forms.
- `get-proposal-reminders` for each proposal awaiting the client, using its id from `pendingActivity`.
- `get-pricing-menu` with the `menu` report, for the ideas section only.

### 3. Write the briefing

Keep it to one page.

**At a Glance**
- Their services now, grouped by section. If a proposal covers more than one business, say which services belong to which, and which business the fee is for.
- The monthly recurring fee and what has been billed in the last 12 months. Repeat any warning in the report's `caveats` that applies to a figure you quote.

**In Progress**
- Proposals in `pendingActivity`, described by their `status`. `draft` and `in_review` are still with the practice. `pending`, `awaiting_signatures` and `awaiting_payment` are waiting for the client. `won` means the client has agreed and it starts on its date, so never call it unanswered. Socket doesn't give the date one was sent, so don't say how long it has been waiting unless the reminders or the lead show it.
- Open leads, and follow-ups booked or overdue.
- Recent form responses, and what they asked for. Don't say nobody has read one: Socket only records that for some forms.

**Worth Raising**
- Only what Socket's records show. For example, services on an older pricing menu (`pricingMenuUpToDate` is false), an overdue follow-up, or a proposal awaiting an answer.
- Never name a service the client doesn't have here, even when a note points to one. That is your suggestion, so it belongs only in Ideas to Explore. The same goes for the opening summary and any mention of a renewal.

**Ideas to Explore**
- Begin the section with: "These are ideas from your AI assistant, not something recorded in Socket."
- Three at most. Give the fact each one came from, and word it as a question to ask the client. For example: "Their notes mention hiring two people in April. Would help with payroll be useful?"
- Suggest only services on the practice's own pricing menu that the client doesn't already have.
- Never include a price.
- Leave the section out if nothing in the record supports an idea. A service the client doesn't have is not a reason on its own.

### 4. Say what is missing

Leave out a section you couldn't read, and give the reason in one line. Never show it as empty or zero.

- **Billing refused with `not_permitted`:** the user's Socket account doesn't have permission to see billing.
- **Leads refused with `leads_not_enabled`, or forms refused:** the practice doesn't have that add-on.
- **No form responses:** say "no form responses linked to this client".
- **Pricing menu refused with `not_permitted`:** the user's Socket account doesn't have permission to see it. Leave out Ideas to Explore.
- **Nothing billed:** say "nothing billed through Socket". When `provenance.source` is `plans` or `mixed`, add that the practice bills some or all of its fees outside Socket.
- **No monthly recurring fee:** say that Socket shows none. Don't write zero.

### 5. Offer the next step

End with one offer that fits: renew the client, or log a follow-up on their open lead. Do it only if the user says yes.
