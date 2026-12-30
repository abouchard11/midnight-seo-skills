<h1 align="center">midnight-seo-skills</h1>

<p align="center"><b>Claude Code skill suite for running SEO operations across a portfolio of local-service and niche sites: auditing, topical mapping, link acquisition, local pack strategy, analytics wiring, rapid indexing, and AI-search citation/answer work (GEO + AEO).</b></p>

Built and maintained by [Alex Bouchard](https://github.com/abouchard11) ([MidnightDev](https://midnightdev.dev)). Extracted from the skill set I run daily against my own portfolio; the working examples use Houston as the metro because that is where I operate. Swap in your own market via the configuration described below.

## Free, under Apache-2.0

This repository is the Midnight GEO Pro Pack, and it is free. Use it at work, change it, share it, and keep the [Apache License 2.0](LICENSE) text with any copy you pass on.

Install it with one command. You need Node 18 or newer and git:

```bash
npx github:abouchard11/geo-pro install
```

Or [download the zip](https://github.com/abouchard11/midnight-seo-skills/releases/latest/download/midnight-geo-pro.zip) and follow [INSTALL.md](INSTALL.md).

What is inside:

- 16 skills: 15 for SEO and AI search, plus `agent-flywheel`, a working method for running a team of agents
- `seo-references`, the shared notes the skills read
- a ready-made staff of eight specialists and a chief for Hermes or Grok: [staff-bundles/STAFF.md](staff-bundles/STAFF.md)
- a worked audit of 18 real sites: [operator-evidence/README.md](operator-evidence/README.md)
- a script that lists the web searches ChatGPT ran in a saved conversation: [chatgpt-probe-harness/PROTOCOL.md](chatgpt-probe-harness/PROTOCOL.md)
- in the zip only, the [ai-citation-patterns](https://github.com/abouchard11/ai-citation-patterns) research, which keeps its own license, CC BY 4.0

The pack comes as is, with no promise of rankings, traffic or citations. For help, see [SUPPORT.md](SUPPORT.md).

## Skills

| Skill | What it does |
|---|---|
| `neural-audit` | Portfolio-wide SEO audit: authority, traffic, keyword coverage, and deployment status per domain (Semrush + GSC + GA4) |
| `topical-map` | Generates the 13-page architecture per domain: 1 hub, 3 sub-hubs, 9 purchase-intent pages, prioritized by volume x CPC |
| `indexer` | Two-index protocol: GSC URL inspection + sitemaps for Google; IndexNow + Bing Webmaster Tools for the Bing-shaped indexes ChatGPT and Copilot read |
| `signal` | Query-led YouTube/video and social distribution tied to existing purchase-intent pages, with transcript, schema, and measured validation |
| `preferred-source` | Google Preferred Sources: eligibility, JS popup embed, placement. Issues a SHIP / MAYBE / SKIP verdict so the button is not wallpapered onto tools, games, or `/blog` paths |
| `geo-crawl` | Thin mount of [geo-crawl-audit](https://github.com/abouchard11/geo-crawl-audit): can retrieval bots reach, fetch, and read the host. Hard preflight before `/geo`. Mode B is origin-class logs through `drain_parser.py`. ReadableByAI drain events are a separate instrument. Does not fork the probe |
| `geo` | Generative Engine Optimization: prompt-probe matrix across ChatGPT, Perplexity, Gemini, Claude, and AI Mode; citation vs mention vs absent; on-page citability on BOFU pages; fan-out diagnostic on one existing page |
| `aeo` | Answer Engine Optimization: extractable passages for featured snippets, People Also Ask, voice, and the short AI Overview block — still on purchase-intent pages |
| `entity` | Entity corroboration: Organization/Person JSON-LD, sameAs consistency, Wikidata eligibility, knowledge-panel gate. Local NAP stays `/map-flap` |
| `hunter` | Backlink gap analysis: referring-domain audit, link targets, linkable-asset specs |
| `kilo` | Executable link acquisition: outreach sequences, broken-link targets, resource-page submissions, journalist pitches |
| `parasite` | Parasite SEO: publish on high-authority platforms to capture SERPs a new domain cannot win head-to-head |
| `whale` | New-domain discovery: exact-match local-service domains validated with real volume and CPC data |
| `map-flap` | Google Map Pack strategy for local sub-markets: GBP optimization plus a geo-grid attack plan |
| `ga4` | GA4 telemetry: money events plus identifiable AI-referral clicks; keeps human-session analytics separate from crawler/log evidence |
| `agent-flywheel` | Working method for running a team of agents on a campaign: plan first, hand out self-contained task cards, review in rounds until the work settles |
| `seo-references` | Not a skill. Shared methodology core, MCP data-pull patterns, dated source notes, GEO gap memos, fan-out diagnostic, and Graphiti episode drafts |

## Install

The [installer](https://github.com/abouchard11/geo-pro) does this for you. By hand, copy each directory under `skills/` into `~/.claude/skills/`:

```bash
cp -R skills/* ~/.claude/skills/
```

Then invoke any skill from Claude Code, e.g. `/neural-audit yourdomain.com`.

`/geo-crawl` expects a local checkout of [geo-crawl-audit](https://github.com/abouchard11/geo-crawl-audit) (PR #3 / `de557923` or later) so it can run `scripts/geo_probe.py` and, when Mode A raises a retrieval differential, either `scripts/drain_parser.py` against **origin-class** owned logs or a read of owned ReadableByAI `rba_*` events. Minimized drain events are not parser input. It will not copy that engine into this repo. Public single-domain scan: [readablebyai.com](https://readablebyai.com).

## Configure

The skills read shared context from `~/.claude/skills/seo-references/core.md`:

1. Fill in the Portfolio Configuration table (your domains, analytics properties, and market focus).
2. Replace `{{CITY}}` / `{{CITY_ABBREV}}` placeholders with your metro where a skill uses them.

## Requirements

Designed around MCP servers for Semrush, Google Search Console, and GA4; several skills also use a stealth browser ([Camoufox](https://github.com/daijro/camoufox)) for SERP validation. Every skill degrades gracefully when a data source is unavailable; the failure-handling order lives in `seo-references/core.md`.

Graphiti: playbooks save per the Output Protocol in `core.md`. Suite-level methodology facts use `group_id=midnight-seo-skills`. Draft payloads: `skills/seo-references/graphiti-episodes.md`. Live `add_memory` is human/policy-closed.

## Related

- [geo-crawl-audit](https://github.com/abouchard11/geo-crawl-audit) — ReadableByAI probe. Input side of GEO (reach, TTFB, raw HTML, robots, logs). `/geo-crawl` is the mount; `/geo` will not write citation copy on a STOP verdict.
- [ai-citation-patterns](https://github.com/abouchard11/ai-citation-patterns) — dated, sourced research on how AI answer engines select and cite content. `/geo` and `/aeo` are the execution paths.
- [claude-desktop-skills](https://github.com/abouchard11/claude-desktop-skills) — sibling skill suite for knowledge-work prompts; different layer than this SEO ops pack.

## Credits

Parts of the bottom-of-funnel approach were informed by Edward Sturm's publicly taught Compact Keywords framework ([edwardsturm.com](https://edwardsturm.com)). Dated operator notes from specific Aug 2026 shorts live in `skills/seo-references/sturm-shorts.md` and are executed by `/geo`, `/aeo`, and `/preferred-source`. The 2026-08-31 gap memo records what public GEO advice was rejected. The `agent-flywheel` skill adapts the method in Jeffrey Emanuel's public [Agent Flywheel guide](https://agent-flywheel.com/complete-guide), rewritten here for SEO work. The skill engineering, tool orchestration, and deliverable formats are original work.

## License

Copyright 2026 Alex Bouchard. Released under the [Apache License 2.0](LICENSE). The `ai-citation-patterns` research in the release zip is [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

---

Built by [Alex Bouchard](https://github.com/abouchard11) at [MidnightDev](https://midnightdev.dev) · [Work with me](https://midnightdev.dev/services)
