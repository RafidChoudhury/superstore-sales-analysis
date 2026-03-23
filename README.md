# Superstore Sales Analysis

## Project Overview
This project analyses a US retail superstore dataset containing 9,994 orders across 4 regions, 3 product categories, and 793 customers. The goal was to identify key drivers of revenue and profitability, uncover underperforming areas, and assess the impact of discounting on business performance.

**Tool:** PostgreSQL  
**Interface:** DBeaver  
**Dataset:** [Superstore Dataset - Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

---

## Business Questions
1. Which regions generate the most revenue and profit?
2. Which product categories and sub-categories are most and least profitable?
3. Are there products that are actively losing money?
4. How has sales performance trended over time?
5. Who are the most valuable customers and which segments do they belong to?
6. What is the impact of discounting on profitability?

---

## Key Findings

### 1. Regional Performance
The **West region generated the highest profit** across all four regions, making it the strongest performing area of the business. This suggests the West should be prioritised for continued investment and used as a benchmark for underperforming regions.

### 2. Category & Sub-Category Profitability
- The most profitable sub-category was **Office Supplies - Labels** with a profit margin of **44.42%** and a total profit of **$5,546.26**
- The least profitable sub-category was **Furniture - Bookcases** with a profit margin of **-8.56%** and a total loss of **-$17,725.48**
- Furniture as a whole appears to be a problematic category, with negative margins suggesting pricing or cost issues that need addressing

### 3. Loss-Making Products
**299 products** are currently generating negative profit. This is a significant finding — the business is actively losing money on a large portion of its product catalogue. Heavy discounting is likely a key contributing factor (see Finding 6).

### 4. Sales Trend Over Time
**2014 was the strongest year** for both total sales and total profit. Analysing year-on-year trends helps identify growth patterns and periods of declining performance that may warrant further investigation.

### 5. Customer Analysis
- **Sean Miller** was the top customer by total revenue
- The **Consumer segment dominated** the top 10 customers, occupying 7 out of 10 spots — suggesting individual consumers are the most valuable customer group by revenue
- The top 10 customers account for just **6.7% of total revenue**, indicating a well diversified customer base with no dangerous over-reliance on individual customers

### 6. Impact of Discounting on Profit
| Discount Tier | Avg Profit ($) |
|---------------|---------------|
| Low (0-20%)   | 71.56         |
| No Discount   | 66.90         |
| Medium (21-40%) | 19.84       |
| High (40%+)   | -107.65       |

Orders with **no or low discounts generated the highest average profit**, while heavily discounted orders (40%+) produced an average loss of **-$107.65 per order**. This strongly suggests the current discounting strategy is damaging profitability and should be reviewed.

---

## Business Recommendations
1. **Review the Furniture category** — negative profit margins, particularly in Bookcases, suggest this category needs repricing or cost restructuring
2. **Reduce high discount activity** — orders with discounts above 40% are losing money on average and should be capped or eliminated
3. **Investigate the 299 loss-making products** — identify whether losses are driven by discounting, pricing, or high product costs and take corrective action
4. **Replicate the West region's success** — understand what is driving stronger performance in the West and apply those practices to other regions

---

## SQL Queries
All queries used in this analysis can be found in [`superstore_analysis.sql`](./superstore_analysis.sql)

---

## Author
**Rafid Choudhury**
