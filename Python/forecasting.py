"""Simple, explainable forecasting for MIS (sample).
Moving average + linear trend; always report error (MAPE) with forecast."""
import numpy as np, pandas as pd

def moving_average_forecast(series, window=3, periods=3):
    return [round(series.tail(window).mean(), 2)]*periods

def linear_trend_forecast(series, periods=3):
    x = np.arange(len(series)); slope, intercept = np.polyfit(x, series, 1)
    future = intercept + slope*np.arange(len(series), len(series)+periods)
    return [round(v, 2) for v in future], round(slope, 2)

def mape(actual, predicted):
    actual, predicted = np.array(actual, float), np.array(predicted, float)
    return round(100*np.mean(np.abs((actual-predicted)/actual)), 2)

if __name__ == "__main__":
    monthly = pd.Series([98, 104, 121, 112, 118, 135])  # sample revenue
    print("MA forecast:", moving_average_forecast(monthly))
    print("Trend forecast, monthly slope:", linear_trend_forecast(monthly))
# Insight: for seasonal finance data, compare naive, MA and trend on
# back-tested MAPE before trusting any forecast in a board pack.
