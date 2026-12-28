# DoubleCrawl

Read public web pages by URL from your AI agent, including pages that answer a plain fetch with a 403, a CAPTCHA or
an empty body. DoubleCrawl picks the route, retries failed tries and checks that the page is real. Pages come back as
Markdown or as the original HTML, and you can ask for a page as seen from a given country. Failed pages cost 0 credits.

## Set up

In Claude Code: `/plugin install doublecrawl --marketplace DoubleData/doublecrawl`.

Install the plugin and sign in to the `doublecrawl` MCP server when your agent asks (in Claude Code: `/mcp`). A browser
window opens, where you create an account or sign in, choose the workspace and set the agent's monthly budget. No API
key is needed.

## Try it

- "Read https://example.com/pricing and put the plans in a table."
- "This page gave you a 403. Open it with DoubleCrawl and summarize it."
- "Get this product page as seen from Germany and tell me the price."
- "How many DoubleCrawl credits do I have left?"

## What is in it

- MCP server `https://mcp.doublecrawl.com/mcp` with these tools: `fetch_page`, `send_post_request`, `get_balance`,
  `get_usage`, `list_requests`, `list_invoices`, `request_top_up` and `get_top_up_status`.
- Skill `doublecrawl`: how to fetch and save pages, what each result means, credits and budgets. With the optional
  [`doublecrawl` CLI](https://github.com/DoubleData/doublecrawl-cli) it saves pages to files.
- Commands `balance` (credits left) and `topup` (ask a person to approve more credits).

## Data and cost

The URLs, headers and request bodies you fetch are sent to DoubleCrawl. Each delivered page spends credits of your
workspace, within the budget you set for the agent. A person approves a top-up, unless the workspace's owner allowed small
ones automatically. See the [privacy policy](https://doublecrawl.com/legal/privacy.html), the
[terms](https://doublecrawl.com/legal/terms.html) and the
[acceptable use policy](https://doublecrawl.com/legal/acceptable-use.html).

Help: [documentation](https://doublecrawl.com/docs/) or contact@doublecrawl.com.
