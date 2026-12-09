# Ask AI for Alfred

Ask ChatGPT or Claude straight from Alfred, in the Mac apps you're already signed into. No API key, no extra cost: it uses your normal ChatGPT or Claude plan.

| Type in Alfred | What happens |
|---|---|
| `chat draft a reply saying I can make Tuesday` + ↩ | Opens a new ChatGPT chat and sends the prompt |
| `claude summarize this in three bullets: …` + ↩ | Opens a new Claude chat and sends the prompt |
| … + ⌘↩ | Opens the new chat with the prompt filled in, without sending, so you can edit it or attach a file first |
| `chat` or `claude` on its own | Just opens the app |

## Install

1. Use Alfred with the Powerpack, and install the [ChatGPT](https://chatgpt.com/download) and [Claude](https://claude.com/download) Mac apps and sign in to them. You only need the apps you plan to use.
2. Download [Ask-AI.alfredworkflow](../../raw/refs/heads/main/Ask-AI.alfredworkflow) and open it to import it into Alfred.
3. To send with ↩, Alfred needs Accessibility permission: System Settings → Privacy & Security → Accessibility → turn on Alfred. Without it, ↩ still fills in the prompt and you press Return yourself.

## How it works

Both apps have links that open a new chat with text already in the message box:

- ChatGPT: `codex://new?prompt=<text>`
- Claude: `claude://claude.ai/new?q=<text>`

`workflow/ask.sh` opens the right link with your prompt. With ↩ it then waits until that app is in front and presses Return. It never presses Return if a different app is in front, so it can't type into something else. If an app is slow to open on your Mac and the prompt isn't sent, set the workflow environment variable `ALFRED_AI_SEND_DELAY` to a longer wait in seconds (default `0.8`).

Your prompt goes only to the app you picked. The workflow keeps no copy and sends nothing anywhere else.

**Note for ChatGPT:** in the current ChatGPT Mac app, new chats from the main box can run as an agent with access to your Mac, depending on the access setting shown under the message box. Check that setting if you only want plain chat.

## FAQ

**How do I ask ChatGPT or Claude from Alfred without an API key?**
Install this workflow, sign in to the ChatGPT or Claude Mac app, then type `chat …` or `claude …` in Alfred. It opens a new chat in that app and sends your prompt with your normal plan, so there's no API key and no per-token cost.

**Can I edit the prompt or attach a file before sending?**
Yes: press ⌘↩ instead of ↩. The new chat opens with your prompt filled in but not sent.

**What do I need?**
Alfred with the Powerpack, and the ChatGPT and/or Claude Mac app, signed in.

**Is this an official OpenAI or Anthropic workflow?**
No. It's made by Bhron and isn't affiliated with either company.

More Mac tools from Bhron: [bhron.org/productivity](https://bhron.org/productivity/) · [all Bhron projects on GitHub](https://github.com/Bhron-LLC).

## License

MIT, see [LICENSE](LICENSE). Made by [Bhron](https://bhron.org/productivity/#tools). ChatGPT is a trademark of OpenAI and Claude is a trademark of Anthropic; this workflow isn't affiliated with either.
