# Verbier on serve-handler 6.0.3

[serve-handler](https://github.com/vercel/serve-handler) is the file server behind Vercel's `serve`. Version 6.0.3 (July 2019) stopped listing folders before files. It was reported in December 2026 ([#252](https://github.com/vercel/serve-handler/issues/252)). This tests whether [Verbier](https://github.com/pantalldev/verbier) would have caught it.

**Result: with ordinary requests, no. With requests Claude wrote after reading the change, yes: the new order showed up.** Verbier blocked the release, though partly for the wrong reason. A later version shows the same change clearly and leaves the decision to a person.

| Requests | Replayed | Differences | Order change shown | Verbier's decision |
|---|---|---|---|---|
| Every address once | 19 | 2 | No | Release allowed |
| With Claude's 20 | 39 | 3 | Yes | Release blocked |
| 6.0.2 compared with itself | 39 | 0 | | Release allowed |

6.0.3 also redesigned the listing page on purpose. Opening each address once showed only that redesign: file sizes gone from the page. Claude's first request asked for the same listing as data, "where folders may stop being listed before files". That reply showed `another-directory/` first in 6.0.2 and `.dotfile` first in 6.0.3.

## What the first run got wrong

It noticed the change and described it badly. One reordered list was reported as 79 changed fields, under the title "files.0.size and files.1.size … is new". A person would have had to open the example to see that the order had changed. It blocked the release because some fields seemed to vanish from their old positions.

Verbier was fixed after that. With the same requests, it now reports one difference, "files order", from `another-directory/, directory/, …` to `.dotfile, 404.html, …`, along with the folders' type changing from `directory` to `folder`. A new order on its own isn't treated as critical, so **the current version would not block this release by itself**. It puts the difference in front of whoever is reviewing.

## Why this is a fairer test than the other two

Verbier was also tested on [json-server](https://github.com/pantalldev/verbier-json-server) and [Prism](https://github.com/pantalldev/verbier-prism). The instructions Claude gets for writing requests were written after seeing what was missed there. This bug was picked after those instructions were [published and fixed](https://github.com/pantalldev/verbier/commit/14cce10a12c179ea1b3199b38c2f107e8b28bfbd), and this was the first run.

## What this doesn't show

- It's one bug in one release, so it isn't a catch rate.
- The bug was known when the release was picked. Claude was given the code, the changes, the 19 ordinary requests and one sentence on how the server is started, and wasn't told that a bug existed.
- The change is small: three files. A bug is easier to spot there than in a large release.
- Claude wrote that the order might change after reading the code. Verbier is what showed that it does.

## How it was set up

1. `site/` is serve-handler's own test folder, and `verbier/recording.json` opens everything in it once.
2. `verbier/aimed.json` has the 20 requests Claude wrote, made once with `npm run suggest` in Verbier and not edited.
3. Everything was [committed before the first run](https://github.com/pantalldev/verbier-serve-handler/commits/main).
4. `versions/` pins both releases to packages available when 6.0.3 came out. `server.js` runs the handler with its default settings.
5. `confirm.sh` lists the folder directly, to show that 6.0.3 has the bug and 6.0.2 doesn't. It is separate from Verbier's test.

[The first run](https://github.com/pantalldev/verbier-serve-handler/actions/runs/52036723948) and [the run with the clearer report](https://github.com/pantalldev/verbier-serve-handler/actions/runs/52038497174) have the full logs, and `results/` has the saved output. `SERVE-HANDLER-LICENSE` covers `site/`, which comes from serve-handler.
