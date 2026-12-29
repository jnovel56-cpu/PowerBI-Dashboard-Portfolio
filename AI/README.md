# 🤖 AI Fundamentals for Data Analysts

How I use AI (Claude & ChatGPT) professionally in Finance MIS and Data Analytics — as a productivity multiplier, always with human verification of numbers.

## Core concepts
| Concept | What it means | Analyst use |
|---|---|---|
| **LLM** | Large language model trained on text/code | Drafting, coding, explaining, summarising |
| **Tokens & context window** | Text chunks the model reads; context = memory in a chat | Paste schemas/samples, not whole databases |
| **Prompt engineering** | Clear role + task + data + format + constraints | Reliable DAX/SQL/Excel outputs |
| **Embeddings** | Numeric meaning vectors for text | Semantic search over documents/tickets |
| **RAG** | Retrieval-Augmented Generation: search your docs, then answer with sources | Policy/SOP Q&A, report commentary with citations |
| **Agents** | AI that plans steps and uses tools | Multi-step data prep, report generation with checks |
| **Fine-tuning** | Training a model further on specific data | Usually unnecessary; prompting + RAG is enough for MIS |
| **Hallucination** | Confident but wrong output | Always verify formulas, totals and dates |

## My AI workflow principles
1. **Never paste confidential data** — use sample/anonymised rows and schemas.
2. **Specify output format** — table, DAX measure, SQL dialect, Excel version.
3. **Verify everything** — reconcile totals to source before publishing.
4. **Iterate** — ask for explanation, edge cases and a test case.
5. **Document** — save good prompts in the [prompt library](prompt-library.md).

## Where AI helps most in MIS
- DAX/SQL/Excel formula generation and debugging
- Dashboard design ideas and KPI definitions
- Variance commentary drafts from numbers I provide
- Python/R code for cleaning, forecasting and automation
- Summarising long documents, emails and meeting notes
- Learning new tools faster with examples

See: [Claude workflows](claude-workflows.md) · [ChatGPT workflows](chatgpt-workflows.md) · [Prompt library](prompt-library.md)
