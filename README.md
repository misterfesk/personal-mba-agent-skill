# The Personal MBA — Agent Skill Library

> Give your AI agent a complete business education. 270 mental models from Josh Kaufman's *The Personal MBA*, structured for machine consumption.

## What Is This?

This repository contains every business concept from [*The Personal MBA*](https://personalmba.com/) by Josh Kaufman, organized as a structured, navigable knowledge base designed for **AI agents and LLMs**.

When your agent loads this skill, it gains instant access to:

- **Value Creation** (40 concepts) — what to build and why
- **Marketing** (21 concepts) — how to attract attention and build demand
- **Sales** (20 concepts) — how to turn prospects into customers
- **Value Delivery** (16 concepts) — how to satisfy customers and build systems
- **Finance** (32 concepts) — how to measure, price, and sustain profitability
- **The Human Mind** (24 concepts) — how people think, decide, and act
- **Working With Yourself** (34 concepts) — productivity, decisions, energy management
- **Working With Others** (27 concepts) — communication, influence, leadership
- **Understanding Systems** (17 concepts) — how businesses actually work
- **Analyzing Systems** (17 concepts) — measurement, metrics, and rigorous analysis
- **Improving Systems** (22 concepts) — optimization, process improvement, resilience

**270 concepts total.** Each one is a standalone JSON file containing the definition, mechanism, examples, diagnostic questions, and connections to related concepts.

## Why Use This?

### For AI Agent Users

Your agent's business advice is only as good as its knowledge. Most LLMs have surface-level business knowledge mixed with hallucination-prone gaps. This skill gives your agent a **verified, structured, cross-referenced** foundation in business fundamentals.

When your agent has this skill loaded, it can:

- Analyze your business using proven frameworks (not vibes)
- Diagnose problems using the right mental models
- Recommend strategies grounded in established business theory
- Cross-reference related concepts to avoid tunnel vision
- Ask you the right diagnostic questions before giving advice

### For Developers

- **JSON-native** — parse with any language, no dependencies
- **Consistent schema** — every concept has the same 6 fields
- **Navigable hierarchy** — chapters → subdirectories → individual concepts
- **Self-contained** — no API calls, no external dependencies, works offline

## Quick Start

### Option 1: Hermes Agent (One Command)

```bash
curl -sSL https://raw.githubusercontent.com/misterfesk/personal-mba-agent-skill/main/install.sh | bash
```

This copies the skill into `~/.hermes/skills/research/personal-mba/` so your agent can load it with `skill_view(name='personal-mba')`.

### Option 2: Manual Install (Any Agent)

```bash
git clone https://github.com/misterfesk/personal-mba-agent-skill.git
```

Then point your agent at `skills/` as a knowledge directory, or load concepts individually.

### Option 3: Just the Concepts

If you just want the JSON files for your own tooling:

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/misterfesk/personal-mba-agent-skill.git
cd personal-mba-agent-skill
git sparse-checkout set skills
```

## How to Use With Your Agent

See **[AGENTS.md](AGENTS.md)** for the complete guide. Quick version:

1. **Install** the skill (see above)
2. **Load it** — tell your agent: "load the personal-mba skill"
3. **Ask business questions** — your agent now has 270 business frameworks to draw from
4. **Use diagnostic mode** — ask: "Analyze my business using the 5 Parts of Every Business framework"

## Concept Format

Every concept follows this JSON schema:

```json
{
  "concept_title": "The 5 Parts of Every Business",
  "core_definition": "A business is a repeatable process that...",
  "underlying_mechanism": "Five interdependent processes, each flowing...",
  "concrete_examples": [
    "A venture that doesn't create value = hobby",
    "A venture that doesn't attract attention = flop"
  ],
  "diagnostic_questions": [
    "What are the five core processes?",
    "Can you describe or diagram them in detail?"
  ],
  "system_dependencies": [
    "Value Creation", "Marketing", "Sales",
    "Value Delivery", "Finance"
  ]
}
```

## Agents.md vs SKILL.md

| File | Audience | Purpose |
|---|---|---|
| `README.md` | Humans | What, why, how to install |
| `AGENTS.md` | AI agents | How to use the skill, when to load it, integration patterns |
| `SKILL.md` | Hermes Agent | Hermes-compatible skill definition (YAML frontmatter + usage instructions) |

## Important: This Is NOT the Book

This repository contains **structured summaries** of concepts from the book's companion website. It is designed as a reference tool for AI agents — not a replacement for the book.

**The book contains far more:** detailed explanations, real-world case studies, actionable exercises, and the narrative framework that ties all these concepts together. These JSON files are the skeleton; the book is the full body.

👉 **[Buy The Personal MBA](https://personalmba.com/#buy)** to get the complete education.

## Legal

- **Original concepts:** Copyright (c) Josh Kaufman. Used here as publicly available educational summaries from [personalmba.com](https://personalmba.com/).
- **This repository's structure/schema:** [CC BY-NC-SA 4.0](LICENSE.md)
- **Non-commercial:** You may not use this for commercial purposes. We want you to buy the book.
- Full details: [LICENSE.md](LICENSE.md)

## Contributing

Found an error in a concept definition? Missing a cross-reference? See [CONTRIBUTING.md](CONTRIBUTING.md).

Please do NOT submit PRs adding full book content — that would violate copyright. Keep contributions to:
- Corrections of extraction errors
- Additional diagnostic questions
- Better cross-references between concepts
- Documentation improvements

## Credits

- **Josh Kaufman** — author of *The Personal MBA*, creator of all concepts ([personalmba.com](https://personalmba.com/))
- **misterfesk** — extraction, structuring, and agent integration

---

*"Business is not that complicated. The fundamentals are simple and straightforward — if you take the time to learn them."* — Josh Kaufman
