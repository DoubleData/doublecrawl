# DoubleCrawl

Turn public web pages into content your AI agent can work with. Share a link and ask it to summarize an article, read
documentation, compare products and prices, or turn a listing into a table. Pages come back as clean Markdown or as the
original HTML, and you can see a page the way visitors in another country do.

## Set up

In Claude Code: `/plugin install doublecrawl --marketplace DoubleData/doublecrawl`.

Install the plugin and sign in to the `doublecrawl` MCP server when your agent asks (in Claude Code: `/mcp`). A browser
window opens, where you create an account or sign in, choose the workspace and set the agent's monthly budget. No API
key is needed.

## Try it

- "Read https://example.com/pricing and put the plans in a table."
- "Summarize this article in five points: https://example.com/blog/post"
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
