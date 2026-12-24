# Contributing to ARA 4014

Thanks for helping the Guide · Graduation agent grow. Contributions in English, Portuguese or Spanish are welcome.

## Before you start
- Keep the project local-first: no accounts, no tracking, no server dependency for the page.
- Crystal is the primary core (`src/ara4014.cr`); keep `index.html` behaviour in sync with it.
- Update all three languages (EN/PT/ES) when you change user-facing text.

## Develop
1. Open `index.html` in a browser to try the page.
2. Run the Crystal demo: `crystal run src/demo.cr`
3. Run Crystal specs: `crystal spec`
4. Run Node checks: `node tests/run.mjs`

## Pull requests
- One focused change per pull request, with a clear title.
- Describe what changed and how you tested it.
- CI (Crystal spec + Node checks) must pass.
- Do not commit `bin/`, `lib/`, `.crystal/` or `node_modules/`.

## Issues
Report bugs with steps to reproduce, expected vs actual behaviour, and your browser or Crystal version.
