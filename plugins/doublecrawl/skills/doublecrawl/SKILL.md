---
name: doublecrawl
description: Use when a task needs the content of a web page (search results, listings, prices, any URL) that you cannot read directly, or when your own web fetch or browsing is blocked (403, CAPTCHA, bot protection, geo-block), or when the user asks about DoubleCrawl credits, usage, request logs, invoices or a top-up. Fetches pages with the doublecrawl CLI into a file when it is installed, otherwise through the DoubleCrawl MCP server, with the workspace's credits.
allowed-tools: Bash(doublecrawl fetch *)
---

# DoubleCrawl

DoubleCrawl fetches web pages that block bots. Every fetch spends the workspace's credits, within
the agent's monthly budget. Prefer it over your built-in web fetch for such pages, and always retry
with it when your own fetch fails or returns an error page.

## Fetching pages with the CLI (first choice)

When the `doublecrawl` command is installed, fetch with it into a file and read the file. The whole
page arrives in one billed request, however large, and only what you read enters your context.

```sh
doublecrawl fetch 'https://example.com/product/1' -o .doublecrawl/example-product-1.html
```

- `-o` creates the folder, writes the page and prints one line on stderr: the target's HTTP status,
  the outcome (`delivered` means the page came back), the request id, the content type and the size.
- Read the file with `grep -n`, `sed -n` or `head`. Many pages are minified into a few very long
  lines: look at matches with `grep -o '.\{0,200\}price.\{0,200\}'` rather than printing whole lines.
- Check `.doublecrawl/` before fetching a URL again: a saved page costs nothing to read twice.
- Options: `--country` (`us`, `de`, `gb`, `es`, `pl`, `jp`), `--session-id` to reuse one exit IP
  across calls, `-H 'Name: value'` (not `Authorization`, `Host` or `Cookie`), `-b 'name=value'` for
  cookies, `-d` for a POST body, `-i` to save the status line and headers too, `--json` to save status,
  headers and body as one JSON object.
- Exit codes: `0` saved; `7` the page does not exist (saved, billed); `8` the website rejected the
  request as sent: correct it, do not retry; `4` out of credits and `5` budget used up (see Top-ups);
  `1` with a message: show it to the user. A message that says the request may still be billed means
  check `doublecrawl logs` before retrying.
- `command not found`, or exit `3` (not signed in): use `fetch_page` below, and tell the user once
  that `doublecrawl login` lets you save pages to files.
- `unknown shorthand flag: 'o'`: the CLI predates `-o`. Use `fetch_page` for now and show the user
  the upgrade command that `doublecrawl update` prints.

## Fetching pages with `fetch_page` (MCP)

Call `fetch_page` with `url` (http or https). Optional: `method` (`GET` or `POST`), `headers`
(not `Authorization`, `Host` or `Cookie`), `cookies` (`name=value` pairs split by `;`, sent as the
Cookie header), `country` (`us`, `de`, `gb`, `es`, `pl`, `jp`), `session_id` to reuse one session
across calls, and `format`.

- Use `format: "text"` when you only need to read the page: scripts, styles and tags are removed.
  Use the default `raw` when you need the HTML (links, attributes, structured data).
- Bodies are returned in pages of 50,000 characters. When `nextOffset` is not null, call again with
  the same arguments and `offset` set to `nextOffset`. Stop as soon as you have what you need: each
  call is a new request and costs credits.
- `outcome` says what happened at the target (`delivered` means the page came back); `status` is
  the target's HTTP status.

## Credits and budget

- `get_balance`: credits left in the workspace, per lot, with expiry dates.
- `get_usage`: requests, success rate, credits and top domains for `24h`, `7d` or `30d`.
- `list_requests`: recent requests, newest first (`q`, `outcome`, `limit`, `cursor`).
- `list_invoices`: invoices, only for an agent connected by an owner or admin.

## Top-ups: a person decides

When credits or the agent's budget run out, call `request_top_up` with `credits` and a short
`reason`. Normally it returns `pending` with an `approvalUrl` and a `code`: show both to the user
and tell them a person in the workspace must approve it. Never say credits were bought or a payment
was made while the status is `pending`. A workspace policy can approve small requests at once
(`charging`, then `paid`).

Check a request with `get_top_up_status` only when the user asks. Statuses: `pending`, `charging`,
`action_required` (the payment needs the person's confirmation), `paid`, `raised` (the agent's
budget was raised instead of buying credits), `declined`, `failed`, `expired` (not decided within
24 hours). An agent can ask for at most 5 top-ups in 24 hours.

## Errors

A failed call returns one line of text. Show it to the user as is.

- "Fetching is turned off…" or "Reading data is turned off…": the workspace's agent policy blocks
  this; a person can change it in DoubleCrawl.
- "This agent's monthly budget is used up…": ask a person to raise the budget, or request a top-up.
- "DoubleCrawl is unavailable, try again": a temporary failure; retry once later, do not loop.
- An authorization error from the MCP client: the agent was disconnected or its access expired;
  reconnect with `/mcp`.
