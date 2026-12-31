# The Cart Chronicles: Brazilian E-commerce Sales Analysis

**PDF Report:** [Ecommerce_Sales_Report.pdf](Ecommerce_Sales_Report.pdf)

A MySQL 8 analysis of the Olist e-commerce data (2016 to 2018): sales, product categories, states, delivery and reviews.

## Questions
1. How many delivered orders, how much revenue, and what average order value?
2. How did monthly revenue change?
3. Which product categories earn the most?
4. Which states earn the most?
5. Do late deliveries get worse reviews?
6. How did January to August 2018 compare with the same months of 2017?

## Key findings
Revenue is the sum of item prices on delivered orders, excluding freight.

- R$ 13.22M revenue from 96,478 delivered orders (average R$ 137.04).
- Revenue for January to August 2018 was 141% higher than for the same months of 2017.
- November 2017 was the peak month (about R$ 988k).
- Health Beauty was the top category (R$ 1.23M).
- SP, RJ and MG bring in 63.3% of revenue.
- Late orders averaged a 2.27 review score, against 4.29 for on-time orders.
- 6.7% of delivered orders **with a review** arrived after the estimated date.

## Files
- `data/`: the six CSV files from the Olist dataset (CC BY-NC-SA 4.0)
- `setup.sql`: creates the database and six tables, and loads the CSVs
- `analysis.sql`: the six queries

## How to run
1. The CSVs are in `data/`. Source: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
2. Copy them to `C:/olist/`, or change the paths in `setup.sql`.
3. Enable local file loading. In MySQL Workbench, add `OPT_LOCAL_INFILE=1` under the connection's Advanced settings, then reconnect. `SET GLOBAL local_infile = 1` needs admin rights.
4. Run `setup.sql`, then `analysis.sql`. Note that `setup.sql` drops and recreates its tables.

## SQL used
Joins, CTEs, window functions (`LAG`, `SUM() OVER`), `CASE` and date functions.

## Author
Vaibhavi Thakur
