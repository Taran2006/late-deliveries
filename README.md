# Do late deliveries get worse reviews?

This project looks at 96,470 delivered orders from Olist, an online store in Brazil. Do late orders get worse reviews, and which products arrive late most often?

**Yes, much worse:** late orders average 2.27 stars out of 5 and on-time orders average 4.29, and audio products run late most often, at 11.8%.

![Power BI page: 6.8% of orders came late, and late orders average 2.27 stars against 4.29 for on-time orders](report/report_page.png)

Only 6.8% of orders came late, but they came in waves. November 2017, February 2018 and March 2018 had 22% of the orders and 48% of the late ones.

**Open this first:** [report/findings.md](report/findings.md) has the test result and a chart of the stars each group gave.

## How it was done

1. **Load:** Python puts Olist's nine tables into one SQLite database, and SQL checks them for missing dates and repeats ([01](code/01_load_tables.py), [02](code/02_check_tables.sql)).
2. **Join:** SQL joins the orders to their reviews and marks each order late or on time ([03](code/03_join_counts.sql), [04](code/04_late_orders.sql), [05](code/05_check_late_orders.sql)). An order is late when it arrives after the day the customer was promised.
3. **Test:** a t-test in R puts the gap at 2.02 stars (95% confidence interval 1.98 to 2.06), and a Wilcoxon test agrees ([06](code/06_save_csv.py), [07](code/07_compare_scores.R), [08](code/08_review_timing.sql)).
4. **Rank:** SQL finds the product types that run late most often, leaving out types with fewer than 300 orders ([09](code/09_order_types.sql), [10](code/10_save_order_types.py), [11](code/11_report_numbers.sql)).
5. **Show:** one Power BI page brings it together, with every number checked against SQL ([12](code/12_power_bi_page.md)).

## What it can't prove

- **That being late caused the low scores.** Late orders may also differ in other ways, such as the seller, the product or how far they had to travel.
- **What people thought once a late order came.** 70% of the reviews on late orders were written before the order arrived.
- **That audio is really the worst.** It has only 348 orders, so a few late ones change its rate a lot.

## Data and tools

- **Data:** the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle, shared by Olist under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) licence. The data isn't copied here, and the Power BI file is left out because it holds part of it. The charts are made from this data and shared under the same licence.
- **Tools:** SQL (SQLite), Python (pandas), R (tidyverse), Power BI, and Claude, which wrote the code. This is a solo project.
- **To run it:** put the nine CSV files in `data/original`, then run the files in `code` in order. In DB Browser for SQLite, press Write Changes after 04 and 09 to save the new tables.
