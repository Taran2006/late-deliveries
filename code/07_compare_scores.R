# Do late orders get lower review scores?
# Set the working directory to the project folder before running this.

library(tidyverse)


# 1. Read the orders and check the row count

late_orders <- read.csv("data/late_orders.csv")
nrow(late_orders)


# 2. Keep the orders with a review, and name the two groups

reviewed <- late_orders %>%
  filter(!is.na(review_score)) %>%
  mutate(delivery = ifelse(late == 1, "Late", "On time"))

nrow(reviewed)


# 3. Look at each group before testing

reviewed %>%
  group_by(delivery) %>%
  summarize(
    orders = n(),
    average = mean(review_score),
    middle = median(review_score),
    spread = sd(review_score)
  )


# 4. Percent of each group that gave 1, 2, 3, 4 and 5 stars

star_counts <- reviewed %>%
  group_by(delivery, review_score) %>%
  summarize(orders = n())

star_percents <- star_counts %>%
  group_by(delivery) %>%
  mutate(percent = 100 * orders / sum(orders))

star_percents


# 5. t-test: are the two averages different?

on_time_scores <- reviewed %>%
  filter(delivery == "On time") %>%
  pull(review_score)

late_scores <- reviewed %>%
  filter(delivery == "Late") %>%
  pull(review_score)

t.test(on_time_scores, late_scores)

mean(on_time_scores) - mean(late_scores)


# 6. Second check that doesn't need normal data

wilcox.test(on_time_scores, late_scores)


# 7. Chart: percent of each group at each star rating

one_and_five <- star_percents %>%
  filter(review_score == 1 | review_score == 5)

review_chart <- ggplot(star_percents, aes(x = review_score, y = percent, fill = delivery)) +
  geom_col(position = position_dodge(width = 0.65), width = 0.6) +
  geom_text(
    data = one_and_five,
    aes(label = paste0(round(percent), "%")),
    position = position_dodge(width = 0.65),
    vjust = -0.5
  ) +
  scale_fill_manual(values = c("Late" = "#f47230", "On time" = "#c2c2c2")) +
  scale_y_continuous(
    limits = c(0, 70),
    breaks = c(0, 25, 50),
    expand = c(0, 0)
  ) +
  labs(
    title = "More than half of late orders get 1 star",
    subtitle = "Percent of late and on-time orders at each star rating",
    x = "Stars given",
    y = "Percent of orders",
    fill = NULL,
    caption = "Based on 6,381 late and 89,443 on-time Olist orders with a review, 2016 to 2018"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold"),
    legend.position = "top",
    legend.justification = "left",
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank()
  )

ggsave("charts/review_scores.png", review_chart, width = 8, height = 5.5, bg = "white")
