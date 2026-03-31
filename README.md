# Superstore Sales & Profit Analysis

**Tools:** PostgreSQL, Tableau  
**Dataset:** [Superstore Sales — Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

## Business Problem
The store manager needed to understand which product categories and regions
were profitable — and where heavy discounting was hurting the bottom line.

## What I Did
- Cleaned data: checked for NULLs, removed duplicate order IDs
- Calculated profit margin by sub-category using GROUP BY and aggregations
- Broke down performance by region and customer segment
- Used CASE WHEN to bucket discount levels and measure their profit impact

## Key Findings
- Technology has the highest margin (37.2% for Copiers)
- Tables sub-category lost money overall
- Any discount over 20% almost always produces negative profit
- The West region is the most profitable

## Files
- `analysis.sql` — all SQL queries used in this project

## Visualization
🔗 [View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/altynay.yerzhigitova/viz/SuperstoreProfitAnalysis_17749547761770/Sheet1?publish=yes)