"""
AI-assisted analysis pattern (sample).

Workflow: prepare a clean, anonymised summary with pandas,
then use Claude/ChatGPT to draft commentary from the summary
(never paste confidential raw data). Verify totals before use.
"""
import pandas as pd


def kpi_summary(df: pd.DataFrame) -> pd.DataFrame:
    """Monthly revenue, cost and margin summary for AI commentary."""
    df = df.copy()
    df["month"] = pd.to_datetime(df["date"]).dt.to_period("M").astype(str)
    out = (
        df.groupby(["month", "segment"])
        .agg(revenue=("revenue", "sum"), cost=("cost", "sum"))
        .reset_index()
    )
    out["gross_profit"] = out["revenue"] - out["cost"]
    out["margin_pct"] = (out["gross_profit"] / out["revenue"] * 100).round(2)
    return out


def ai_prompt(summary: pd.DataFrame) -> str:
    """Build a safe prompt from aggregated, anonymised numbers only."""
    table = summary.to_markdown(index=False)
    return (
        "You are a Finance MIS analyst. Based only on this KPI table, "
        "write variance commentary: headline, drivers, risks, next actions. "
        "Do not invent numbers.\n\n" + table
    )


if __name__ == "__main__":
    sample = pd.DataFrame(
        {
            "date": ["2026-01-05", "2026-01-20", "2026-02-03"],
            "segment": ["Consumer", "Corporate", "Consumer"],
            "revenue": [12000, 9000, 13500],
            "cost": [3000, 2600, 3200],
        }
    )
    summary = kpi_summary(sample)
    print(summary)
    print("\n--- Prompt for Claude / ChatGPT ---")
    print(ai_prompt(summary))
