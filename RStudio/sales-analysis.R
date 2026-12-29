# Sales analysis with tidyverse (sample portfolio script)
library(tidyverse)

sales <- read_csv("sales.csv") %>%
  mutate(order_date = as.Date(order_date),
         month = floor_date(order_date, "month"))

# Monthly revenue by region
monthly <- sales %>%
  group_by(month, region) %>%
  summarise(revenue = sum(amount, na.rm = TRUE),
            orders = n(),
            avg_order = mean(amount, na.rm = TRUE),
            .groups = "drop")

# Segment mix (% of total)
segment_mix <- sales %>%
  group_by(segment) %>%
  summarise(revenue = sum(amount, na.rm = TRUE)) %>%
  mutate(share_pct = 100 * revenue / sum(revenue))

# Top 10 customers
top_customers <- sales %>%
  group_by(customer) %>%
  summarise(revenue = sum(amount, na.rm = TRUE)) %>%
  slice_max(revenue, n = 10)

# Charts
ggplot(monthly, aes(month, revenue, colour = region)) +
  geom_line(linewidth = 1) +
  geom_point() +
  labs(title = "Monthly Revenue by Region", x = NULL, y = "Revenue") +
  theme_minimal()

ggplot(segment_mix, aes(reorder(segment, share_pct), share_pct, fill = segment)) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  labs(title = "Revenue Share by Segment (%)", x = NULL, y = "%") +
  theme_minimal()

print(monthly); print(segment_mix); print(top_customers)
