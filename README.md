# Glassmail for Claude

![Glassmail](.claude-plugin/icon.png)

Your email in Claude, straight from [Glassmail](https://glassmail.app), the mail app for Mac. Ask Claude what needs a reply today, who hasn't answered you, what a long thread says, or to find last month's invoice. Claude can also ask to archive, star, snooze, label or draft, and Glassmail asks you before anything changes.

It works with every account in Glassmail: Gmail, Outlook, iCloud, Yahoo, Fastmail and any IMAP server.

## Privacy: there's no Glassmail server in between

This plugin connects Claude to the Glassmail app on your Mac and nothing else.

- **What it runs:** a 10-line shell script, [`scripts/glassmail-mcp.sh`](scripts/glassmail-mcp.sh), that starts the Glassmail app already installed on your Mac (`/Applications/Glassmail.app/Contents/MacOS/Glassmail --mcp`). That's a local MCP server that talks to Claude over standard input and output. Besides the script, the plugin is this configuration, a short skill that tells Claude how to use the tools well, and a logo.
- **What it sends, and where:** the Glassmail program reads your mailbox stored on your Mac and answers Claude's requests. It makes no network requests of its own: no Glassmail server, no analytics, no other service. If an email's text isn't on your Mac yet, the Glassmail app downloads it from your own mail provider, the same as when you open that email. The mail Claude reads goes to Claude, which sends it to Anthropic to write its answers, as with anything you show Claude. Anthropic's privacy policy covers that part.
- **What it fetches:** nothing. Nothing is downloaded or installed.
- **Read-only by default:** the server opens your mailbox without write access. It can't send or delete mail. Archiving, starring, snoozing, labels, rules and drafts happen only if you turn on "Let AI agents make changes" in Glassmail, and then Glassmail asks you to allow or deny each request, with Undo.
- **You choose what Claude can see:** access is off until you turn on "Allow AI agents to read my mail" in Glassmail › Settings › Agents. There you can also hide accounts, folders and senders from Claude. Accounts connected with Continue with Google or Sign in with Yahoo are never shown to AI agents.

Full details: [glassmail.app/privacy](https://glassmail.app/privacy).

## Requirements

- A Mac with [Glassmail](https://glassmail.app) installed in the Applications folder.
- In Glassmail, Settings › Agents › "Allow AI agents to read my mail" turned on.
- Claude on the same Mac: the Claude app, Claude Code, or another Claude app that runs plugins on your Mac. The mail stays on that Mac, so Claude on a phone or in a browser can't reach it.

## Install

From the Claude directory, search for Glassmail and add it.

Or in Claude Code:

```sh
claude plugin marketplace add junaiddshaukat/glassmail-claude-plugin
claude plugin install glassmail@glassmail-app
```

## Try it

- "What came in today that needs me?"
- "Who hasn't replied to me this week?"
- "Summarise my mail from the past two weeks in my work account."
- "Find the PDF Maya sent about the lease and tell me the notice period."
- "Draft a reply to Tom saying Thursday works."
- "Archive the newsletters I haven't opened in a month."

## Tools

Reading: `get_context`, `overview`, `search_mail`, `list_unread`, `list_waiting`, `read_thread`, `read_threads`, `person`, `list_senders`, `archive_candidates`, `search_attachments`, `read_attachment`, `upcoming`, `changes_since`, `list_rules`.

Asking for changes (Glassmail asks you first; never sends or deletes): `archive`, `mark_read`, `star`, `snooze`, `add_label`, `remove_label`, `create_rule`, `update_rule`, `delete_rule`, `create_draft`.

## Support

[glassmail.app/support](https://glassmail.app/support) or hi@glassmail.app.

## License

MIT. See [LICENSE](LICENSE).
