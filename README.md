# Superstore Sales & Profit Analysis

**Tools:** PostgreSQL, Tableau  
**Dataset:** [Superstore Sales — Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

## Business Problem
The store manager could see revenue was growing, but net profit was inconsistent across regions and product lines. Some sub-categories looked busy but were losing money due to heavy discounting. The question: where should we focus sales effort, and where should we cut discounts?

## What I Did
- Loaded 9,994 rows into PostgreSQL, checked for NULLs and removed duplicate order IDs
- Calculated profit margin by sub-category using GROUP BY and aggregations
- Broke down performance by region and customer segment
- Used CASE WHEN to bucket discount levels and measure their profit impact
- Discovered that any discount above 20% almost always produces negative profit
- Built a two-chart Tableau dashboard: Profit by Sub-Category + Discount vs Profit

## Key Findings
- Technology has the highest margin (37.2% for Copiers)
- Tables sub-category lost $17K in total — recommend discontinuing heavy discounts
- Any discount above 20% results in negative average profit per order
- The West region is the most profitable

## Visualization
🔗 [View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/altynay.yerzhigitova/viz/SuperstoreSalesProfitAnalysis_17749609740800/Dashboard2?publish=yes)

## Files
- `analysis.sql` — all SQL queries used in this project
- `superstore_clean.csv` — cleaned dataset