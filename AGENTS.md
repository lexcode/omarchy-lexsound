# lexsound: conventions

A player for Navidrome that also works with Octo servers: a plugin for the Omarchy shell (Quickshell, QML) with a Python helper. `scripts/test.sh` runs every test that needs no server or shell (`python3 -m unittest` and `node --test`); it must pass before a commit, and CI runs it on every PR. QML has no automated tests: restart the shell (`omarchy-restart-shell`) to see a QML change, and say in the PR what still needs someone to look at in a running shell.

## How it fits together

- `Service.qml` (state, queue, playback), `Panel.qml` and `components/` (the UI), `BarWidget.qml`, `OctoModel.js` (shared logic, tested by `tests/model.test.mjs`).
- `backend/octo.py` is the only part that talks to Octo. Standard library only, started as `python3 -I ... serve`, so no packages and no sibling imports (a module next to it would not import without a path insert). The shell talks to it in JSON lines: `{"id", "cmd", "args"}` in, `{"id", "ok", "result" | "error"}` out. `octo.py <cmd> '<json>'` runs one request from a terminal.
- mpv plays everything and is driven over its JSON IPC socket.

## Adding a command

1. Write `cmd_x(args, cfg)` and register it in `COMMANDS`, or in `OFFLINE` if it needs no server config (podcasts, status, configure).
2. Every `raise Fail("some words")` needs an `error.some_words` key in `i18n/en.json` (spaces become underscores; see `errorText()` in `Panel.qml`). A code without a key shows as "Something went wrong: code".
3. Add a test in `tests/test_backend.py`.

## Adding a setting

A setting lives in `manifest.json` (`defaults` and `schema`), `Service.qml` `applySettings()` (parse and clamp), the helper's own clamp of the `height` or `keep` it is sent, if it takes the value, and the README's Settings table. Keep the ranges the same in each.

## Rules that are easy to break

- Strings the user sees go through `strings.t("key")` with a key in `i18n/en.json`, never literals in QML.
- Podcast episodes never reach Octo: no stars, scrobbles, keeps or saved queue. Use `not_episode()` in any command that takes a song id.
- A token, a password or a stream URL never goes on a command line: only into a private playlist file or over mpv's private socket.
- A feed's address never goes through yt-dlp; only YouTube addresses the helper writes from a video id it checked.
- Match the surrounding comment voice: plain sentences saying why, not what.
- Commits follow `git log`: `fix: ...`, `feat: ...`, `docs: ...`, one change each.

## Releasing

Releases are batched. `omarchy plugin update` pulls the default branch and ignores tags, so a merge to `main` already reaches users and `main` has to stay working; a release names and announces what they can get.

- A `feat:` or `fix:` PR adds its line under `## Unreleased` in `CHANGELOG.md`, written for the listener: what they see, not what the code does.
- Suggest a release when there is something worth announcing (a notable feature, or a few fixes together), and at once for a fix to something badly broken or a change that makes installs do something by hand. The maintainer decides.
- To release, open a `docs: release X.Y.Z` PR that renames `## Unreleased` to `## X.Y.Z` and sets `version` in `manifest.json`. A fix raises Z, a feature Y, and a change that makes installs do something by hand raises X.
- After that PR is merged, ask before publishing: `gh release create vX.Y.Z --target main --title X.Y.Z`, with that version's `CHANGELOG.md` section as the notes.
