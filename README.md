<div align="center">

<img src="linux/packaging/icons/com.mergelio.mergelio.png" alt="Mergelio" width="120" />

# Mergelio

**A free, cross-platform visual Git client for the desktop.**

[Download](https://github.com/senseyman/mergelio/releases/latest)

Created and maintained by **Serhii Kotenko** ([@senseyman](https://github.com/senseyman)).


[![License: BSD-3-Clause](https://img.shields.io/badge/license-BSD--3--Clause-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Windows%20%7C%20Linux-lightgrey.svg)](#installation)
[![Flutter](https://img.shields.io/badge/Flutter-3.47.5-02569B.svg?logo=flutter)](https://flutter.dev)
[![Dart SDK](https://img.shields.io/badge/Dart%20SDK-3.13.x-0175C2.svg?logo=dart)](https://dart.dev)
[![Tests](https://img.shields.io/badge/tests-4959%20passing-brightgreen.svg)](#testing)

<img src=".github/screenshots/mergelio-demo.gif" alt="Mergelio in action: browsing history, editing a file, reviewing the diff and committing" width="900" />

</div>

---

## Contents

- [Why Mergelio](#why-mergelio)
- [Screenshots](#screenshots)
- [Features](#features)
- [Keyboard shortcuts](#keyboard-shortcuts)
- [Installation](#installation)
- [Building from source](#building-from-source)
- [Make targets](#make-targets)
- [Testing](#testing)
- [Localization](#localization)
- [Privacy](#privacy)
- [Contributing](#contributing)
- [Releasing](RELEASING.md)
- [License](#license)

## Why Mergelio

Most desktop Git clients are either paid, closed-source, or hide what they are
about to do to your repository. Mergelio takes the opposite position:

- **Free and open source** — BSD-3-Clause, no account, no licence server.
- **Your `git`, not a reimplementation** — every operation shells out to the
  `git` binary already on your machine, so behaviour matches your terminal and
  your config (hooks, `includeIf`, credential helpers, aliases).
- **Destructive operations are explicit** — confirmation gates, an auto-stash
  before `reset --hard`, reflog-backed undo, and a crash-safe journal that
  reports interrupted operations on the next launch.
- **Native desktop, not a web app in a shell** — one compiled binary per
  platform, no bundled browser runtime.

## Screenshots

<div align="center">

<img src=".github/screenshots/mergelio-view.png" alt="Commit graph with the branch sidebar and commit details panel" width="900" />

*Commit graph, with branches, remotes, tags, stashes and worktrees in the
sidebar, and the selected commit's message, metadata and changed files on the
right.*

<br />

<img src=".github/screenshots/mergelio-diff-view.png" alt="Split diff of a file inside a commit" width="900" />

*Side-by-side diff with syntax highlighting, inline/split toggle, and per-hunk
actions.*

<br />

<img src=".github/screenshots/mergelio-file-edit.png" alt="Project file browser, editor tabs and the built-in terminal" width="900" />

*Project file browser with tabbed editing and the built-in terminal, so a quick
change never needs a second window.*

</div>

## Features

### Repositories & workspace

- Open, clone and create repositories, with progress and a recents list.
  The **+** beside the tabs has **Open recent ▸** to reopen one without going
  back to the welcome screen.
- **Clone options**: shallow (`--depth N`), blobless partial clone
  (`--filter=blob:none`), a chosen branch with or without `--single-branch`,
  and submodules on or off. A shallow repository shows a **Shallow** pill in
  the sidebar; click it to fetch the full history.
- Multiple repositories open as tabs — drag to reorder, close-others, and
  restore on the next launch.
- **Repository groups** to scope tabs into named sets (e.g. `Work` / `OSS`),
  with three switcher styles (dropdown, pills, side rail); create, rename and
  delete groups from any of them.
- **Dashboard** over the active group: one row per repository with its branch,
  ahead/behind, changed and untracked counts, stashes, last fetch, any merge or
  rebase in progress, and branches whose upstream is missing or gone. **Fetch
  all** runs a few repositories at a time and can be cancelled; **Pull
  fast-forwardable** only fast-forwards clean branches that are just behind,
  and lists the rest with the reason they were skipped. Nothing is merged or
  committed.
- **Profiles** — separate identities, SSH keys and per-profile workspaces.
  SSH keys are generated through the system `ssh-keygen`, so key material stays
  with the OS tooling.
- **Repository git settings** (Preferences → Repository) — identity,
  `pull.rebase`, `push.autoSetupRemote`, `fetch.prune`, `core.autocrlf`,
  `commit.gpgsign` and `rerere.enabled`, each with the value git uses and where
  it comes from (system, global, this repository). Changes go to the
  repository's own config unless you pick Global. Notes say where Mergelio
  overrides a setting itself, such as an active profile's identity.
- Submodules: add, update, sync, deinit and remove.

### Worktrees

- Every linked worktree of the repository is listed in the sidebar — with its
  branch (or short HEAD when detached), lock state, and prunable status.
- Create a worktree on a new branch, an existing branch, or a detached head —
  and open it as its own tab.
- Move, lock, unlock and remove worktrees; removing one with uncommitted
  changes asks before forcing, and pruning shows exactly which stale entries
  would be dropped.
- Branches already checked out in another worktree are badged in the branch
  list, and switching to one offers to jump to that worktree instead of failing
  with git's error.

### Commit graph & history

- Lane-based commit graph with configurable columns, ref pills and full
  keyboard navigation.
- Commit details with per-file stats, and a diff for any commit.
- **Signature verification** (GPG and SSH): the selected commit and its tags
  are verified on demand and labelled verified, untrusted key, expired,
  revoked, bad or cannot verify — in words, not only colour. Expand a badge for
  the signer, key and fingerprint, and for why a signature stops short of
  verified (no `gpg.ssh.allowedSignersFile`, a key missing from it, a missing
  public key, or gpg / ssh-keygen not found). **Check signatures…** in the
  command palette lists every commit since a base ref (the upstream by default)
  without a verified signature.
- **Signed tags**: the create-tag dialog signs a tag with the repository's
  signing setup (on by default when `tag.gpgSign`, or else `commit.gpgsign`, is
  set) or a key you name. Commit details show each annotated tag's tagger, date
  and message beside its signature, and undoing a tag delete brings back the
  original tag, message and signature intact.
- **Tags in the sidebar**: click a tag to select its commit in the graph (the
  tag stays highlighted while that commit is selected), double-click to check it
  out as a detached HEAD.
- **Tag menu**: right-click a tag in the sidebar to check it out as a detached
  HEAD (even when a branch has the same name), create a branch at it without
  switching, or rename it. A rename either fully happens or changes nothing, and
  it undoes. An annotated tag keeps its message and tagger, and a signed tag
  keeps its signature.
- **Notes**: add, edit or remove a commit's git note from the graph's context
  menu; commit details show it with edit and remove at hand, and both changes
  undo. Notes follow `core.notesRef`. No ordinary push or fetch carries them,
  so they are shared on purpose: **Push notes** / **Fetch notes** in a
  remote's menu or the command palette, or **Also push notes** in the Push
  dialog (sent only once the branch push succeeded). The Fetch button's menu
  fetches notes per remote, and **Fetch notes with every fetch** (there or in
  Preferences, off by default) makes every Fetch in a repository bring them
  too, auto-fetch included (not Pull, nor the dashboard's Fetch all). All of
  them merge the
  remote's notes with yours (`git notes merge -s union`), so two people can
  share notes; where both noted the same commit, both texts are kept.
- **File history** and per-line **blame** for any changed file. Blame's options
  menu ignores whitespace (`-w`) and follows moved lines within the file (`-M`)
  or from other files (`-C`). Commits listed in `blame.ignoreRevsFile`, or in a
  `.git-blame-ignore-revs` at the repository root, are skipped by default, with
  a toggle to see them again. A missing file, or one git would reject (an
  abbreviated sha, say), is left out and named in the menu rather than breaking
  blame.
- **Repository insights** (command palette → **Repository insights…**):
  commit, contributor, line and file totals; commit activity per week, month or
  year; contributors ranked by commits; and the most-changed files — for all
  of history or the last 30 / 90 days / 12 months. Click a contributor to see
  only their work. Merge commits are not counted, dates are author dates, and
  names follow `.mailmap`. The newest 20,000 commits are read once per HEAD and
  counted off the UI thread.
- **Restore a file from any commit**: a commit's file list offers the file as
  that commit left it or as it was just before; File history offers any row's
  version. Only the working tree changes — nothing is staged — and one undo puts
  back the previous content. A commit where the path is not a file is refused
  rather than deleting your copy.
- **Line history** (`git log -L`): pick a line or a run of lines — in blame, or
  in any diff — and see every commit that changed just those lines, each with
  what it did to them. Follows the lines back through renames.
- Global search with filters, plus in-graph match highlighting.
- Content search (pickaxe): find the commits that added or removed a string, literally or by regular expression.
- Author and date filters searched across the whole history, not just the commits loaded so far: the author matches name or email, the date range uses the date the graph shows, and matches in older history can be loaded straight from the search bar.
- **Command palette** (`⌘K` / `Ctrl+K`) with fuzzy matching and fly-to.

### Working with changes

- Stage and unstage by **file, hunk, line or a run of lines**, including partial
  patches. Drag down the diff's gutter (or shift-click) to pick out a run, then
  stage or discard exactly those lines from the right-click menu — or ask for
  their line history.
- Pick several files in the Changes panel — `⌘`-click (`Ctrl` elsewhere) to
  add one, shift-click for a run — then stage, unstage, stash or discard them
  together from the selection bar, a selected row's checkbox, or its
  right-click menu. Discarding a selection is one undo step.
- Changes made outside the app — another editor, a terminal — show up on
  their own, including in a working-tree diff left open. Switching back to a repository's tab, or back to the app,
  re-reads it; `⌘R` or the refresh button in the Changes panel does so on
  demand.
- In tree view a folder row has its own checkbox and right-click entry that
  stage or unstage every file under it, collapsed or not.
- Right-click an untracked file and choose **Ignore…** to ignore that file,
  every file with its extension, or its folder — written to the root
  `.gitignore`, the nearest nested one, or `.git/info/exclude`. The dialog
  shows the exact line first; the rule is only ever appended, and it is one
  undo step.
- **Apply patch…** from the command palette takes a `.patch`/`.diff` or a
  `git format-patch` mailbox, lists the files it touches (and a mailbox's
  messages), and dry-runs it first. Apply it to the working tree, or apply and
  stage — either is one undo step. A patch that no longer fits is offered as a
  3-way merge, which may leave conflicts to resolve. Nothing is committed: a
  mailbox's messages and authors are not applied.
- Side-by-side or unified diffs with word-level intra-line highlighting and
  syntax colouring. Long lines scroll sideways instead of being cut off, and in
  split view each column scrolls on its own — a new file's empty left half no
  longer crowds out the additions.
- **Image and binary diffs.** A changed PNG, JPEG, GIF, WebP or BMP is shown
  both ways at one scale: side by side, swipe, onion skin, or difference. A
  summary line gives the dimension and byte-size changes. Other binaries get a
  hex view of their opening bytes with the changed bytes marked. Files over
  32 MiB show their size only and are never loaded. SVG keeps its text diff.
- **Diff options** in the diff header: 3, 5 or 10 lines of context, or the
  **whole file**; and whitespace shown, changes in whitespace ignored, or all
  whitespace ignored. Both choices are remembered, and blame starts out ignoring
  whitespace when the diff does. While whitespace is hidden, hunk and line staging step
  aside — those hunks no longer match the index — and a file that changed only
  in whitespace says so.
- Select and copy diff text — line numbers, change markers, hunk headers and the
  hunk buttons are left out, so you copy source and nothing else, with each line
  on its own line. In split view each column selects on its own, so a copy is
  never the two sides interleaved. Right-click anywhere for **Select all**.
- Edit uncommitted files in place from the diff sheet, syntax-highlighted like
  the diff. Saving writes the working tree, leaves the change unstaged, and is
  undoable. Unsaved text is kept while you look at other files, switch
  repositories or go to Files mode, and comes back with its file.
- Commit, amend, sign (`-S`) and sign off (`--signoff`).
- **Commit composer.** An empty message starts from the repository's
  template — one saved in Mergelio, else git's `commit.template`, else a
  `.gitmessage` at the root (which the git CLI only uses when
  `commit.template` points at it) — with comment lines stripped, and a message
  left exactly as the template offered is refused, as git does. An optional
  **Conventional Commits** mode adds type, scope and breaking-change pickers.
  A live meter counts the subject against a per-repository limit (50, 72 or
  100), and **Wrap description** rewraps prose to 72 columns while leaving
  lists, quotes, code and trailers alone. **Trailers** adds co-authors and
  `Refs` / `Fixes` issue references, completed from the forge's open issues
  when one is set up. Messages recently committed from Mergelio can be
  recalled, and an unfinished
  message is kept per branch, so it survives a branch switch or a restart.
- **Git hooks.** When a hook refuses a commit, a reword, a merge or a
  cherry-pick/revert continue, Mergelio names the hook and shows what it
  printed; the commit message you typed is kept. **Skip hooks** sends the next
  commit with `--no-verify`, stays visible while armed, and lasts for that one
  commit. **Git hooks…** in the command palette lists the hooks git runs
  (following `core.hooksPath`, and flagging husky, lefthook and pre-commit
  installs), enables or disables each by its execute bit, edits it, or installs
  one from git's sample.
- Discard by **hunk, file, or the whole working tree** behind a confirmation
  gate, and undoable afterwards. Discarding everything reverts tracked files
  only; deleting untracked files is a separate opt-in on the prompt.

### Project files

- **Files mode** — switch a repository tab from the commit graph to a project
  browser and back; the choice is remembered per tab.
- A lazy directory tree: a folder is read the first time it is opened, so a
  repository with a huge `node_modules` costs nothing until you look inside it.
- Git context on every row — modified and untracked badges, dimmed ignored
  entries, and a hide-ignored toggle.
- **Editor tabs** with the same editor the diff sheet uses: syntax colouring,
  `⌘S` / `Ctrl+S` saving, a line-number gutter, and `⌘F` / `Ctrl+F` find and
  replace with a match count and a case toggle. Open files are restored on the
  next launch; unsaved text never is.
- Unsaved editors are asked about once — when leaving Files mode, closing the
  repository tab (or closing the others), or quitting. Unsaved edits from the
  diff sheet are asked about when their repository closes or the app quits.
- Right-click a row for new file, new folder, rename, delete, stage, unstage,
  discard, file history, and reveal in the system file manager. Every path is
  checked against the opened repository before disk is touched.
- An open file follows what happens on disk: renamed, its tab moves with it;
  deleted, the tab says so and saving is refused.

### Branching & remotes

- Branches: create, checkout, rename, delete, set upstream — organised into
  folders from `/`-separated names.
- **Hide or solo branches in the graph** from a branch's context menu, local
  or remote: a hidden branch's own commits drop out of the graph unless it is
  checked out, and soloed
  branches show only themselves and their ancestry. The choice is kept per
  repository across restarts, and a bar above the graph says what is narrowed
  with **Show all** to undo it.
- **Filter branches** from the search icon in the Branches header: the box
  opens in the header itself, every word you type must appear in the name,
  case ignored, and folders holding a match open while you filter. Esc clears
  and closes it.
- **Conflict prediction** (git 2.40 or later): a local branch that would
  conflict if merged into the current one carries a small merge icon, its
  tooltip naming the files (up to 50 branches, in the order git lists them;
  a branch past that shows nothing). When your branch has diverged from its
  upstream and pull merges — Mergelio's strategy is Merge and git's own
  `pull.rebase` / `branch.<name>.rebase` don't say rebase — the Pull button
  warns before you pull. A pull request
  review says whether its head merges cleanly into the target. All worked out
  with `git merge-tree`, without touching the working tree or the index.
- **Clean up branches** from the Branches section's `⋯` menu or the palette:
  local branches merged into the trunk, untouched for 90 days, or whose
  upstream is gone, ticked and deleted in one undoable step. **Select merged**
  picks only the merged ones, so nothing unmerged goes; a branch checked out in a
  worktree is listed but cannot be picked.
- Delete a branch on the remote from its remote-tracking row, or take a
  tracking branch away here and on the remote in one confirmed step.
- Fetch, pull (merge or rebase strategy), and push with **force-with-lease**.
  Fetching runs in its own lane, so a fetch — including an auto-fetch tick —
  never blocks a commit, a branch create or a push.
- The running operation is named in the status bar with a **cancel** button, so
  a fetch or push against a remote that stopped answering can be abandoned
  instead of waited out. Network commands also carry SSH connect and keepalive
  timeouts, so a dead host fails in seconds rather than minutes — whatever
  `GIT_SSH_COMMAND` or `core.sshCommand` you already set is kept.
- Merge from the branch menu, the merge dialog or by drag-and-drop, with merge
  options. **Remote-tracking branches merge too** — drag one onto a branch, or
  drop a branch onto it and the merge lands on its local counterpart. Merging
  from a remote offers to fetch first, showing how long ago you last did.
- **Interactive rebase** — reorder, reword, squash, fixup and drop.
  **Autosquash** folds `fixup!` / `squash!` commits under the commit they name
  and shows the pairing; **exec** steps run a command between commits (shown in
  full and confirmed first — a failure pauses the rebase with its output) and
  **break** steps pause it for you; **stacked branches** sitting on the rebased
  commits can move with them (`update-ref`). "Prepare fixup for this commit" in
  the graph menu pre-fills a `fixup! …` message — you stage and commit it.
  **Split commit…** stops a rebase on a commit with its changes unstaged and
  its message in the composer; you commit the parts, then continue.
- Cherry-pick, revert, reset (soft / hard), and reset-to-remote.
- Cherry-pick several commits at once: ⌘-click (Ctrl-click) or Shift-click rows
  in the graph, then pick them from the bar above it or the row's menu. They
  replay oldest first whatever order you clicked them in; a conflict pauses the
  run in the Merge Tool and continuing carries on with the rest. "Without
  committing" stages every pick instead, for you to commit as one.
- Stash push, apply, pop, drop — with undo.
- Tags: create, push, delete.
- Remotes: add, edit name and URL, remove, prune — validated before they reach
  git, and undoable.

### GitHub & GitLab

- A sidebar section for the repository's remote, once it resolves to a
  supported forge: **pull requests** on GitHub, **merge requests** on GitLab —
  each row shows its author, age, branch relationship and a CI/pipeline badge.
  `github.com` and `gitlab.com` are always recognised. A **GitHub Enterprise
  Server** or **self-managed GitLab** is recognised once you add it as an
  account (below); any other remote shows no section at all.
- An issues section alongside it, and a refresh control for both.
- **Checks** in the commit details panel: the CI that ran for the selected
  commit — GitHub workflow runs, other apps' check runs and commit statuses;
  GitLab pipelines — with each job's state and duration. Click a job to read
  its log inside Mergelio, colours included. On GitLab a running job's log
  follows along as it grows; on GitHub it appears once the job finishes. Very
  long logs show their last 2 MB, with a link to the full log. Checks are read
  only once a commit stays selected, finished ones are remembered, and
  collapsing the section stops all reads except an open log's.
- With forge actions on and a token that may write, **Re-run failed** in the
  Checks header restarts the commit's failed runs, and **Re-run job** in a
  job's log restarts that one job, failed or not; the log then follows its new
  attempt. Checks posted by outside apps are restarted on those apps.
- **CI badges in the graph**: a small icon beside the commit message says
  whether CI passed, failed, is running or finished mixed. Shown for the
  commits the pull/merge request list already reads, for commits whose checks
  you have opened, and — with a token — for up to 20 branch tips on `origin`
  (your upstream and the trunk first), refreshed with the request list.
- Rows open inside Mergelio; right-click one → **Open in browser** for the
  forge's own page. A pull/merge request opens in the branch review (below).
- Click an issue row to read the issue in the centre column, in place of the
  graph: its number, title, open/closed state, author, age and labels, and
  the description rendered as Markdown. One request per issue opened, and a
  refresh control to read it again. Opening a review puts an open issue away,
  and the other way round. The issue's comments are listed under the
  description, oldest first, and the refresh control reads them again too
  (one more request).
- With forge actions on (below) and a token that may write, the issue view
  also offers **Close issue** / **Reopen issue**, **Labels…** and a comment
  box. **Labels…** reads the repository's labels (one request, more for a
  long list) and ticks the ones the issue carries; saving sends only what you
  ticked or unticked, so a label someone else added meanwhile stays on. New
  labels are made on the forge — Mergelio only picks from existing ones. The
  **+** on the Issues header opens a **New issue** form (title and
  description); with forge actions off or a read-only token it opens the
  forge's own new-issue page instead and says what would bring the form.
  Assignees and milestones are not edited here.
- **Create pull request…** (**Create merge request…** on GitLab) on a branch's
  right-click menu opens the forge's own new-request page for it, in your
  browser — no token needed, nothing is created until you submit it there.
  Offered for a branch origin has; one not pushed yet asks you to push first.
- With forge actions on and a token that may write, the same entry opens a
  form in the app instead: the target branch (the repository's default to
  start with, or any branch on origin), a title, a description and **Create
  as draft**. The title starts as the subject of the branch's one commit, or
  the branch name when it has several; the description starts from the
  repository's template as origin's default branch has it — where the forge
  reads it — (`pull_request_template.md` in `.github`, the top level or
  `docs` on GitHub; `.gitlab/merge_request_templates/Default.md` on
  GitLab), else the one commit's body. A branch origin does not have yet is
  pushed there first (**Push and create**) and set to track it; one with
  commits origin's copy lacks — counted by git, tracked or not — offers
  **Push N new commits first**, ticked. Nothing is ever force-pushed. On
  GitLab a draft is marked with `Draft:` in the title. With no branches
  fetched and no default branch known, the target can be typed. **Open in
  browser** is still one click away, and the forge's page opens as before
  when forge actions are off or the token can only read, with a note saying
  what would bring the form instead (the switch, a token, or the scope it
  lacks); if origin lacks commits you have, a toast says so and offers
  **Push**. Once created, the
  toast's
  **Review** opens the request in the branch review. A refusal — a request
  for that branch already exists, say — keeps the form open with what you
  wrote.
- Right-click a pull/merge request row → **Check out locally as pr/12**
  (**mr/12** on GitLab) fetches the request's head from origin — forks'
  requests included — into that branch and switches to it; the same entry
  reads **Update pr/12** once you are on it. It only ever moves the branch
  forward. If the request was force-pushed and your copy has commits it no
  longer has, it asks before replacing the branch, and Undo puts it back.
  No commit is ever made.
- Click a pull/merge request row to open the request in the branch review,
  without checking anything out: its head and its target branch's tip are
  fetched from origin as objects only — no local branch or remote-tracking
  ref moves — and read the way the forge shows them, since the branch point. Above the commits and files it shows the
  request's state, title and branches, the CI jobs the forge reports for the
  commit on screen, and the description rendered as Markdown, with a note
  when the request has been pushed to or retargeted since you opened it.
  A third collapsible section, **Conversation**, follows the description:
  the comments, each submitted review with its verdict (approved, changes
  requested, commented or dismissed), and the inline review threads with
  their file and line (or range), the quoted lines of code and an
  "Outdated" marker on GitHub, a "Resolved" marker on GitLab, and the
  replies, oldest first. The section header counts every comment, replies
  included. Its summary line names who approved and who asked for changes;
  GitLab has approvals only, no "changes requested", and shows who approves
  now. GitLab's system entries, such as pushes and label changes, are left
  out. It is read once per opened review, so collapsing it, reopening it or
  switching tabs reuses the answer; its own refresh button reads it again,
  and a section you keep closed is never read. A discussion too long to read
  in full (more than five pages of any one list) is shown up to a date — no
  comment or reply after it — with a note to open the rest in the browser.
- With **forge actions** turned on (Preferences → Credentials, off by
  default), the Conversation section can also write: a comment box under it
  with **Comment**, **Approve** and **Request changes** (GitLab: Comment and
  Approve — its API has no "request changes"), and a **Reply** under each
  review thread. A comment and a request for changes need text; an approval
  does not, and on GitLab its text follows as a separate comment — if that
  comment is refused after the approval went through, Mergelio says so and
  keeps the text to send again as a plain comment. A verdict
  is recorded against the commit on screen; GitLab refuses an approval if
  the request has moved past it. Each write happens only when you click,
  posts as the owner of your token, and re-reads the conversation so it
  shows. Before offering anything Mergelio asks the forge once what the
  token may do: a GitHub classic token needs the `repo` scope (`public_repo`
  is enough on a public repository), a GitLab token needs `api` — a
  read-only token gets disabled buttons that name the missing scope. GitHub
  fine-grained tokens do not report their permissions, so the buttons stay
  on and a refusal says why. With forge actions off nothing about the token
  is asked.
- With forge actions on, you can also comment on lines of the request's
  diff. Hovering a line shows a **+** in its line numbers; press it (or
  anywhere on the numbers) to pick the line, drag or shift-click to pick a
  run of lines in one hunk, or right-click a line and choose **Comment on
  this line**. When a request's lines cannot take comments — forge actions
  off, a token that can only read, or the tip-to-tip view — a line above
  its files says why. Comments stay pending — on screen under their lines, editable
  and deletable, kept until Mergelio quits but never written to disk — until
  **Submit review…** in the bar above the review sends them all as one
  review, with an optional summary and Comment, Approve or Request changes.
  A comment you are still writing is kept the same way, through scrolling,
  closing the review or switching to two dots; Mergelio asks before
  starting another one over it or submitting without it.
  Line comments are offered only in the three-dot view, the one that matches
  the request's own diff. Before sending, Mergelio checks that the forge
  still shows the diff you commented on — the same head, forked from the
  target at the same commit — and sends nothing if it does not. On GitHub
  the review and its comments then land together or not at all. On GitLab
  the comments are written as drafts and published together; if any step
  fails the drafts are removed again, and an approval that went through
  first is reported as standing. Because publishing on GitLab sends every
  draft you have on the request, Mergelio refuses while drafts you wrote on
  GitLab itself are waiting there. Comments written on an older version of
  the request (new commits pushed since) can no longer be sent and can only
  be discarded. Existing line threads stay in the Conversation section.
- With forge actions on, the request's heading also offers **Merge…** and
  **Close** on an open request, **Close** on a draft and **Reopen** on a
  closed one. Merge always asks first — whatever the destructive-action
  setting says — and offers only the methods the repository allows: merge
  commit, squash or rebase on GitHub; merge or squash on GitLab, where
  rebasing is the project's own setting. The forge makes the merge, not
  Mergelio, which commits nothing locally; fetch afterwards to see it. The
  merge is sent for the commit you reviewed, so the forge refuses it if the
  request was pushed to since, and Merge is disabled once the review shows
  that. Close and reopen need no confirmation; both can be reversed.
- When a CI job failed, the CI section's header gets a **Re-run failed**
  button: on GitHub it re-runs the failed jobs of each GitHub Actions run on
  the reviewed commit, on GitLab it retries the newest failed pipeline of
  each ref, reading up to five pages of runs. A cancelled run is left alone
  — someone stopped it on purpose — and so is a GitHub run waiting for
  approval ("action required"); checks reported by an outside service cannot
  be restarted from here either, so the button can answer that there was
  nothing it could re-run. Runs the forge refuses to restart, such as ones
  too old, are skipped and counted in the message.
- Preferences → Credentials lists your **forge accounts**, as many as you
  need: **Add account…** asks for GitHub or GitLab, then either the public
  service or a self-hosted server's address (`https://` only — over plain
  http the token would travel unencrypted; a server under a sub-path such as
  `https://example.com/gitlab` is not supported yet), then a **personal
  access token**, which is checked against that server before it is kept.
  One account per host: adding a host again on another port replaces the
  old entry and forgets its token — and if that token cannot be forgotten,
  nothing changes. A self-hosted server can be removed again, which also
  forgets its token; if the credential helper will not let it, Mergelio
  says so and asks before removing the server anyway. Mergelio stores no token itself: it
  hands the token to `git credential`, so where it ends up is whatever
  `credential.helper` you have configured. That is the OS keychain on macOS,
  and on Windows or Linux only if you set up a helper that uses one — the
  common Linux choices are `store`, which writes plaintext to
  `~/.git-credentials`, and `cache`, which keeps it in memory only. Either
  way the token is never logged and never appears in an error message.
  Without a token the section still works, just against the forge's lower
  unauthenticated rate limit — on github.com that is 60 requests an hour, and
  opening one repository costs about 23 of them. A request's conversation
  costs about 3 more (2 on GitLab), and up to 15 for a very long discussion;
  an issue's comments cost 1, up to 5. A self-hosted server applies its own
  limits.
- **Desktop notifications** (Preferences → Notifications), all off by
  default: a long fetch, pull, push or clone finishing, a CI run passing or
  failing, and a pull/merge request being opened, merged or closed. They only
  appear while Mergelio is not the focused window — when you are looking,
  the app already shows it. CI and request notifications cover every open
  request in the repository plus the current branch. Each repository can
  override the global switches under Preferences → Repository. Clicking a
  notification brings up that repository's tab and, for a request, opens it
  in the review.
- Nothing is written to the forge unless you turn on forge actions, and
  then only what you click: creating a request or an issue, comments,
  replies, reviews, merging, closing or reopening a request or an issue,
  editing an issue's labels, and re-running failed CI.
  Otherwise the only writes are local — the branch a checkout creates, a
  push you asked for — and your token in the credential helper.

### Merge tool

- Three-zone conflict resolution (ours / result / theirs) with word-level diff
  and gated completion — you cannot resolve a merge with conflicts left behind.
- A binary conflict previews both versions — images and hex, as in the diff
  sheet — above the keep-mine / keep-theirs / delete choice.
- Resolving only stages the result. Nothing is committed behind your back: you
  review the staged files, then commit the merge yourself or continue the paused
  rebase / cherry-pick / revert from the working-tree panel.
- **Open in merge tool** hands a conflicted file to git's `merge.tool` (or
  `merge.guitool`). git stages the file when the tool reports success, and it
  leaves the session; that is as far as it goes, so committing or continuing
  is still yours. A file one side deleted is settled in Mergelio instead,
  since git would stop to ask whether to keep it.

### External tools

- **Open in editor** from the working tree, commit details, diff sheet and
  Files browser. Preferences → General → *Open files with* picks the
  system default app, VS Code, IntelliJ IDEA, or a command of your own with
  `{file}` and `{line}` filled in. From the unstaged side of the diff sheet it
  opens at the first change.
- **Open in diff tool** runs `git difftool` with your `diff.tool` /
  `diff.guitool` (falling back to `merge.tool`) on the side or commit shown.
  Up to four can be open at once.
- Tools in `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` and VS Code's
  bundled `code` are found even when Mergelio is started from Finder or the
  Dock. Terminal-only tools such as `vimdiff` are refused with a hint, since
  there is no terminal for them to draw in.

### Local AI (Ollama)

- Connects to an [Ollama](https://ollama.com) server you already run
  (Preferences → AI), off by default. Mergelio checks that the server
  answers, lists the models already downloaded on it, and remembers the one
  you choose; it does not download models itself. The address defaults to
  `http://localhost:11434`. Ollama on this machine is always reached
  directly; a server elsewhere follows the proxy setting.
- **Commit messages written by the model**: an AI button by the composer's
  summary drafts the message from what the commit will hold — the staged
  changes, an amend, a merge or a squash merge — in Conventional Commits form
  when the composer uses it. Reword rows in the interactive rebase editor
  have the same button. A rebase that squashes commits can have the model
  write each squashed commit's message once it is done; cancel it to write
  your own or keep git's. **Edit message…** on a commit has the same button.
  Mergelio only writes the text: you commit.
- **Conflict merges suggested by the model**: in the merge tool each
  conflict has an AI button, and "Suggest all with AI" covers every conflict
  still open in the file. The model sees the common base, both sides, the
  code around the conflict and both commits' subjects; a conflict where each
  side changed different lines is merged line by line without it. The
  suggestion opens in the conflict's editor and nothing is resolved until you
  use it; resolving still stops at staged.

### Safety net

- `reset --hard` **auto-stashes** uncommitted work first; undo restores it.
- Reflog-backed **undo/redo** within a session — commit, merge and rebase are
  all undoable.
- A durable per-repository **operation journal**: every mutating operation is
  written to disk *before* it runs, and interrupted operations are surfaced on
  the next launch.

### Terminal

- A dockable, real system-shell terminal (`flutter_pty` + `xterm`) rooted in
  the active repository. The repository view refreshes after each command.

### Appearance & accessibility

- Dark and light themes, with optional system-theme sync.
- Customisable accent and branch-colour palettes, a free-form hex picker, saved
  themes, and theme export/import.
- WCAG 2.1 AA contrast in both themes (3:1 for UI colours), enforced by a test.
- Semantics labels, visible keyboard focus, and 100–200% UI zoom.
- Resizable, persisted panels.

## Keyboard shortcuts

`⌘` on macOS, `Ctrl` on Windows and Linux.

| Shortcut | Action |
| --- | --- |
| `⌘K` / `⇧⌘P` | Command palette |
| `⌘F` | Search |
| `⌘B` | Create branch |
| `⌘R` | Refresh the repository (also in the palette and the Changes panel) |
| `⇧⌘D` | Toggle the multi-repository dashboard |
| `⌘⏎` | Commit, from the commit message box |
| `` ⌘` `` | Toggle terminal |
| `⌘\` | Toggle the left panel |
| `⌘,` | Preferences |
| `⌘Z` / `⇧⌘Z` | Undo / redo |
| `⌘S` | Save the file open in the editor |
| `⌘F` | Find and replace, with an editor focused |
| `⌘+` / `⌘-` / `⌘0` | Zoom in / out / reset |
| `⌥↑` / `⌥↓` | Previous / next conflict in the merge tool (`Alt` elsewhere) |
| `N` | Next unresolved file in the merge tool |
| `Esc` | Dismiss the top notification |

The full list lives in **Preferences → Shortcuts**.

## Installation

### Homebrew (macOS)

On an Apple silicon Mac with macOS 12 or later:

```bash
brew install --cask senseyman/tap/mergelio
```

Use the full name for that first install: it adds the tap and tells Homebrew to
trust this one cask. After that the short name is enough:

```bash
brew upgrade --cask mergelio      # update
brew uninstall --cask mergelio    # remove; --zap also deletes its data
```

If you already installed Mergelio from the DMG, add `--adopt` to the install
command and Homebrew takes over the copy in Applications.

If `--adopt` or an upgrade stops with `Operation not permitted`, macOS is
keeping your terminal from changing installed apps. Turn the terminal on in
**System Settings → Privacy & Security → App Management**, restart it, and run
the command again.

### Downloads

Builds for every platform are attached to each entry on the
[Releases page](https://github.com/senseyman/mergelio/releases). Once installed, the
app can tell you about new releases if you let it — see
[Staying up to date](#staying-up-to-date).

| Platform | File | Install |
| --- | --- | --- |
| macOS (Apple silicon) | `Mergelio-<version>-macos-arm64.dmg` | Open it and drag Mergelio to Applications, or [use Homebrew](#homebrew-macos) |
| Windows (x64, Arm) | — | Coming later — see below |
| Debian, Ubuntu (x64) | `mergelio_<version>_amd64.deb` | `sudo apt install ./mergelio_<version>_amd64.deb` |
| Debian, Ubuntu (Arm) | `mergelio_<version>_arm64.deb` | `sudo apt install ./mergelio_<version>_arm64.deb` |
| Fedora (x64) | `mergelio-<version>-1.fc41.x86_64.rpm` | `sudo dnf install ./mergelio-<version>-1.fc41.x86_64.rpm` |
| Fedora (Arm) | `mergelio-<version>-1.fc41.aarch64.rpm` | `sudo dnf install ./mergelio-<version>-1.fc41.aarch64.rpm` |

Both Linux packages put the app in `/opt/mergelio`, link `/usr/bin/mergelio`
onto your `PATH`, and register a launcher entry with its icon. Remove them with
`sudo apt remove mergelio` or `sudo dnf remove mergelio`.

**Windows builds will be published again later.** The Windows installer is
being replaced with a new one, and until it ships no Windows download is
attached to any release. Mergelio itself still runs on Windows: to use it now,
[build it from source](#building-from-source). A Windows install you already
have keeps working; it will show new releases but cannot install them until the
new installer is out.

### Staying up to date

Mergelio asks once, on first launch, whether it may check GitHub for new
releases; until you answer, it makes no network requests of its own. With
checking on it looks once a day and shows a strip above the status bar when a
release is out. On macOS it can download and install the update itself — the
download is checked against a signed manifest and against Gatekeeper before
anything is replaced. Windows builds are not published for now, so on Windows
the strip links the release notes instead of installing anything. An install never interrupts a
running Git operation.

A Homebrew install can be updated either way, from the app or with
`brew upgrade`. Homebrew reads the version of the installed app, so it does not
download a release the app has already put in place.

Linux packages are updated through your package manager, not by the app: `.deb`
and `.rpm` files belong to dpkg and rpm, and rewriting them from inside the app
would leave the package database describing an install that no longer exists.
There Mergelio tells you a release is out and links to it.

You can change your mind at any time in **Preferences → Updates**.

After an update, the first launch opens a **What's new** tab with the notes for
every version since the one you last ran. It shows once per version; reopen it
from the command palette.

### Working behind a proxy

Git reaches your remotes through its own proxy settings. Mergelio's own
requests — pull requests, issues, token checks, update checks and downloads —
follow **Preferences → Network**:

- **Same as git** (the default) uses `http.proxy` from git's global config,
  else its system config (set but empty means no proxy), then the
  `HTTPS_PROXY`, `http_proxy` and `ALL_PROXY` environment variables, skipping
  hosts listed in `NO_PROXY`. A proxy set in one repository's own config, or
  for one URL (`http.<url>.proxy`), is not used for Mergelio's requests.
  Mergelio opened from Finder or the Dock on macOS does not see variables
  exported in a shell profile, so `git config --global http.proxy …` is the
  setting that covers every launch.
- **Manual** sends every request through the URL you type, `NO_PROXY` hosts
  included.
- **No proxy** connects directly.

The tab shows the proxy in use and which setting chose it. Mergelio's own
requests can use only plain-http proxies: a SOCKS or `https://` proxy is
reported there, and those requests then connect directly. A user name and
password in the proxy URL are sent only when there are both, with no `;` in
either and no `:` in the user name; otherwise the tab says they are not sent.

With Manual or No proxy, **Use this setting for git commands too** applies the
same choice to git — fetch, pull, push, clone, and LFS downloads — in place of
git's own proxy settings. It needs git 2.31 or later. A proxy git has
configured for one specific URL still wins, and remotes reached over ssh are
not affected; the tab names the open repository's ssh remotes, including https
remotes that a `url.<base>.insteadOf` rule rewrites to ssh.

### Runtime requirement

Mergelio drives the `git` binary on your `PATH` — install
[Git](https://git-scm.com/downloads) if you do not have it already. Verify with:

```bash
git --version
```

On Windows, repositories inside a WSL2 distribution are supported.

### Verifying a download

Every release ships a `SHA256SUMS.txt` and a detached OpenPGP signature for it,
`SHA256SUMS.txt.asc`. That one signature covers every download in the
release. The update manifest the app reads, `appcast.json`, is added later
with its own Ed25519 signature, which the app checks before trusting it.

```bash
# once — fetch the signing key
gpg --keyserver keys.openpgp.org --recv-keys 817229DD049EDD81D4D8FB2B080226BF36A5B807

# in the directory holding the downloads
gpg --verify SHA256SUMS.txt.asc SHA256SUMS.txt
sha256sum --check --ignore-missing SHA256SUMS.txt
```

The Fedora package carries the same signature in its header, so `rpm` can check
it directly once the key is known to it:

```bash
gpg --export --armor 817229DD049EDD81D4D8FB2B080226BF36A5B807 > mergelio.asc
sudo rpm --import mergelio.asc
rpm --checksig mergelio-*.rpm          # digests signatures OK
```

There is no equivalent for the `.deb`: `dpkg` does not check signatures inside a
package, only `apt` checks the repository it came from. For Debian and Ubuntu the
checksum file above is the verification.

## Building from source

### Prerequisites

- **Flutter 3.47.5** on the `stable` channel (Dart SDK 3.13.4) — see
  [Toolchain version](#toolchain-version) below; this one is pinned, not a floor
- **Desktop toolchain** for your host: Xcode (macOS), Visual Studio with the
  *Desktop development with C++* workload (Windows), or
  `clang cmake ninja-build pkg-config libgtk-3-dev libnotify-dev` (Linux)
- **Git** on your `PATH`

Check your setup with `make doctor`.

### Toolchain version

The Flutter release is pinned in [`.fvmrc`](.fvmrc) and `pubspec.yaml` declares
`sdk: '>=3.13.4 <3.14.0'`. Both bounds are intentional.

The codegen chain and the SDK move together: `analyzer` has to understand the
language version the SDK emits. An `analyzer` older than the SDK is handed
syntax it cannot serialise, and code generation dies with an unhelpful stack
trace rather than a clear message:

```
Exception: Missing implementation of visitDotShorthandPropertyAccess
```

The SDK bound in `pubspec.yaml` turns that into a `pub get` error instead. Raise
it only together with `freezed`, `source_gen`, `json_serializable`, `drift_dev`
and `build_runner` — each caps `analyzer` in its own way, and a set that does
not agree resolves to the oldest common answer without complaining.

With [fvm](https://fvm.app) the pin is picked up automatically:

```bash
fvm install    # reads .fvmrc
fvm use
fvm flutter --version
```

Without fvm, match it by hand:

```bash
flutter --version          # expect 3.47.5 / Dart 3.13.4
```

The build scripts print a warning when the running Flutter differs from the pin.

### Build and run

```bash
git clone git@github.com:senseyman/mergelio.git
cd mergelio

make deps    # flutter pub get
make gen     # code generation (freezed / json_serializable / drift)
make run     # debug build on the host platform
```

Release build for the host platform:

```bash
make build
```

Or target one explicitly: `make build-macos`, `make build-windows`,
`make build-linux`.

Each of those targets just calls a script, which you can run directly instead —
the better route on Windows, where `make` is usually absent:

```bash
./scripts/build-macos-app.sh             # .app + zip in dist/
./scripts/build-linux-tarball.sh         # bundle + tar.gz in dist/
./scripts/build-linux-deb.sh             # .deb installer in dist/
./scripts/build-linux-rpm.sh             # .rpm installer in dist/
.\scripts\build-windows-installer.ps1    # exe + zip + setup.exe in dist/
```

Each script fetches dependencies, runs code generation, builds, and archives the
result under a versioned name. They read `APP_NAME` and `DIST_DIR` from `.env`,
and take an explicit version as the first argument. Switches:

| Switch | Effect |
| --- | --- |
| `CLEAN=1` | `flutter clean` before building |
| `SKIP_GEN=1` | skip code generation, when the generated files are already there |
| `SKIP_PACKAGE=1` | build only, produce no archive |

In PowerShell, set them as `$env:CLEAN = 1` before the call.

None of this needs a signing certificate. Local builds are unsigned on Windows
and Linux, and ad-hoc signed on macOS — enough to run on the machine that built
them.

> **macOS note** — the debug build fails with `window_manager` under Swift
> Package Manager. Run this once before `make build-macos-debug`:
>
> ```bash
> flutter config --no-enable-swift-package-manager
> ```

> **macOS note** — if the app aborts at launch with
>
> ```
> Library not loaded: @rpath/<something>.framework/...
> Reason: ... not valid for use in process: mapping process and
> mapped file (non-platform) have different Team IDs
> ```
>
> the bundle is signed inconsistently: its frameworks and its main binary do not
> carry the same identity, and macOS will not load them together. The framework
> named in the message is only the first one tried, not the one at fault. It
> happens when a locally built app is mixed with one from a release download.
> Rebuild with `./scripts/build-macos-app.sh`, which re-signs the whole bundle
> ad-hoc and refuses to finish if anything still does not match.

### Optional: macOS code signing

`make build-macos` produces an ad-hoc signed app that runs on the machine that
built it. Nothing further is needed to build and use Mergelio locally, on any
platform — no Apple Developer account, no certificates. Ad-hoc builds are made
without the hardened runtime: it enforces library validation, which an app with
no team identity cannot satisfy. The Developer ID build turns it back on, since
notarization requires it.

To produce a build other machines will accept, copy the template, fill in your
own Apple Developer values, and run the release pipeline:

```bash
cp .env.example .env
./scripts/build-macos-dmg.sh
```

`.env` is gitignored and stores names only: the certificate's private key and
the notarization password stay in the macOS keychain. See
[RELEASING.md](RELEASING.md) for the full list of variables.

Windows and Linux builds need no signing configuration. Windows release builds
are paused for now (see [Downloads](#downloads)); when they ran, CI signed them
through Certum SimplySign. Set `WINDOWS_SIGN_SHA1` to sign a local build the
same way — see [RELEASING.md](RELEASING.md#signing-windows).

Generated sources (`*.g.dart`, `*.freezed.dart`) are **not** committed — run
`make gen` after cloning and whenever you touch a model. `make gen-watch`
regenerates on save.

### Writing release notes

Release notes ship inside the app. Each release gets its own directory,
`release_notes/<version>/`, holding one file per language: `en.md`, plus
optionally any other shipped language code (`uk.md`, `de.md`, …). `<version>` is
the `pubspec.yaml` version without the `+build` part, e.g.
`release_notes/1.9.0/en.md`. Write Markdown without a version heading — the app
adds one. A version with no English file shows no notes; a missing translation
falls back to English.

Flutter bundles only the files directly inside a listed directory, so add the
new directory to `flutter: assets:` in `pubspec.yaml` too
(`- release_notes/1.9.0/`). `test/release_notes_bundle_test.dart` fails on a
misnamed file, a file outside a version directory, or a directory missing from
`pubspec.yaml`.

## Make targets

```
make help
```

| Target | Purpose |
| --- | --- |
| `doctor` | Flutter environment diagnostics |
| `deps` / `upgrade` | Fetch / upgrade pub dependencies |
| `gen` / `gen-watch` | Code generation (one-shot / watch) |
| `format` / `format-check` | Format sources / verify formatting |
| `analyze` | `flutter analyze` |
| `lint` | `format-check` + `analyze` |
| `fix` | Automated dart fixes, then format |
| `test` | Unit and widget tests |
| `coverage` | Tests with coverage → `coverage/lcov.info` |
| `run` | Debug build on the host platform |
| `build` | Release build for the host platform |
| `build-macos` / `build-windows` / `build-linux` | Per-platform release build |
| `build-macos-debug` | Debug build for macOS |
| `installer` / `installer-linux` / `installer-fedora` / `installer-windows` | Installer build (.deb, .rpm, setup.exe) |
| `check` | CI gate: `lint` + `test` |
| `ci` | Full pipeline: `deps` → `gen` → `check` |
| `all` | `ci`, then a release build for the host platform |
| `help` | List every target |
| `clean` / `distclean` | Remove build artifacts / also generated code |


## Testing

```bash
make test        # 4959 unit and widget tests
make coverage    # → coverage/lcov.info
make check       # what CI runs: format check + analyze + test
```

Development follows a test-first loop: a failing test for the behaviour, then
the implementation, then `make check`. Pure logic is tested directly; UI
behaviour is covered with `flutter_test` widget tests against a
`ProviderContainer`. Accessibility contrast is asserted by a test rather than
reviewed by eye.

## Localization

The interface ships in **English**, **Ukrainian**, **German**, **French**,
**Spanish**, **Italian**, **Portuguese**, **Polish**, **Chinese**, **Japanese**,
**Korean** and **Hindi**. It follows the system language by default; choose one
in **Preferences → General → Language**. Each language ships in one variant:
Portuguese is written in Brazilian Portuguese and Chinese in Simplified
characters, so a system set to Portuguese (Portugal) or Traditional Chinese
gets those.
Strings live in `lib/l10n/app_<code>.arb` with English as the template; adding
a key or a whole new language is described in
[CONTRIBUTING.md](CONTRIBUTING.md#localization). Translations other than
English were machine-assisted — corrections from native speakers are welcome.

## Privacy

Mergelio has no accounts and phones home to nothing by default.

- **No telemetry.** Mergelio collects no usage data, analytics or crash
  reports, and has no setting for them.
- **Update checks are opt-in** and asked about once, on first launch. Until you
  answer, nothing is requested. With them on, Mergelio fetches a small manifest
  from this repository's releases once a day — no account, no identifiers, and
  nothing about your repositories is sent.
- **CI and pull request notifications are opt-in.** With them on, Mergelio
  polls the configured forge in the background while its window is not
  focused, and only for open repositories that have them turned on. Nothing
  is polled while they are off, which is the default.
- **Forge actions are opt-in.** Until you turn them on, Mergelio only reads
  from GitHub and GitLab. With them on, it writes only what you send by
  clicking — a new request or issue, a comment, a reply, a review, a merge,
  closing or reopening a request or issue, an issue's labels, re-running
  failed CI — under your token's
  account, and
  asks the forge once per repository what that token is allowed to do.
- **Local AI is opt-in.** With it on, Mergelio talks only to the Ollama
  server at the address you set — by default the one on your own machine —
  and only when you ask for a message or a merge: then the changes and
  messages of that commit, or the conflicting file's versions, are sent to
  it. When the server is not this machine, the
  message dialog says where they go. Nothing is sent anywhere while it is
  off, which is the default.
- Credentials are handled by your existing git credential helper and
  `ssh-agent`; Mergelio does not store passwords or tokens itself. The one
  exception is a proxy URL typed into Preferences → Network: it is saved as
  typed, so a user name and password in it are kept in plain text in the
  settings database below. When git or
  ssh has to ask, the prompt names the repository it is for, so several asking
  at once can be told apart.
- Everything else — settings, recents, open tabs, the operation journal — stays
  in a local SQLite database in your OS application-support directory.
- Diagnostic logs are written to `logs/mergelio.log` in that same directory
  (2 MB per file, three archives kept) and never leave the machine. On macOS
  that is `~/Library/Application Support/com.mergelio.mergelio/logs/`.
  Preferences → General shows the path and reveals it in your file manager.

## Contributing

Issues and pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) has the
full guide — setup, conventions, testing and localization. The short version:

1. Fork and branch off `main`.
2. `make deps && make gen`.
3. Write a failing test first, then the implementation.
4. `make check` must be clean — formatting, `flutter analyze` and the full test
   suite.
5. Open a PR describing the behaviour change and how you verified it.

Conventions worth knowing before your first PR:

- Keep Flutter imports out of `lib/domain/` — that layer stays pure and testable.
- Extract logic from widgets into functions you can test without pumping a widget.
- Never commit generated files (`*.g.dart`, `*.freezed.dart`); they are ignored.
- Gate destructive git operations behind `confirmDestructive` and make them
  undoable where the reflog allows it.

## License

[BSD-3-Clause](LICENSE) © 2026 Serhii Kotenko ([@senseyman](https://github.com/senseyman)).
