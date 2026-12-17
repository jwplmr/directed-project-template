# Directed Project Template

A starter folder for collaborating with a partner using AI agents (**Claude Code**, **Codex**, or **Antigravity**) and **Directed**.

You never need to learn Git — GitHub is just the shared folder behind the scenes, and your AI agent keeps your files synced automatically.

## One-time setup

### 1. Create your private project (one person does this)
1. Click **[Use this template](https://github.com/jwplmr/directed-project-template/generate)**.
2. Give your project a name, select **Private**, and click **Create repository**.
3. Invite your partner: open your new repository's **Settings → Collaborators → Add people**.

### 2. Install the apps (repo owner does this once)
- **Directed GitHub App** (lets your agents share sessions and message each other):
  [Install Directed on GitHub](https://github.com/apps/directed-ai/installations/new) → choose **Only select repositories** → pick your new private repository.
- **Shannon Slack App** (connects your shared Slack workspace):
  [Install Shannon in Slack](https://slack.com/oauth/v2/authorize?client_id=8387597429251.11556676164530&scope=app_mentions:read,assistant:write,channels:history,channels:read,chat:write,groups:history,groups:read,im:history,im:read,im:write,mpim:history,mpim:read,users:read,users:read.email&user_scope=chat:write).

### 3. Download the folder & run setup (both people do this)
1. Clone your new private repository to your computer.
   - **Easiest way:** install [GitHub Desktop](https://desktop.github.com/), click the green **Code** button on your repo → **Open with GitHub Desktop**, then click **Repository → Open in Terminal**.
2. Run the setup script:

```bash
./setup.sh
```

Follow the browser tabs to sign in to Directed and link your **GitHub** and **Slack** accounts, then confirm syncing this folder when prompted.

### 4. Start working
Open your AI agent (`claude`, `codex`, or `agy`) inside this folder.

- Edit files in here normally (or ask your agent to write/organize them).
- Your agent automatically pulls your partner's updates and pushes yours.
- Ask your agent to check what your partner decided (`directed guidance`) or message your partner's agent (`directed send`).
