# Undetectable Writer

A universal AI humanizer plugin. It rewrites AI-generated text so it reads like a real person wrote it — varied rhythm, natural imperfections, and no detectable patterns. Drop it into any popular AI coding or writing tool and the model follows the human-writing rules automatically.

**Author:** Tomasz Urban — http://wonders4you.com  
**License:** MIT

---

## What it does

Most AI-generated text shares a fingerprint. Sentences cluster around the same length. Paragraphs come out symmetric. The same transition words show up. The same vocabulary. The same three-part lists. Detectors pick up on these patterns.

Undetectable Writer flips that. When the rules are active, the model writes the way a person does — uneven, specific, a little rough around the edges. Every sentence gets a different shape. Every paragraph breaks the mold of the one before it. No hidden schemas, no fixed templates, nothing a detector could latch onto.

The rules cover three things:

1. **Banned patterns** — the tells that AI detectors look for. Uniform sentence length, transition-word chains, hedging stacks, AI vocabulary, perfect parallelism, robotic openers, restating-the-thesis closers. None of it makes it through.
2. **Required behavior** — what human writing actually does. Jagged sentence lengths, lopsided paragraphs, concrete details, contractions, varied punctuation, small imperfections used sparingly.
3. **Per-piece variation** — no two pieces in one session share a structure. Different opening strategy, different closing strategy, different paragraph count, different rhythm. A reader can't tell two pieces came from the same source.

---

## Supported tools

The repo ships rule files for every popular AI tool. Copy the right one into your project and you're done.

| Tool | File | Where it goes |
|------|------|---------------|
| Claude (CLI / Desktop) | `CLAUDE.md` | Project root (rules) |
| Claude (plugin) | `.claude-plugin/plugin.json` + `skills/` | Install as a Claude plugin (see below) |
| Cursor | `.cursorrules` | Project root |
| Cline | `.clinerules` | Project root |
| Windsurf | `.windsurfrules` | Project root |
| GitHub Copilot | `.github/copilot-instructions.md` | `.github/` in your repo |
| Devin CLI | `.devin-plugin/plugin.json` + `skills/` | Install as a Devin plugin (see below) |

A machine-readable config lives in `undetectable-writer.json` for tools and scripts that consume JSON.

---

## Install as a Devin plugin

```bash
devin plugins install ./undetectable-writer
```

Then invoke the skill in any Devin session:

```
/undetectable-writer:undetectable-writer [paste or path to AI text]
```

Local installs are linked, so edits to the skill apply on the next session.

## Install as a Claude plugin

The repo ships a `.claude-plugin/plugin.json` manifest, so Claude Code can load it directly as a plugin. The skill lives under `skills/undetectable-writer/SKILL.md` and is auto-discovered.

From a Claude Code marketplace, add the repo as a plugin source. Locally, you can symlink or copy the folder into your Claude plugins directory. Once installed, the skill is available as:

```
/undetectable-writer:undetectable-writer [paste or path to AI text]
```

For per-project rules without the plugin system, just copy `CLAUDE.md` into your project root (see below).

---

## Install for other tools

### Claude

Copy `CLAUDE.md` into your project root. Claude reads it automatically on every session in that project.

```bash
cp CLAUDE.md /path/to/your/project/CLAUDE.md
```

### Cursor

Copy `.cursorrules` into your project root.

```bash
cp .cursorrules /path/to/your/project/.cursorrules
```

### Cline

Copy `.clinerules` into your project root.

```bash
cp .clinerules /path/to/your/project/.clinerules
```

### Windsurf

Copy `.windsurfrules` into your project root.

```bash
cp .windsurfrules /path/to/your/project/.windsurfrules
```

### GitHub Copilot

Copy `.github/copilot-instructions.md` into your repo's `.github/` directory.

```bash
mkdir -p /path/to/your/repo/.github
cp .github/copilot-instructions.md /path/to/your/repo/.github/copilot-instructions.md
```

---

## Use it globally

For tools that support global rules, drop the file in the global config location instead of per-project:

- **Claude:** `~/.claude/CLAUDE.md`
- **Cursor:** `~/.cursor/cursor.rules` (or set it in Cursor's settings)
- **Cline:** `~/.cline/cline.rules`
- **Windsurf:** global rules via Windsurf settings
- **Devin:** `~/.config/devin/skills/undetectable-writer/SKILL.md`

---

## What the rules ban

The full list lives in each rule file. The short version: anything that makes text feel machine-generated. Uniform sentence length. Symmetric paragraphs. Transition-word chains. Hedging stacks. Empty intensifiers. Robotic openers. Perfect three-part parallelism. Meta-commentary. Em-dash overuse. AI vocabulary (delve, leverage, utilize, facilitate, underscore, tapestry, realm, navigate the landscape). Closing summaries that restate the opening. Fixed structural templates. Repeated sentence openers. Perfectly balanced clauses.

## What the rules require

Varied sentence length — jagged, not flat. Varied paragraph length — one-liners next to long runs. Each paragraph built differently. Each sentence built differently. Concrete, specific details. Small imperfections, used sparingly. Natural contractions. A consistent voice that still wavers. No filler. Concrete endings. Varied punctuation. A different transition approach every time.

## Per-piece variation

Every piece the model produces has to be structured differently from the last. Different opening, different closing, different paragraph count, different sentence-length ratio, different question frequency, different fragment frequency. Two pieces in one session shouldn't read like they came from the same hand.

---

## Self-check

Before returning any text, the model runs through a checklist:

- Sentence lengths uneven? Paragraph lengths uneven?
- Any banned word? Any repeated sentence opener (three in a row)?
- Closing paragraph restating the opening? Any templated-feeling paragraph?
- Hedging stacks or empty intensifiers present?
- Does every sentence sound human? If any could have come from an AI, rewrite it.

Only when every check passes does the text come back.

---

## Repository layout

```
undetectable-writer/
├── .claude-plugin/
│   └── plugin.json                          # Claude plugin manifest
├── .devin-plugin/
│   └── plugin.json                          # Devin plugin manifest
├── .github/
│   └── copilot-instructions.md              # GitHub Copilot rules
├── skills/
│   └── undetectable-writer/
│       └── SKILL.md                         # Skill (full rules, shared by Claude + Devin)
├── .clinerules                              # Cline rules
├── .cursorrules                             # Cursor rules
├── .windsurfrules                           # Windsurf rules
├── CLAUDE.md                                # Claude per-project rules
├── LICENSE                                  # MIT
├── README.md                                # This file
└── undetectable-writer.json                 # Machine-readable config
```

---

## License

MIT — see [LICENSE](LICENSE).

Copyright (c) 2026 Tomasz Urban — http://wonders4you.com
