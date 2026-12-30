# Install the Midnight GEO Pro Pack

The pack is free under the [Apache License 2.0](LICENSE).

## One command

You need Node 18 or newer and git.

```bash
npx github:abouchard11/geo-pro install                  # Claude Code
npx github:abouchard11/geo-pro install --host hermes    # Hermes
npx github:abouchard11/geo-pro install --host grok      # Grok
```

Add `--staff` to copy the named staff bundles as well. The installer downloads
the newest release zip from GitHub and copies the skills into place. A skill you
already have under the same name, such as `geo` or `signal`, is overwritten, so
back up your own copy first.

`npx github:abouchard11/geo-pro update` fetches a newer version when there is one.

## From the zip

Download
[midnight-geo-pro.zip](https://github.com/abouchard11/midnight-seo-skills/releases/latest/download/midnight-geo-pro.zip)
and unpack it. The folder inside carries the version:

```
midnight-geo-pro-v1.4.0/
  LICENSE
  CITATION.cff
  README.md
  INSTALL.md
  SUPPORT.md
  MANIFEST.md
  skills/
  research/ai-citation-patterns/
  operator-evidence/
  chatgpt-probe-harness/
  staff-bundles/
```

Run the commands below from inside that folder.

### Claude Code

```bash
mkdir -p ~/.claude/skills
cp -R skills/* ~/.claude/skills/
```

Open a Claude Code session and invoke a skill, for example `/geo yourdomain.com`.

Fill `~/.claude/skills/seo-references/core.md` (portfolio table + `{{CITY}}`).

### Hermes

Copy each skill directory into the active profile skills tree, typically:

```bash
mkdir -p ~/.hermes/skills
cp -R skills/* ~/.hermes/skills/
# or, for a named profile:
cp -R skills/* ~/.hermes/profiles/<profile>/skills/
```

Then `hermes skills list` (or the profile equivalent) and confirm the GEO skills
are enabled.

## Named staff for Hermes and Grok

The pack also installs as eight specialists + a chief, not only a folder of
skill files. Roster and host steps: `staff-bundles/STAFF.md`.

Hermes (each `staff-bundles/hermes/<bot>/` is a profile distribution):

```bash
for d in staff-bundles/hermes/midnight-*; do
  hermes profile install "$d" --name "$(basename "$d")" --alias -y
done
```

Then `hermes -p midnight-chief setup`. Open the Bots tab — each profile is a Bot.

Grok: semi-manual. Create bots from `staff-bundles/grok/bot-cards.md`, enable
`staff-bundles/grok/enable-lists.md`, follow
`staff-bundles/grok/setup-checklist.md`. No bulk import.

Every operating skill is assigned to exactly one specialist. This is still
playbooks, not a citation guarantee.

## Citation research

Read `research/ai-citation-patterns/README.md`. `/geo` and `/aeo` are the
execution paths; the research file is the dated source, not a skill. It is in the
zip only, and it keeps its own license, CC BY 4.0. Its home is
https://github.com/abouchard11/ai-citation-patterns.

## Operator evidence

Worked 18-domain crawl + GSC export: `operator-evidence/README.md`.

## ChatGPT probe harness

One-page protocol: `chatgpt-probe-harness/PROTOCOL.md`. Then:

```bash
python3 chatgpt-probe-harness/test_extract.py
```

## Support

Where to ask, and what is not included: [SUPPORT.md](SUPPORT.md).

## geo-crawl probe

`/geo-crawl` still expects a local checkout of
https://github.com/abouchard11/geo-crawl-audit so it can run `scripts/geo_probe.py`.
That probe is not copied into this pack.

## Requirements

Semrush, Google Search Console, and GA4 MCP servers plus (optionally) Camoufox.
Those are separate services with their own accounts, and Semrush is paid. Skills
degrade when a source is missing; order of failure is in
`skills/seo-references/core.md`.
