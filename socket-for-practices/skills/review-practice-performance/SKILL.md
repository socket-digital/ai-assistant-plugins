---
name: review-practice-performance
description: Review how an accounting or advisory practice is performing, using its figures in Socket. Use when someone asks how the practice is doing, about fees billed, recurring fees, fees won or lost, win rate, open proposals, or what is being billed this month. Covers the whole practice. For one client's fees, use prepare-client-meeting instead.
---

# Review practice performance

Explain in plain English how the practice is doing and what to look at next.

## Rules

- This skill only reads.
- Keep three kinds of figure apart and label them: **billed** (invoices raised), **contracted** (fees agreed on proposals) and **forecast** (expected and not yet billed). Never add one kind to another.
- Read each report's `caveats` and `provenance` before quoting its figures. When a figure comes from billing plans and not invoices, say so beside it.
- Never show missing or refused data as zero. Say that it isn't available and why.
- Socket doesn't hold payments, so it can't say who has paid or what is overdue.
- If Socket's tools are not available, tell the user to connect Socket in their assistant's connector settings, then stop. Do not answer from memory.

## Steps

### 1. Read the figures

Call Socket's `get-insights-report` once, with:

- `reports`: `headlines`, `recurring-base-movement`, `win-rate`, `proposal-pipeline`, `total-billing` and `coverage`
- `period`: `last_12_months`, or `last_6_months` or `last_3_months` if the user asks

Call `get-billing-report` with the `billing-plan` report and `billingMonth` set to the current month as YYYY-MM. If you leave the month out, Socket can answer for a different one.

### 2. Lead with what matters

Open with the two or three things that matter most, each in a sentence with its figure. Then give the detail:

**Fees**
- Billed over the period, split into recurring and one-off.
- The last full month on its own, from `total-billing`. That report always covers twelve months back and three ahead, whatever period was asked for.
- The recurring fee base at the start and end, and what was won, lost, increased and reduced. These are contracted fees.

**Proposals**
- How many are open and their value. This is a yearly value, so label it that way.
- The win rate. If `hasThinSample` is true, say there are too few closed proposals to read much into it.

**This Month's Billing**
- The month, its status, the total and how many clients. While the status is `draft` or `approved`, this is what the plan will bill, not what has been billed. `sending` means invoices are being created now. `finalised` means the month is closed: say so, and don't call it upcoming. It doesn't prove every invoice went out, so use `total-billing` for what was billed.
- What needs attention, such as clients with issues or not linked to the accounting system.
- If `isRefreshing` is true, say the plan is being rebuilt and leave its figures out.

**What to Look at Next**
- Two or three suggestions, each tied to a figure above.

If `coverage` shows less history than the period, say how much there is.

### 3. If something is refused

Refused reports are listed in `notAvailable` with a `reason`. Give whatever else is available, and explain in one line:

- `not_subscribed`: these figures need the Pro Features add-on. Still give this month's billing.
- `not_permitted`: the user's Socket account doesn't have permission to see billing. That covers both reports, so there is nothing more to show.
- `group_practice`: figures for a group practice are on the Insights page in Socket. A group practice usually has no billing plan of its own either, so expect both to be missing.
- `no_plan_for_month`: there is no billing plan for this month. That is not the same as billing nothing. Offer one of the months Socket lists.

Do not ask again for a refused report.
