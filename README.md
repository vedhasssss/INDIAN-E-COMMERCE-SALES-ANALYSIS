# Indian E-Commerce Sales Analysis (SQL + Excel + Power BI)

End-to-end business analysis of an Indian e-commerce dataset (250,000 sales records, multi-table) from a business analyst's point of view. SQL handles extraction and analysis, Excel handles quick exploration, and Power BI presents the findings.

**Dataset:** [Indian E-Commerce Sales Analytics Dataset (Kaggle)](https://www.kaggle.com/datasets/jatinkhandelwal112/indian-e-commerce-sales-analytics-dataset)

## Business Questions

1. **Sales performance:** total revenue (gross vs net of returns/cancellations), monthly/quarterly trend, MoM growth, seasonality (Diwali, sale events)
2. **Customers:** RFM segmentation (Champions, Loyal, At Risk, Lost), repeat purchase rate, top spenders
3. **Geography:** top cities/states by revenue, conversion %, revenue per customer, untapped markets
4. **Products:** best sellers, worst sellers, slow movers (DENSE_RANK)
5. **Discounts:** do higher discounts lift volume, or just reduce margin?

## Tools

| Tool | Used for |
|------|----------|
| MySQL | Cleaning, joins, aggregations, window functions |
| Excel | Pivot tables, quick charts, sanity checks |
| Power BI | Interactive dashboard (KPIs, trends, segments) |

## SQL Concepts Used

- `JOIN` (INNER, LEFT, RIGHT), `GROUP BY`, `HAVING`
- Window functions: `LAG`, `RANK`, `DENSE_RANK`, `NTILE`
- `CASE WHEN` for bucketing and segmentation
- Views for reusable logic (e.g. RFM tables)

## Key Definitions

- **Revenue** = `Quantity * Unit_Price` (net of discount where applicable), excluding orders with status `Returned` or `Cancelled`
- **Recency** is measured against the latest order date in the dataset, not today's date
- **Untapped market** = city/state with many customers but low conversion or low revenue per customer

## Project Structure

```
.
|-- data/            # raw CSV files (not committed if large)
|-- sql/             # query files, one per business question
|-- excel/           # pivot tables and quick charts
|-- powerbi/         # .pbix dashboard
|-- images/          # dashboard screenshots
'-- README.md
```

## Key Insights

> Fill these in after running your queries.

- Revenue trend: _e.g. peaks in Oct-Nov, X% above the monthly average_
- Customers: _e.g. Champions are X% of customers but Y% of revenue_
- Geography: _e.g. top 5 states give X% of revenue; State Z is underpenetrated_
- Products: _e.g. top 10% of products generate X% of revenue_
- Discounts: _e.g. 30%+ discounts raise units by only X% while margin drops from A% to B%_

## Recommendations

- Prepare stock and campaigns 3-4 weeks before festive peaks
- Run win-back offers for "At Risk" customers
- Focus marketing on high-potential, low-penetration cities
- Cap discounts at the level where margin starts to fall sharply
- Review or clear the slowest-moving products

## How to Run

1. Download the dataset from Kaggle and load the tables into MySQL.
2. Run the scripts in `sql/` in order.
3. Export result tables to Excel or connect Power BI directly to MySQL.
4. Open the dashboard in `powerbi/`.

## Author

**Vedhas Shinde**, Mumbai, India
Email: shindevedhasp@gmail.com
