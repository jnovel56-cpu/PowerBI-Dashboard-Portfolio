"""Finance MIS analysis with pandas (sample portfolio project).
Computes profitability, variance vs target, segment mix and expense ratios."""
import pandas as pd

def kpi_summary(df):
    revenue, cogs = df["revenue"].sum(), df["cogs"].sum()
    gross = revenue - cogs
    return {"revenue": revenue, "gross_profit": gross,
            "gross_margin_pct": round(100*gross/revenue, 2) if revenue else 0}

def variance_vs_target(actual, target):
    return {"actual": actual, "target": target,
            "variance": actual-target,
            "variance_pct": round(100*(actual-target)/target, 2) if target else None}

def segment_mix(df):
    s = df.groupby("segment")["revenue"].sum()
    return (100*s/s.sum()).round(1).sort_values(ascending=False)

def expense_ratios(expenses: pd.Series, revenue: float):
    return (100*expenses/revenue).round(2).sort_values(ascending=False)

if __name__ == "__main__":
    df = pd.read_csv("finance.csv")  # date, segment, revenue, cogs, expenses
    print(kpi_summary(df)); print(segment_mix(df))
