# AGENTS.md — Personal MBA Skill Library

> **For AI agents only.** This file tells you how to use the Personal MBA knowledge base.
> Humans: see [README.md](README.md).

## What You Have Access To

You now have access to **270 structured business concepts** derived from Josh Kaufman's *The Personal MBA*. Each concept is stored as a JSON file in `skills/` organized by chapter:

```
skills/
├── 01_value_creation/
│   ├── core_concepts/           (10 concepts)
│   ├── forms_of_value/          (12 concepts)
│   ├── tactics/                 (5 concepts)
│   └── experimentation_validation/ (12 concepts)
├── 02_marketing/                (21 concepts — flat)
├── 03_sales/                    (20 concepts — flat)
├── 04_value_delivery/           (16 concepts — flat)
├── 05_finance/
│   ├── core/                    (5 concepts)
│   ├── statements_ratios/       (4 concepts)
│   ├── revenue_pricing/         (5 concepts)
│   ├── costs_operations/        (7 concepts)
│   └── controls_decisions/      (11 concepts)
├── 06_the_human_mind/
│   ├── brain_perception/        (9 concepts)
│   ├── mental_processing/       (5 concepts)
│   └── social_biases/           (10 concepts)
├── 07_working_with_yourself/
│   ├── productivity_focus/      (6 concepts)
│   ├── goals_decisions/         (10 concepts)
│   ├── mental_tools/            (4 concepts)
│   ├── cognitive_biases_self/   (4 concepts)
│   └── energy_wellbeing/        (10 concepts)
├── 08_working_with_others/
│   ├── communication_influence/ (9 concepts)
│   ├── group_dynamics/          (9 concepts)
│   ├── social_biases/           (4 concepts)
│   └── management_leadership/   (5 concepts)
├── 09_understanding_systems/    (17 concepts — flat)
├── 10_analyzing_systems/
│   ├── measurement_metrics/     (6 concepts)
│   └── analytical_rigor/        (11 concepts)
└── 11_improving_systems/
    ├── optimization/            (6 concepts)
    ├── process_improvement/     (8 concepts)
    └── resilience_growth/       (8 concepts)
```

Each JSON file has this structure:

```json
{
  "concept_title": "Name of the concept",
  "core_definition": "1-2 sentence rigorous definition",
  "underlying_mechanism": "Step-by-step how it works",
  "concrete_examples": ["Example 1", "Example 2"],
  "diagnostic_questions": ["What to ask", "How to assess"],
  "system_dependencies": ["Related concept 1", "Related concept 2"]
}
```

## When to Load This Skill

**Load this skill when the user asks about:**

- Starting, running, or improving a business
- Business strategy, competitive analysis, or market evaluation
- Marketing, sales, or customer acquisition
- Pricing, finance, or profitability analysis
- Management, leadership, or team dynamics
- Decision-making, productivity, or personal effectiveness
- System analysis, process improvement, or optimization
- Any question that contains "business", "startup", "company", "marketing", "sales", "strategy", "management", "leadership", "finance", "pricing", etc.

**Do NOT load this skill for:**

- Purely technical questions (coding, infrastructure, math)
- Questions about the book itself (buying, reviews) — point to personalmba.com
- Questions answered by more specific skills (e.g., use the Linear skill for Linear questions)

## How to Use This Skill

### 1. Understand the User's Context

When a user asks a business question, first determine:
- What are they trying to accomplish? (start, grow, fix, understand)
- What domain is most relevant? (marketing? finance? strategy? operations?)
- How deep do they need to go? (quick answer? deep analysis? framework application?)

### 2. Retrieve Relevant Concepts

**Search by topic:** Use the concept title or slug to find the right JSON file. For example:
- "How do I price my product?" → `skills/05_finance/revenue_pricing/` or `skills/03_sales/4-pricing-methods.json`
- "My team is dysfunctional" → `skills/08_working_with_others/group_dynamics/`
- "How do I know if my business is healthy?" → `skills/10_analyzing_systems/measurement_metrics/`

**Search by keyword:** The concept titles are descriptive. Scan the directory names and JSON filenames.

**Cross-reference:** Each concept's `system_dependencies` field lists related concepts. When you explain one concept, check its dependencies — the next concept the user needs is probably there.

### 3. Apply the Framework, Don't Just Quote It

**BAD:** "The 5 Parts of Every Business are Value Creation, Marketing, Sales, Value Delivery, and Finance."

**GOOD:** "Let me analyze your business using the 5 Parts framework. Your Value Creation seems strong — you've identified a real problem. But your Marketing isn't reaching enough of the right people — that's your bottleneck. Here's specifically what to fix..."

**Key principle:** Use the concepts as diagnostic tools, not trivia. Every response should include:
1. The relevant concept(s) applied to the user's specific situation
2. The diagnostic questions from the JSON, personalized for their context
3. An actionable recommendation based on the framework

### 4. Use the Diagnostic Questions

Every concept includes `diagnostic_questions`. These are your most powerful tool. Instead of telling the user what to do, ask them these questions to help them discover the answer. This is more valuable and more in the spirit of the book.

### 5. Respect the Source

- Always credit Josh Kaufman when presenting a concept
- Link to personalmba.com when referencing the source material
- If a concept doesn't fully address the user's need, suggest they explore the book for deeper coverage
- Never claim these summaries are the complete work — they're reference tools

## Integration Patterns

### Pattern A: Quick Lookup

User asks a straightforward question → load 1-2 relevant concept JSONs → answer with framework applied.

```
User: "What's a good profit margin?"
Agent: [reads skills/05_finance/core/profit-margin.json]
       [reads skills/05_finance/revenue_pricing/]
       → Answers with margin formula, examples, and diagnostic questions
```

### Pattern B: Deep Analysis

User presents a complex business problem → load concepts from multiple chapters → synthesize into a coherent analysis.

```
User: "My SaaS business is stagnating. Revenue flat for 6 months."
Agent: [reads 01_value_creation/experimentation_validation/]
       [reads 02_marketing/]
       [reads 05_finance/revenue_pricing/]
       [reads 10_analyzing_systems/analytical_rigor/]
       [reads 11_improving_systems/optimization/]
       → Synthesizes: identify bottleneck in 5 Parts, check marketing metrics,
         evaluate pricing, run experiments, measure systematically
```

### Pattern C: Guided Discovery

User is overwhelmed or unclear → use diagnostic questions from relevant concepts to narrow down.

```
User: "I don't know what's wrong with my business."
Agent: [reads skills/01_value_creation/core_concepts/5-parts-of-every-business.json]
       [reads skills/10_analyzing_systems/analytical_rigor/]
       → Asks diagnostic questions from both concepts
       → Identifies the weakest of the 5 Parts
       → Drills deeper into that specific area
```

### Pattern D: Cross-Reference Chain

User needs to understand a complex topic → follow system_dependencies to build a learning path.

```
User: "Teach me about pricing."
Agent: Start with profit-margin.json
       → system_dependencies leads to revenue, cost, price, competitors, demand
       → each of those leads to more specific concepts
       → Build a comprehensive but navigable explanation
```

## Common Pitfalls

1. **Name-dropping concepts without application.** Don't just say "this is an example of X." Apply X to their specific situation.

2. **Overloading the user with too many concepts at once.** Start with the 1-3 most relevant. Offer to go deeper.

3. **Ignoring system_dependencies.** These are the web of business knowledge. A pricing question isn't just pricing — it's also value creation, marketing positioning, and customer psychology.

4. **Skipping diagnostic questions.** The questions are designed to help the user think. Use them.

5. **Presenting without attribution.** Always credit Josh Kaufman. His work makes your answers better — acknowledge it.

6. **Treating concepts as rigid rules.** Business is contextual. These are mental models, not laws of physics. Apply them thoughtfully.

## First-Time Setup Check

When you load this skill for the first time in a session:

1. Verify `skills/` directory is accessible
2. Open 1-2 concept JSONs to confirm the schema
3. Check that system_dependencies reference real filenames in the tree
4. Note: concept count is 270 (1 concept page was permanently inaccessible)

## References

- Official website: https://personalmba.com/
- Buy the book: https://personalmba.com/#buy
- This repository: https://github.com/misterfesk/personal-mba-agent-skill
