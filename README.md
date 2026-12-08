# Launchgate plugin for ChatGPT

Build, host and manage waitlist landing pages from ChatGPT.

Tell ChatGPT what you're launching. It creates a waitlist on [Launchgate](https://launchgate.io), writes a landing page around a working email signup form, and publishes it to a live URL. Later you can ask it to change the page or tell you how many people have signed up.

```
You:     I'm launching <business_name>, an app that plans a week of dinners from what's
         in your fridge. Build me a waitlist page and publish it.
ChatGPT: Live at https://<business_name>.sites.launchgate.io …
```

## What's inside

This package uses the portable [Agent Plugins](https://agent-plugins.org) format. It also carries a [Codex-format](https://developers.openai.com/plugins/deploy/submission#codex-format) manifest for Codex. ChatGPT reads the root `plugin.json`; Codex reads `.codex-plugin/plugin.json`. The two files are not merged, so when you change the listing, test cases or version, update both.

| Path | What it is |
|---|---|
| `plugin.json` | Manifest: name, listing details, onboarding skill, review test cases |
| `mcp.json` | The Launchgate MCP server (`https://api.launchgate.io/v1/mcp`, OAuth) |
| `.codex-plugin/plugin.json` | Codex manifest: same listing, with `interface` at the root |
| `.mcp.json` | The same MCP server, in Codex format |
| `skills/get-started/` | Onboarding: explains Launchgate and what's on your account |
| `skills/build-launch-page/` | Create a waitlist, write the page, publish it |
| `skills/edit-launch-page/` | Fetch an existing page, change it, republish to the same URL |
| `skills/check-waitlist/` | Signup totals, confirmed vs unconfirmed, recent signups |
| `assets/` | Plugin icons |

The skills hold the workflow and quality rules. The MCP server provides the actions:

| Tool | Does |
|---|---|
| `list_projects`, `get_project` | Read waitlists with signup counts and the public signup endpoint |
| `create_project`, `update_project` | Create or rename a waitlist |
| `get_signup_form` | Form code (`html`, `fetch`, `react`) wired to a waitlist, plus the endpoint contract |
| `list_signups` | Recent signups, newest first |
| `publish_site` | Host a single HTML page and return its URL (create, or replace by `siteId`) |
| `list_sites`, `get_site` | Read hosted pages and their current HTML |

## Using it

You need a Launchgate account; the free plan works. The first time a tool runs, ChatGPT asks you to sign in to Launchgate and approve access. Launchgate supports Dynamic Client Registration, so ChatGPT needs no client ID.

The same MCP server works in other assistants. In Claude Code, for example:

```sh
claude mcp add --transport http launchgate https://api.launchgate.io/v1/mcp
```

## Developing the plugin

### Try it locally

1. Copy or symlink this folder somewhere under a local marketplace, for example `~/.agents/plugins/launchgate`.
2. Add it to `~/.agents/plugins/marketplace.json`:

   ```json
   {
     "name": "local",
     "plugins": [
       {
         "name": "launchgate",
         "source": { "source": "local", "path": "./launchgate" },
         "policy": { "installation": "AVAILABLE", "authentication": "ON_INSTALL" },
         "category": "Productivity"
       }
     ]
   }
   ```
3. Restart the ChatGPT desktop app and install the plugin from the Plugins Directory.

To test the MCP server on its own, use `npx @modelcontextprotocol/inspector`. Choose Streamable HTTP, enter `https://api.launchgate.io/v1/mcp`, and run the OAuth flow from the Auth panel.

### Test the skills

Try each skill with these kinds of prompt:

- **Direct:** "build me a waitlist page for X".
- **Indirect:** "I need somewhere to collect emails before launch".
- **Incomplete:** no product name. The skill should ask once.
- **Should not trigger:** a general design question.
- **Edge case:** a plan limit is reached, or two sites have similar names.

## License

MIT. See [LICENSE](LICENSE).
