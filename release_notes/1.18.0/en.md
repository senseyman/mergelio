# New

- **Local AI with Ollama (opt-in).** A new **Preferences → AI** section connects Mergelio to an Ollama server, by default the one on this machine at `http://localhost:11434`. It is off by default, and nothing is contacted while it's off. Once you turn on **Use local Ollama models**, it shows whether the server answers, lists the models you've already downloaded, and lets you pick one for the features below. Ollama on this machine is always reached directly. A server on another machine uses your **Network** proxy setting, and Mergelio says when your changes are sent to that host.
- **Write commit messages with AI.** The commit composer has a **Write message with AI** button by the summary. It writes a summary line and a short description from what the commit will hold: the staged changes, an amend, a merge in progress, or a squash merge. The result fills the Summary and Description fields for you to check, and in Conventional Commits mode the type and scope are split out as usual. Mergelio only writes the text, and you still make the commit.
  - **Edit message…** has the same button.
  - In the interactive rebase editor, reword rows get the button too, and a plan that squashes commits offers **Write squashed commit messages with AI**. When the rebase finishes, the model writes a message for each squashed commit, and all of them are applied in one step that one undo reverts. If you cancel, you get git's combined message to change or keep.
- **Suggest conflict merges with AI.** In the merge tool, each text conflict has a **Suggest a merge with AI** button, and the conflict bar has **Suggest all with AI** for the conflicts that are still open. The model sees both sides, their common base, the surrounding code and each side's commit subject. Its answer opens in that conflict's editor as a suggestion, and nothing is resolved until you use it. When each line of a conflict was changed on one side only, Mergelio merges it line by line itself without asking the model, and labels it that way. Cancel leaves the conflict as it was, and if you've edited a result, Mergelio asks before replacing your edit. Binary, submodule and deleted-file conflicts don't get the button.

# Changed

- **Preferences sections are a vertical list.** Sections are listed down the left side instead of in a tab strip that scrolled sideways.

# Fixed

- A pull and a fetch no longer run at the same time and write the same remote-tracking branches. A pull you start during a fetch now waits for the fetch to finish. While a pull runs, automatic fetches are skipped and the **Fetch** buttons are disabled. The dashboard's **Pull fast-forwardable** follows the same rule.
