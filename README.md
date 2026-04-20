# design-router

## Agent Install Prompt

Use this prompt when you want another Claude/Agent instance to install `design-router` from a downloaded package:

```text
Help me install this `design-router` package with the following layout:

- Install the skill itself globally
- Install design assets per project under `.sff/`

Requirements:
1. Put the skill at `~/.claude/skills/design-router/SKILL.md`
2. Do not install the design assets globally
3. For the current project, install the bundled design assets into `.sff/designs/`
4. If the package includes a helper install script, use it when appropriate
5. After installation, tell me which files were placed globally and which files were placed in the project

Target behavior:
- skill runtime location: `~/.claude/skills/design-router/`
- project design assets location: `<current-project>/.sff/designs/`
```

A distributable Claude skill package for routing UI and page design work to one primary design reference source.

## Attribution

Many bundled `DESIGN.md` references in this repository are derived from or inspired by the upstream collection at:

- https://github.com/VoltAgent/awesome-design-md

Please review the upstream repository for original sources, updates, and any attribution or usage details that may apply to individual design references.

## Repository layout

- `skills/design-router/SKILL.md` — source skill definition for distribution
- `assets/designs/<slug>/DESIGN.md` — bundled design reference assets
- `scripts/install.sh` — installs skill and bundled design assets into a target project
- `assets/designs/install_designs.sh` — compatibility entrypoint that forwards to `scripts/install.sh`
- `release.sh` — builds release archives
- `releases/` — generated release artifacts

## Reference priority

The skill chooses exactly one source in this order:

1. UI reference HTML file already present in context
2. Explicit benchmark/reference link already present in context
3. Local `.sff/designs/*/DESIGN.md` semantic match
4. Local `.sff/designs/apple/DESIGN.md` fallback with low confidence

## Install into a project

From the target project root:

```bash
mkdir -p .agents/skills/design-router
cp /path/to/design-router/skills/design-router/SKILL.md .agents/skills/design-router/SKILL.md
chmod +x /path/to/design-router/scripts/install.sh
/path/to/design-router/scripts/install.sh .
```

This installs bundled design assets into `.sff/designs/`.

## GitHub distribution

Push this whole folder to GitHub as its own repository.

Suggested repo contents:

- `README.md`
- `skills/design-router/SKILL.md`
- `assets/designs/`
- `scripts/install.sh`
- `release.sh`
- `releases/`

## Offline release

Use `release.sh` to build two release forms:

1. **source repo archive** — for GitHub-style distribution
2. **drop-in package** — for machines that want a ready-to-copy `.agents` + `.sff` layout

```bash
./release.sh
```

This produces archives under `releases/`.

## Notes

- The current bundled `DESIGN.md` files are placeholders.
- Replace them with curated real references whenever you are ready.
