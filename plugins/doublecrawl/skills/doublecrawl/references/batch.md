# Many pages with the CLI

Run at most 2 fetches at once (the Free plan's limit). A paid plan allows more (Start 5, Growth 25,
Business 50, Scale 100): `doublecrawl keys list` prints the workspace's limit on its last line, so set
`-P` to it. Over the limit a fetch exits `10` (not billed); the script waits a second and tries once
more. It saves each page, logs one summary line per page, lists failures, skips pages already saved and
stops at once when credits or the budget run out (exit `4` or `5`; `255` makes `xargs` stop):

```sh
mkdir -p .doublecrawl/batch && echo '*' > .doublecrawl/.gitignore
xargs -P 2 -n 1 sh -c '
  f=".doublecrawl/batch/$(printf %s "$1" | shasum | cut -c1-12).html"
  [ -s "$f" ] && exit 0
  for t in 1 2; do
    doublecrawl fetch "$1" -o "$f" 2>>.doublecrawl/batch/log.txt && { printf "%s\t%s\n" "$f" "$1" >>.doublecrawl/batch/index.tsv; exit 0; }
    c=$?; [ $c = 10 ] || break; sleep 1
  done
  [ $c = 4 ] || [ $c = 5 ] && exit 255
  [ $c = 11 ] && { echo "$1" >>.doublecrawl/batch/restricted.txt; exit 0; }
  [ $c = 7 ] || echo "$1" >>.doublecrawl/batch/failed.txt' _ < urls.txt
```

- To read the pages as Markdown, add `--format markdown` (and `--content main` to leave out menus and
  footers) to the `doublecrawl fetch` line and change `.html` to `.md`.
- `index.tsv` maps files to URLs: read only the files it lists (a missing page or a rejected request is
  saved too, but not listed). `log.txt` holds each page's status, outcome and size.
- `restricted.txt` lists URLs on the DoubleCrawl restricted list (government sites, exit `11`): not
  fetched, not billed (billed, content withheld, if a URL redirected there), not retried by the second
  pass. Tell the user which ones.
- Before the second pass, take out of `failed.txt` any URL whose line in `log.txt` says the request may
  still be billed, and check it with `doublecrawl logs` first.
- Second pass: after a minute, move `failed.txt` aside and run the same command over it once. Many
  pages arrive on the second try, and saved pages are skipped, so a rerun costs only what is missing.
- Pages still failing after the second pass follow the rules in "When a fetch fails" in SKILL.md.
- Not signed in: ask the user to install the CLI (
  `curl -fsSL https://github.com/doubledata/doublecrawl-cli/releases/latest/download/install.sh | sh`)
  and run `doublecrawl login` once, or set `DOUBLECRAWL_API_KEY` to a key from the console's Keys page.
