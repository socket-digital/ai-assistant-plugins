# Socket plugins for AI assistants

Plugins that teach AI assistants how to work with [Socket](https://usesocket.com), the practice management software for accounting and advisory practices.

| Plugin | What it does |
| --- | --- |
| [Socket for Practices](socket-for-practices/) | Drafts proposals, renews clients, reviews the sales pipeline, prepares client meetings and reports on practice performance |

## Working on a plugin

Check a plugin's files before opening a pull request:

```bash
claude plugin validate --strict --profile directory socket-for-practices
```

Each plugin's `evals/` folder tests how the skills behave, using made-up replies in place of a real Socket account. Running them calls a model and costs money:

```bash
claude plugin eval socket-for-practices --ablation none --no-publish
```

This repository is public. Use made-up practices, people and clients in every example and test.

## Licence

[Apache 2.0](LICENSE). The licence does not cover Socket's name, logo or trade marks.

To change a plugin or publish a new version, see [CONTRIBUTING.md](CONTRIBUTING.md).
