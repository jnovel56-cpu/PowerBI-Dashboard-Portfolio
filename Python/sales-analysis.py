"""Sales analysis with pandas (sample portfolio project)."""
import pandas as pd

def monthly_summary(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df['month'] = pd.to_datetime(df['date']).dt.to_period('M')
    return (df.groupby(['month', 'region'])['amount']
              .agg(['sum', 'count', 'mean'])
              .rename(columns={'sum': 'revenue', 'count': 'orders', 'mean': 'avg_order'})
              .reset_index())

if __name__ == '__main__':
    data = pd.read_csv('sales.csv')
    print(monthly_summary(data))
