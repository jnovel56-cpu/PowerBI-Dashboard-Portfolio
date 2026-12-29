# Statistical analysis in R (sample portfolio)
library(tidyverse)
sales <- read_csv("sales.csv")
monthly <- sales %>% mutate(month=floor_date(date,"month")) %>%
  group_by(month, region) %>% summarise(revenue=sum(amount), .groups="drop")
# Correlation: discount vs quantity / profit
cor.test(sales$discount, sales$profit)
# Segment difference test + effect size mindset
t.test(profit ~ segment, data=sales %>% filter(segment %in% c("Consumer","Corporate")))
# Linear model: profit drivers
model <- lm(profit ~ sales + discount + factor(region), data=sales)
summary(model)
ggplot(monthly, aes(month, revenue, colour=region)) + geom_line() + geom_smooth(se=FALSE) +
  labs(title="Monthly revenue trend by region", y="Revenue")
# Insight: report confidence intervals, not only p-values; check residuals.
