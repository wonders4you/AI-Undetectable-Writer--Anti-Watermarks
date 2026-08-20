# Undetectable Writer: Anti-Watermarks

**AI humanizer and anti-watermark plugin** (`antiwatermarks`) for Claude, Cursor, GitHub Copilot, Cline, Windsurf, and Devin.

It rewrites AI-generated text so it reads like a person wrote it: uneven rhythm, concrete detail, no ChatGPT tells, no GPT-style templates. It also targets **SynthID-Text** statistical watermarks (the kind Anthropic uses on Claude) — the mark that survives copy-paste because it lives in word choice, not in hidden Unicode.

- Humanize AI text (ChatGPT, Claude, Gemini, Copilot)
- Bypass common AI-detector fingerprints: `delve`, `moreover`, em-dash stacks, three-part lists, robotic openers
- Remove / break **AI watermarks** (SynthID-Text, Claude watermark) by rewriting sentences, not by stripping zero-width characters
- Strip C2PA / EXIF / generator metadata from files the agent writes (PNG, JPEG, PDF, HTML, SVG, DOCX)
- Works in English, Polish, and any other language the user is writing

**Author:** Tomasz Urban — http://wonders4you.com  
**License:** MIT  
**Keywords:** AI humanizer, undetectable AI writer, anti-watermark, antiwatermarks, SynthID-Text, Claude watermark, humanize ChatGPT text

---

## AI humanizer: what this plugin actually does

Most AI writing is easy to spot even without a watermark. Sentences cluster around the same length. Paragraphs come out the same shape. The same transitions (`moreover`, `furthermore`, `additionally`). The same vocabulary (`delve`, `leverage`, `landscape`, `testament`). Perfect triples. Soft closers like “the future looks promising.” Detectors and readers both latch onto that.

**Undetectable Writer: Anti-Watermarks** is a rule pack plus a skill. Once it is installed, the model has to write like a person and treat AI-sourced prose as watermarked.

Five layers:

1. **Banned AI patterns** — pathos, sales language, vague sources, “not only X but Y,” synonym cycling, funnel templates, emoji, chatbot leftovers (`Hope this helps!`).
2. **Human writing** — jagged sentence length, lopsided paragraphs, named agents, a real stance when the text is judging something, contractions, concrete endings. Small imperfections, used sparingly. Never fake typos.
3. **Per-piece variation** — no two pieces in one session share a structure.
4. **Editorial pass, not a costume** — cut stamps and add specifics. Do not insert typos or fake fatigue to “look human.”
5. **Anti-watermark (SynthID-Text)** — the live watermark is statistical. A reader sees nothing. No hidden Unicode. No metadata in the text. Longer text is easier to detect. Copy-paste keeps the mark. The fix is new sentences for the whole piece, not adjective-swap, not zero-width stripping.

---

## Remove AI watermarks (SynthID-Text, Claude)

People searching for “remove Claude watermark,” “SynthID-Text,” or “anti-watermark AI text” are usually looking at this:

| Claim | Reality |
|---|---|
| Hidden Unicode / zero-width characters | Not how Anthropic’s mark works. We still strip them (hygiene). That does **not** defeat SynthID. |
| Metadata in the pasted text | There isn’t any. The watermark is the words. |
| Copy-paste removes it | No. Paste keeps the word-choice path. |
| Swap synonyms / polish the draft | Usually keeps the token path. The detector still sees it. |
| Longer article | Easier to detect. The whole piece has to be rewritten, not the intro. |

What the plugin forces on AI-sourced text:

- New sentences, same facts
- Split, merge, recast — no 1:1 sentence map
- No copied run of ~6+ words in prose (quotes, code, names, numbers stay)
- One concrete word instead of near-synonym ties (`help / assist / support`) — that is where a green-list sampler wins

A keyed watermark applied by **the same model you are running** cannot be stripped from that model’s own tokens. The rewrite breaks a watermark that arrived in the **source**.

---

## Files: images, PDF, HTML

When the agent writes a PNG, JPEG, WebP, GIF, SVG, PDF, HTML, Markdown, or DOCX, it must run the bundled cleaner before handing the file over. Generators stamp C2PA / EXIF / XMP / `<meta name="generator">` / PDF Producer at write time. Leaving the file as-is keeps that stamp.

```
python3 skills/anti-watermarks/scripts/clean_file.py --in-place path/to/file
```

Python 3.10+, no extra packages. Inspect without writing: `--inspect`. JSON report: `--json`.

| Format | What it strips |
|---|---|
| PNG / JPEG / WebP / GIF | C2PA chunks, EXIF, XMP, text comments, generator fields |
| SVG / HTML | `<metadata>`, generator `<meta>`, C2PA `<link>`, AI comments, invisible Unicode |
| Markdown / text | invisible Unicode, bidi, curly quotes |
| PDF | `/Producer` `/Creator` `/Author`; full strip if `exiftool` + `qpdf` are on PATH |
| DOCX / ODT | creator / Application fields in package metadata |

This is file hygiene. It does not remove a statistical text watermark (still rewrite the prose) and it does not remove pixel-domain SynthID in an image. PDF without `exiftool`+`qpdf` is a best-effort blank of the info dictionary. Do not market the result as proof the file is human-made.

---

## Humanize ChatGPT, Claude, Gemini, and Copilot text

Use it when you need:

- an **AI humanizer** for blog posts, docs, emails, essays
- **undetectable AI writing** in the sense of no template, no banned vocabulary, no symmetric paragraphs
- an **anti-watermark writer** for text that may carry SynthID-Text
- rules that fire inside **Grok**, **Codex**, **Claude Code**, **Cursor**, **GitHub Copilot**, **Cline**, **Windsurf**, **Gemini CLI**, or **Devin** — not a separate web app you paste into

It is not a promise that GPTZero, Originality.ai, Turnitin, or any named detector will always return “human.” Those tools change. The plugin attacks the actual tells: style fingerprints and statistical word-choice marks in the source.

---

## Languages

Language-independent. English, Polish, German, Spanish, Japanese, or anything else the user is writing. It does not translate unless asked.

Before every rewrite the model derives a local rule sheet (transitions, brochure words, chatbot leftovers, spoken forms). English and Polish catalogs are starters. If the language is missing, it creates the sheet on the spot.

---

## Supported tools

| Tool | File | Where it goes |
|------|------|---------------|
| Grok | `.grok/skills/anti-watermarks/` | Repo skill, or `~/.grok/skills/` / `grok plugin install` |
| Codex | `AGENTS.md` + `.codex/skills/anti-watermarks/` | Project root + Codex skills dir (also `~/.agents/skills/`) |
| Claude (CLI / Desktop) | `CLAUDE.md` | Project root |
| Claude Code plugin | `.claude-plugin/plugin.json` + `skills/` | Install as a plugin |
| Gemini CLI | `GEMINI.md` | Project root |
| Cursor | `.cursorrules` | Project root |
| Cline | `.clinerules` | Project root |
| Windsurf | `.windsurfrules` | Project root |
| GitHub Copilot | `.github/copilot-instructions.md` | `.github/` in your repo |
| Devin CLI | `.devin-plugin/plugin.json` + `skills/` | Install as a Devin plugin |

Machine-readable config: [`anti-watermarks.json`](anti-watermarks.json).

---

## Install as a Grok skill / plugin

The skill is at `skills/anti-watermarks/SKILL.md`. Grok also sees the repo copy under `.grok/skills/anti-watermarks/` (symlink). Invoke `/anti-watermarks`.

User-global (every project):

```bash
./install-skill.sh
# or:
mkdir -p ~/.grok/skills
ln -sfn "$(pwd)/skills/anti-watermarks" ~/.grok/skills/anti-watermarks
```

As a Grok plugin:

```bash
grok plugin install wonders4you/AI-Undetectable-Writer--Anti-Watermarks --trust
# local checkout:
grok plugin install . --trust
```

Confirm with `grok inspect`. New session if the slash menu is stale.

---

## Upload to claude.ai (Customize → Skills)

Do **not** drop `SKILL.md` or `CLAUDE.md` onto the upload box. Claude wants a **zip of the skill folder**. The folder name must match `name: anti-watermarks`. Frontmatter may only contain `name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools` — extra keys (Grok's `when-to-use`, `argument-hint`, `triggers`) make the uploader say the file has no YAML frontmatter.

From the repo root:

```bash
python3 - <<'PY'
from pathlib import Path
import zipfile
root, skill = Path('.'), Path('skills/anti-watermarks')
out = Path('anti-watermarks.zip')
if out.exists():
    out.unlink()
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for p in skill.rglob('*'):
        if p.is_file() and p.name != 'test_clean_file.py' and '__pycache__' not in p.parts:
            z.write(p, Path('anti-watermarks') / p.relative_to(skill))
print(out.resolve())
PY
```

The zip must look like this:

```
anti-watermarks.zip
└── anti-watermarks/
    ├── SKILL.md
    └── scripts/clean_file.py
```

Then: Claude → Customize → Skills → Upload → choose `anti-watermarks.zip`.

---

## Install as a Codex skill

Codex reads `AGENTS.md` (same rules as `CLAUDE.md`) and skills under `.codex/skills/` or `~/.codex/skills/` / `~/.agents/skills/`.

```bash
./install-skill.sh
# or:
mkdir -p ~/.codex/skills ~/.agents/skills
ln -sfn "$(pwd)/skills/anti-watermarks" ~/.codex/skills/anti-watermarks
ln -sfn "$(pwd)/skills/anti-watermarks" ~/.agents/skills/anti-watermarks
cp AGENTS.md /path/to/your/project/AGENTS.md
```

In Codex: `$anti-watermarks` or `/skills`.

---

## Install as a Claude plugin

The skill lives at `skills/anti-watermarks/SKILL.md`.

```
/anti-watermarks:anti-watermarks [paste or path to AI text]
```

From a Claude Code marketplace, add the repo as a plugin source. Locally, symlink or copy the folder into your Claude plugins directory. For per-project rules without the plugin system, copy `CLAUDE.md` into the project root.

---

## Install as a Devin plugin

```bash
devin plugins install ./anti-watermarks
```

```
/anti-watermarks:anti-watermarks [paste or path to AI text]
```

Local installs are linked, so skill edits apply on the next session.

---

## Install for Cursor, Copilot, Cline, Windsurf

### Codex / AGENTS.md

```bash
cp AGENTS.md /path/to/your/project/AGENTS.md
```

### Gemini CLI

```bash
cp GEMINI.md /path/to/your/project/GEMINI.md
```

### Claude

```bash
cp CLAUDE.md /path/to/your/project/CLAUDE.md
```

### Cursor

```bash
cp .cursorrules /path/to/your/project/.cursorrules
```

### Cline

```bash
cp .clinerules /path/to/your/project/.clinerules
```

### Windsurf

```bash
cp .windsurfrules /path/to/your/project/.windsurfrules
```

### GitHub Copilot

```bash
mkdir -p /path/to/your/repo/.github
cp .github/copilot-instructions.md /path/to/your/repo/.github/copilot-instructions.md
```

### Global install

```bash
./install-skill.sh
```

- **Grok:** `~/.grok/skills/anti-watermarks`
- **Codex:** `~/.codex/skills/anti-watermarks` and `~/.agents/skills/anti-watermarks`
- **Claude:** `~/.claude/CLAUDE.md` and `~/.claude/skills/anti-watermarks`
- **Cursor:** `~/.cursor/cursor.rules` and `~/.cursor/skills/anti-watermarks`
- **Cline:** `~/.cline/cline.rules`
- **Windsurf:** global rules in settings
- **Devin:** `~/.config/devin/skills/anti-watermarks/SKILL.md`

---

## AI writing patterns the rules ban

Full list is in the rule files. Short version:

- **Content** — inflated significance, name-dropping, shallow “-ing” analysis, sales language, vague sources, fake ranges (“from X to Y”), generic upbeat endings, answering objections nobody raised
- **Language** — uniform sentence length, AI vocabulary (`delve`, `leverage`, `utilize`, `landscape`, `testament`, `showcasing`), “serves as / boasts,” “not only X but Y,” forced triples, filler (`in order to`), fake-precise numbers, synonym cycling
- **Structure** — symmetric paragraphs, `moreover / furthermore / additionally`, robotic openers, perfect hooks, meta-commentary, em-dash overuse, funnel templates (hook → three points → takeaway)
- **Formatting** — over-bolding, Title Case headings, emoji, curly quotes, hidden Unicode
- **Tone** — “Hope this helps!”, “Great question!”, anecdotes that always come with a moral

What they require: jagged length, concrete details, named agents, repeated key words instead of synonym hunts, natural contractions, endings that do not restate the thesis.

---

## FAQ

**Is this an AI humanizer?**  
Yes. It humanizes AI text inside the tools you already use.

**Does it remove AI watermarks?**  
It breaks **SynthID-Text / Claude-style statistical watermarks** in source text by writing new sentences. For files it writes (PNG, PDF, HTML, …) it strips C2PA / EXIF / generator metadata and invisible Unicode. Unicode strip alone is not enough for text. Pixel-domain image marks stay.

**Will copy-pasted Claude text still be watermarked?**  
The paste still has the mark. Run it through this rewrite. Do not just tidy adjectives.

**Does it work in Polish / languages other than English?**  
Yes. Same pass. Local stamps, not an English word list.

**Is it a GPTZero bypass?**  
It removes the fingerprints those classifiers train on. It does not guarantee a score from any named detector.

---

## Repository layout

```
anti-watermarks/
├── .claude-plugin/plugin.json
├── .devin-plugin/plugin.json
├── .github/copilot-instructions.md
├── .grok/skills/anti-watermarks/     → skills/anti-watermarks
├── .codex/skills/anti-watermarks/    → skills/anti-watermarks
├── skills/anti-watermarks/SKILL.md
├── skills/anti-watermarks/scripts/clean_file.py
├── AGENTS.md
├── GEMINI.md
├── CLAUDE.md
├── install-skill.sh
├── .clinerules
├── .cursorrules
├── .windsurfrules
├── LICENSE
├── README.md
└── anti-watermarks.json
```

---

## License

MIT — see [LICENSE](LICENSE).

Copyright (c) 2026 Tomasz Urban — http://wonders4you.com
