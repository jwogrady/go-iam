# Project conventions

## Authorship
- Credit only the author (jwogrady). No `Co-Authored-By`, "Generated with" or
  other tool attribution in commits, PRs or files.

## Commits, branches and releases
- Conventional Commits for every commit message and PR title.
- GitHub flow: `main` is always releasable. Branch off `main` for each change
  (`feat/…`, `fix/…`, `docs/…`, `chore/…`), push the branch, open a PR into
  `main`. Never push `main` directly.
- Release Please owns releases: it derives the version, `CHANGELOG.md` and tag
  from the commits on `main`. Never hand-edit the version, the changelog or
  tags. `fix:` is a patch, `feat:` a minor, `!` or a `BREAKING CHANGE:` footer
  a major (minor while below 1.0).

## Layout
| Path        | What goes there                                           | Git     |
|-------------|-----------------------------------------------------------|---------|
| `docs/`     | Diátaxis docs: tutorials, how-to, reference, explanation  | tracked |
| `schema/`   | Database table definitions, created when first needed     | tracked |
| `scripts/`  | Project scripts, created when first needed                | tracked |
| `logs/`     | Logs, created when first needed                           | ignored |
| `journal/`  | Logseq notes                                              | ignored |
| `.tuios/`   | The tuios dev session (`.tuios/mode up`)                  | tracked |

Don't create `schema/`, `scripts/` or `logs/` empty; make them with the first
file that belongs there. New docs go in the Diátaxis quadrant that fits (see
`docs/README.md`).

## Dev session
`.tuios/mode up` starts the `go-iam-dev` tuios session: Hermes orchestrates
and hands work to Claude in workspace 1; AstroNvim (`nvim`) and lazygit are in
workspace 2. Hermes's standing brief is `.tuios/orchestrator.md`.
