# TTL Games · Thin Thi Lar Games

Read README.md before editing. The root menu links to phone-first games.
Use Python 3 and Node.js for checks. Serve the root with
`python3 -m http.server 3000 --bind 127.0.0.1` for local play.

- Edit pahaeli/src/game.template.html and append puzzles in pahaeli/src/puzzles.json. Run python3 tools/build_page.py and include the generated page. Never rerun build_puzzles.py or change the epoch or existing puzzle order.
- Little Egg uses egg/index.html, life.js and sprites.js. Use /egg/?dev=1 for isolated testing. Preserve visit links and existing save keys.
- Farm uses farm/game.js. Check shared/account.js and shared/sound.js across games. Use disposable browser profiles and test accounts. Keep privileged Supabase keys out of this public repo.
- Run bash .github/check.sh. Also smoke-test changed routes on a narrow screen, check Burmese text, then reload to verify progress. main publishes to GitHub Pages.

## Continuing work across devices

Read the README, git status -sb and git log -5 --oneline before starting.
Resume the requested branch. Preserve local edits. On a clean tracking branch
use git pull --ff-only before editing. Stop on divergence and inspect both histories.
Keep instructions current when the build or architecture changes. At handoff,
record completed work, checks, remaining issues and the next step in the PR
description or commit body. Push reviewed changes to the working branch before
switching devices. Never force-push or deploy as part of a handoff.
