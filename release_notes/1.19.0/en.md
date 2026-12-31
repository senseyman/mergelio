# New

- **See merge conflicts before you merge.** Mergelio now works out whether a merge would conflict, without touching your working tree or index.
  - In the sidebar, a local branch that would conflict if merged into the current one has a merge icon. Hover it to see the files that would conflict (up to five, then how many more).
  - When your branch and its upstream have both moved on, the **Pull** button shows a warning if pulling would conflict. Hover the button to see which files. There's no warning when pulling would rebase instead, whether you chose **Rebase** in Mergelio or git's `pull.rebase` or `branch.<name>.rebase` says so. Changing that setting takes effect on the next refresh.
  - A pull request opened for review says whether it merges cleanly into its target or which files would conflict. It's checked locally, with the commits the review has already fetched.
  - Up to 50 branches are checked at once, and only again when a branch moves. This needs git 2.40 or later. With an older git nothing is shown.
- **CI checks in commit details.** On GitHub and GitLab, the details of a selected commit now have a **Checks** section listing its CI runs and their jobs, with each job's state and how long it took. Click a job to read its log in Mergelio, with colours, live while the job is running, or the end of a very long log with a link to the full one. A job from another service opens its page in your browser. GitHub shows job logs only to a connected account, so without a token Mergelio says to connect one in **Preferences → Credentials**. Jobs are listed by name, so `Tests (2/4)` comes before `Tests (10/12)`.
- **Re-run CI from Mergelio.** With **Allow actions on the forge** turned on and a token that may do it, the **Checks** header has **Re-run failed** when the forge's own CI failed, and an open job log has **Re-run job** once the job has finished. Neither asks for confirmation, since nothing is lost. After a re-run, Mergelio checks the commit's CI every few seconds for a minute, and an open log follows the job's new attempt. While actions are off, the buttons are disabled and their tooltip says why.
- **CI badges in the graph.** A small icon next to a commit's message shows whether its CI passed, failed, is running or finished with mixed results. Hover it to read the result in words. Badges come from CI Mergelio has already read: commits whose checks you opened and open pull requests. With a token, Mergelio also reads up to 20 branch tips on `origin`. Without a token it asks for nothing extra.
- **A pull request review lists its CI like the Checks section**, grouped by run, and its jobs open their logs in Mergelio too.
- **Click a tag to find its commit.** Clicking a tag in the sidebar selects the commit it marks in the graph, and the tag stays highlighted while that commit is selected. Double-click a tag to check it out as a detached HEAD.

# Changed

- **Faster with large histories.** Measured on the Flutter SDK repository, about 100,000 commits:
  - Scrolling to the next page of history no longer reads all earlier pages again, so each page takes about the same time however far down you are.
  - The graph no longer reads every commit's full description. Descriptions load when you select a commit, and **Edit message…** reads the description before it opens. If the message can't be read, it says so instead of opening with an empty description. The first page now loads in about two thirds of the time.
  - Reading history, diffs and blame no longer happens on the thread that draws the window, so large ones don't make it stutter.
  - On macOS and Windows, saving a file in your editor refreshes only the list of changes, which is one git command instead of more than a dozen. Window focus, the refresh shortcut, your own actions and terminal commands still refresh everything.

# Fixed

- On GitHub, a commit with many check runs now lists all of them, not only the first page.
