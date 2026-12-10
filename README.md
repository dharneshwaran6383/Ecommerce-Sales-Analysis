# Ecommerce Sales Analysis

This is a practice project where I analysed 100,000 online store orders from January 2023 to December 2025. I wanted to find out how much money the store really kept after refunds and cancellations, which countries and marketing channels bring in the most revenue, and how big the refund problem is. I used Python, SQL, Excel and Power BI.

## The data
One table with 100,000 orders and 15 columns: order status, country, acquisition channel, customer segment, units, subtotal, tax, shipping, payment, refund and net revenue. There were no missing values and no duplicate orders, so the cleaning was mostly fixing the date column and adding year and month columns.

One thing I noticed early: cancelled orders still show a subtotal but the payment is 0. So I used net revenue (payment minus refunds) for every revenue number instead of subtotal.

## What I did
1. Python: cleaned the dates, worked out the main numbers (revenue, refund rate, average order value) and made charts.
2. SQL: loaded the clean data into MySQL and wrote 7 queries, including revenue by country and channel, monthly change using LAG, and a ranking of top customers.
3. Excel: made a summary sheet of the main numbers.
4. Power BI: built a dashboard with cards, charts and a year filter.

## What I found
- Net revenue was about 60.07 million over the three years, and the average order value was about 619.
- Revenue was almost flat: 19.94M in 2023, 20.03M in 2024 and 20.10M in 2025.
- The US brings 63.7% of revenue, but that is because it has 63.8% of the orders. The average order is about 600 in every country, so US customers don't spend more per order.
- Organic is the biggest channel (30.3% of revenue), then paid search (25.2%) and paid social (19.6%). Order values are similar across channels, so the difference comes from how many orders each one brings.
- 5.34% of the money paid was refunded. 8.15% of orders that were not cancelled were refunded or partly refunded, and 2.98% of all orders were cancelled.
- March 2023 was the best month (about 1.82M) and February 2023 was the weakest (about 1.54M).
- 96.3% of the 19,868 customers ordered more than once.

## Dashboard
![Sales overview](powerbi_overview.png)

Dashboard file: [ecommerce_dashboard.pbix](data/ecommerce_dashboard.pbix) (needs Power BI Desktop to open)
PDF version: [ecommerce_dashboard.pdf](data/ecommerce_dashboard.pdf)

## Python
![Monthly revenue](monthly_revenue.png)
![Revenue by country](revenue_by_country.png)
![Revenue by channel](revenue_by_channel.png)
![Orders by status](order_status.png)

Notebook: [ecommerce_analysis.ipynb](data/ecommerce_analysis.ipynb)

## SQL
![Revenue by country](sql_revenue_by_country.png)

Queries: [02_analysis_queries.sql](data/02_analysis_queries.sql)

## Excel
![Excel summary](excel_summary.png)

## What I learned
I got better at using window functions like LAG and RANK in SQL, and at writing simple DAX measures in Power BI.

## Files
Raw and cleaned data, the notebook, SQL files, the Excel workbook and the Power BI files are in the [data](data) folder.

This is only a practice project.
