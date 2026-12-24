# Changing a Plugin

Each plugin has its own folder. `main` is always the version we are happy to publish, so every change reaches it through a pull request.

This repository is public. Write commit messages and pull requests for anyone to read, and use made-up practices and clients in every example and test.

## Making a Change

1. Create a branch from `main` and make the change.
2. Raise `version` in the plugin's `.claude-plugin/plugin.json`: the last number for a fix or wording change, the middle number for a new skill or a change in what a skill does.
3. Validate the plugin:

   ```
   claude plugin validate --profile directory socket-for-practices
   ```

   A "No icon" warning is expected. Keep images out of the plugin's folder, because the directory refuses a new plugin that has any. The listing's icon is uploaded on the directory's submissions page.

4. Run the automated checks for each skill you changed. They use made-up replies from Socket, so they never touch a real practice, but each run uses your Claude allowance.

   ```
   scripts/eval.sh socket-for-practices --case <name> --runs 1
   ```

   The checks are in `evals/socket-for-practices/`. Keep them out of the plugin's folder, because the directory refuses a plugin with too much text. Add or update one whenever a skill's behaviour changes.
5. Try the changed skill by hand on a test practice.
6. Open a pull request.

If the change relies on something new in Socket, merge it only once that is live in Socket. If one of Socket's connector tools is renamed or removed, check the skills that use it before that change goes live.

## Publishing a Version

1. Merge the pull request into `main`.
2. Claude's plugin directory finds the new version and checks it. Automatic publishing is off, so the version waits for us.
3. Publish it from [the directory's submissions page](https://claude.ai/directory/manage).
4. Tag the commit that was published, starting with the plugin's name:

   ```
   git tag socket-for-practices-v0.2.0 <commit>
   git push origin socket-for-practices-v0.2.0
   ```

A plugin's `name` can't be changed after it is published.
