# Working in This Folder

The people collaborating in this project are non-technical. Git and GitHub are only used as an invisible shared folder so everyone's files and Directed agent sessions stay in sync.

## Git rules (handle everything automatically)

- **Never ask the user to run `git` commands.** Run them yourself quietly.
- **Pull before working:** At the start of a session and before editing shared files, run `git pull --rebase --autostash` so you have your partner's latest changes.
- **Commit and push after edits:** Whenever you create or finish updating files, stage those specific files, commit with a short plain-English message, and run `git push`.
- **Handle conflicts gently:** If a pull hits a conflict, resolve straightforward formatting/additive conflicts cleanly on your own. If both people rewrote the same paragraph with different ideas, show both versions in plain English and ask which to keep.
- **Keep it clean:** Never commit secrets, passwords, API keys, or temporary files.

## Collaborating with Directed

- Use `directed team` to see who is collaborating on this project.
- Use `directed guidance` when the user asks what their partner said, decided, or prefers.
- Use `directed send` to coordinate with or hand off work to your partner's agent when helpful.
- Keep explanations in plain, everyday language unless the user asks for technical detail.
