# New

- **Pull request conversations.** A pull or merge request opened in the branch review has a new **Conversation** section after the CI jobs and the description. It shows comments, submitted reviews with their verdict, and inline review threads with their file, line, quoted code and replies, oldest first. Threads are marked **Outdated** on GitHub and **Resolved** on GitLab. A summary at the top shows who approved and who asked for changes. The issue view now lists an issue's comments under its description too. This works with GitHub and GitLab, self-hosted servers included.
- **Act on pull requests and issues from Mergelio (opt-in).** Turn on **Allow actions on the forge** in **Preferences → Credentials**. It is off by default, and while it's off Mergelio only reads from GitHub and GitLab. With it on, and with a token that is allowed to write:
  - **Comment and review.** The Conversation section gets a comment box with **Comment**, **Approve** and **Request changes** (GitLab has Comment and Approve), and each review thread gets **Reply**. A verdict applies to the commit you're looking at, so if someone has pushed since, the forge refuses it.
  - **Comment on lines.** In the review's three-dot view, click a line number (a **+** shows on hover), drag or shift-click to pick several lines in one hunk, or right-click a line and choose **Comment on this line**. Comments stay pending under their lines until you send them all as one review from **Submit review…**, with an optional summary and Comment, Approve or Request changes. If the request changes after you've started, the pending comments are kept but can't be sent, so they never land on the wrong lines.
  - **Merge, close, reopen.** An open request offers **Merge…** and **Close**, and a closed one offers **Reopen**. Merge always asks first and offers only the merge methods the repository allows. GitHub or GitLab does the merge, and Mergelio commits nothing locally. If the request has changed since you reviewed it, the merge is refused.
  - **Re-run failed CI.** When a job has failed, the CI header has **Re-run failed**. On GitHub it re-runs the failed jobs for the reviewed commit, and on GitLab it retries the latest failed pipeline.
  - **Create pull requests in Mergelio.** **Create pull request…** (**Create merge request…** on GitLab) opens a form for the target branch, title, description and draft, instead of the browser. If the repository has a pull request template, the description starts from it. If your branch isn't on origin yet, **Push and create** pushes it first. If origin is missing some of your commits, the form offers to push them first. Mergelio never force-pushes.
  - **Work on issues.** The issue view offers **Close issue**, **Reopen issue**, **Labels…** and a comment box, and the **+** in the Issues header opens a **New issue** form. You can only pick labels that already exist in the repository.

  With actions off, or with a read-only token, the buttons stay visible but disabled and say why, and **+** and **Create pull request…** open the forge's page as before.
- **Remote branch at HEAD.** In the sidebar's Remotes section, the remote branch your current branch tracks is now shown in bold with a **HEAD** badge while it's on the same commit as your branch, so you can see at a glance that everything is pushed. If the branch doesn't track anything, the remote branch with the same name is marked instead.
- **Linux arm64 builds.** `.deb` and `.rpm` packages are now published for arm64 as well as x64, and the in-app updater offers them to arm64 installs.

# Changed

- **No Windows build in this release.** Windows installers are paused while the installer format is replaced. Installed Windows copies show these release notes instead of an update. Windows can still be built from source.
- **The "Share anonymous usage data" switch is gone.** Mergelio never sent usage data: the switch existed, but no data was ever collected. It has been removed, and the docs now say plainly that there is no telemetry.

# Fixed

- The sidebar's pull request and issue lists no longer stop after the first page when a repository has more than one page of them.
