# Bitdefender SecurePass for AI Agents

Let your AI agent call APIs with the API keys and OAuth credentials you keep in Bitdefender SecurePass, without the
agent ever seeing them.

The agent asks for a request. SecurePass adds the credential, makes the call and gives the agent only the response.

## What you need

- A Mac running macOS 13.5 or later.
- Google Chrome with the Bitdefender SecurePass extension, signed in, and SecurePass for AI Agents enabled
  under Settings → Experimental features.
- The Bitdefender SecurePass for AI Agents app (see below).
- An AI app that loads plugins and runs local MCP servers: the Claude desktop app, Claude Code or the ChatGPT
  desktop app.

## Install

1. **Turn the feature on.** In the SecurePass extension, go to Settings → Experimental features and turn on
   SecurePass for AI Agents. Its page has a setup guide that can do the next steps for you.
2. **Install the app.** Download
   [Bitdefender SecurePass for AI Agents](https://download.bitdefender.com/securepass/ai-agents/Bitdefender-SecurePass-for-AI-Agents.dmg),
   open the disk image and drag the app into Applications. Open the app once and close the confirmation window.
3. **Add this plugin.**
   - In the Claude desktop app: open Plugins in the sidebar, choose Add, then Add marketplace. Enter
     `https://github.com/bitdefender/securepass-for-ai-agents` as the URL and choose Sync. Next to the plugin,
     choose Add to this computer, then Continue in the safety notice, which appears because the plugin runs a
     local server on your Mac. Wait for Claude to finish scanning the plugin.
   - In the ChatGPT desktop app: open Settings → Plugins, choose Add, then Add marketplace. Enter
     `https://github.com/bitdefender/securepass-for-ai-agents` as the source and leave the other fields as they
     are. Then, in Plugins, open Personal and choose + next to `securepass-for-ai-agents`.
   - In Claude Code:
     ```
     claude plugin marketplace add https://github.com/bitdefender/securepass-for-ai-agents
     claude plugin install securepass-for-ai-agents@bitdefender-securepass
     ```
4. **Start a new session** and ask: "Check the status of SecurePass for AI Agents."

## How to use it

Save an API key or OAuth credentials item in SecurePass, with the API host it belongs to. Then ask your agent to do
something with that service, for example "list my open pull requests on GitHub".

For each item you choose what agents may do, on the item itself or for all items at once on the SecurePass for AI
Agents page:

| Access | What happens |
| --- | --- |
| Block | Agents can't use the item. |
| Needs approval | You approve each call in a SecurePass window in Chrome, with Touch ID or your Mac password. You can let one approval cover a number of calls, a number of minutes, or both. Approvals end when the vault locks or you sign out. |
| Always allow | Agents can use the item without asking. Every use is still logged. |

Unless you change it, every item is on Needs approval and each call needs its own approval. These settings are yours
and stay on this computer: they don't follow you to another device, and on a shared item they don't affect anyone
else.

Turning SecurePass for AI Agents off under Settings → Experimental features stops all agent access at once.

## What the plugin does

This plugin contains no server code. It only tells your AI app to start the Bitdefender SecurePass for AI Agents app
you installed, which is signed and notarized by Bitdefender, and includes a skill that tells the agent how to use it.
The plugin downloads nothing.

The app gives the agent three tools:

| Tool | What it does |
| --- | --- |
| `securepass_ai_agents_get_status` | Says whether SecurePass is reachable and unlocked. |
| `securepass_ai_agents_find_saved_api_keys` | Lists the items saved for an API host: an id, name, host and type only. |
| `securepass_ai_agents_request` | Makes one API call with an item and returns the response. The agent must give a short reason, which you see in the approval window and the activity log. |

## What data goes where

- **The agent never gets your secrets.** It sees item names, hosts and types, and the API responses. Keys and tokens
  are removed from responses before they reach the agent.
- **Credentials are sent only to the hosts saved on the item**, over HTTPS only, and
  never to a site Bitdefender flags as unsafe. To know that, the extension checks the address of each call with
  Bitdefender's site safety service before any credential is used.
- **The call goes from your browser straight to the API.** The request and its response do not pass through
  Bitdefender servers.
- **Every call is recorded on this computer**, with the agent's reason, in the activity log on the SecurePass for AI
  Agents page, and shown as a notification.
- **Saved logins are never used** for API calls.

## Updates

The plugin updates through its marketplace. Automatic updates are off by default for marketplaces you add yourself;
turn them on in your AI app's plugin settings.

The app updates separately: install the newer disk image over the old one, open the app once, then quit and reopen
your AI app so its sessions use the new version. The SecurePass extension tells you when a newer app is available and
walks you through the update.

## Remove

1. Remove the plugin from your AI app's plugin settings.
2. Turn SecurePass for AI Agents off in the SecurePass extension.
3. To also remove the app's registration with Chrome, its pairing token and its log, run:
   ```
   "/Applications/Bitdefender SecurePass for AI Agents.app/Contents/MacOS/securepass-for-ai-agents" uninstall
   ```
4. Drag the app from Applications to the Trash.

## Legal & Privacy

By using Bitdefender SecurePass for AI Agents, you confirm that you are over 16 years old and you have read and agreed
to Bitdefender's
[End User License Agreement](https://www.bitdefender.com/en-us/site/view/subscription-agreement-and-terms-of-services-for-home-user-solutions)
and [Privacy Policy](https://www.bitdefender.com/en-us/site/view/legal-privacy-policy-for-home-users-solutions).
