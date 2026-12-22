# New

- **Repository insights.** Open **Repository insights…** from the command palette to see how a repository has grown: totals for commits, contributors, lines changed and files changed, a commit activity chart, contributors ranked by commits, and the most changed files. Pick **All time**, **Last 12 months**, **Last 90 days** or **Last 30 days**, and click a contributor to see only that person's work.
  - The chart shows commits per week, month or year depending on how much history the period covers. Hover a bar to see its count.
  - Merge commits are not counted. Dates are author dates, so they show when each change was written, and names follow the repository's `.mailmap`.
  - Only the newest 20,000 commits are read, and the panel says when it hits that limit. The history is read once and kept until HEAD moves, so reopening the panel is quick.
- **Ten more languages.** Mergelio is now also available in German, French, Spanish, Italian, Portuguese (Brazilian), Polish, Chinese (Simplified), Japanese, Korean and Hindi. **Preferences → General → Language** is now a dropdown that lists every language under its own name, so you can find yours even if the app is in a language you can't read. These translations were made with machine help and haven't been checked by native speakers yet. Corrections are welcome.

# Fixed

- **Push works for a branch whose upstream has a different name.** A branch created from `origin/main` tracked `origin/main`, and git refused a plain push because the names didn't match, so **Push** and force push failed. Mergelio now publishes such a branch under its own name and sets it as the upstream, as `git push -u origin <branch>` does. If you set `push.default` yourself or push to a different remote, Mergelio leaves the push to git's rules. New branches made from a starting point with a different name no longer track it.
- If your system language isn't one Mergelio ships, the app now uses English. Before, the window could open in German while notifications stayed in English.
- If your saved language is no longer available, the app now follows the system language, which is what Preferences already showed as **System**. Before, it switched to English.
