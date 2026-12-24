# Socket for Practices

Socket for Practices helps accounting and advisory practices get everyday work done from their AI assistant, using the practice's own clients, pricing menu and figures in [Socket](https://usesocket.com). It adds the Socket connector and five skills that know how to use it.

## What it does

| Skill | What you get |
| --- | --- |
| Draft a proposal | Your call notes become a draft proposal priced from your own pricing menu. It asks for missing details and checks for duplicate clients. |
| Renew a client | A client's current services compared with today's pricing menu, then a draft renewal. One client at a time. |
| Review the pipeline | Overdue follow-ups, quiet leads and hot leads with nothing booked, grouped by owner. It updates leads when you ask. |
| Prepare for a client meeting | A one-page briefing on a client: services, monthly fee, billing, anything in progress and what is worth raising. |
| Review practice performance | Fees billed, recurring fees, win rate and this month's billing, in plain English. |

## Try asking

- "Draft a proposal from these call notes for Harbour Lane Bakery: limited company, turnover around 400k, needs year-end accounts, VAT returns and payroll for six staff."
- "Renew Copper Kettle Cafes. Their turnover has gone up to 1.2m, everything else is the same."
- "Which of my leads need chasing this week?"
- "I'm meeting Fernbank Joinery tomorrow. What should I know?"
- "How is the practice doing this year, and what are we billing this month?"

## What you need

- A Socket account. The plugin sees and does only what your account allows.
- Review the pipeline needs the Leads add-on.
- Most of the figures in Review practice performance, and minor adjustments when renewing, need the Pro Features add-on.
- Billing figures need permission to see billing in Socket. Service ideas in a client briefing need permission to edit the practice.
- In a group practice, connect to the individual practice you want to work on. Figures for the whole group are on the Insights page in Socket.

## What it reads and changes

The plugin contains written instructions and the address of Socket's connector, `https://app.usesocket.com/mcp/practice`. It runs no code on your computer. You sign in to Socket and choose the practice to connect.

- **Reads:** clients, services, pricing menus, proposals, leads, team members, form responses and billing figures, depending on what you ask.
- **Sends to Socket:** what you ask it to record, such as call notes for a proposal or a note on a lead. Socket uses AI, provided by OpenAI, to turn call notes into a proposal plan. The privacy policy below says how long notes are kept.
- **Changes:** draft proposals, the client and contact records they need (including an existing client's entity type), and updates to leads. It creates a proposal only after you have seen the plan and agreed. It updates a lead when you ask for a specific change or agree to one it suggests.
- **Never sends anything to your clients.** Proposals are created as drafts for you to review and send in Socket.

Your AI assistant sees the information Socket returns, and handles it under its own terms.

## Privacy and support

- [Privacy policy](https://app.usesocket.com/privacy)
- [Terms](https://app.usesocket.com/terms)
- [Connecting AI assistants to Socket](https://help.usesocket.com/en/articles/15461089-connecting-ai-assistants-to-socket-mcp)
- [Help centre](https://help.usesocket.com), or message us from the chat in Socket

## Licence

Apache 2.0. See [LICENSE](LICENSE). The licence does not cover Socket's name, logo or trade marks.
