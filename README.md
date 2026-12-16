# Dis-Chem-Sales-Data-Analysis-Case-Study

---

## Overview

This repository contains a detailed business analysis of Dis-Chem's retail sales performance. The project focuses on understanding revenue trends, product category contributions, store format performance, marketing campaign results and differences between reporting layers.

The key focus is to identify the major revenue-generating categories, understand sales performance across fiscal periods, evaluate store performance, investigate data discrepancies and provide strategic recommendations to management to improve business performance and data reliability.

## Objective

1. Analyse overall sales performance across fiscal years.
2. Evaluate revenue contribution by product category.
3. Analyse sales growth trends over an 18-month period.
4. Compare performance across different store formats.
5. Compare Marketing Summary results against Gold Layer reporting.
6. Evaluate Wellness Club campaign performance using Treatment and Holdout groups.
7. Compare R01 reporting against Gold Layer results for March 2026.
8. Provide management recommendations based on the findings.

## Summary of Findings

**Sales Performance by Fiscal Year**

FY2026 revenue - R401.16 million

FY2027 revenue to date - R153.86 million

FY2026 units sold - 510,720

FY2027 units sold to date - 177,120

FY2026 average spending - R785.48

FY2027 average spending - R868.66

FY2026 recorded the highest reported revenue. However, FY2027 shows a higher average customer spend. FY2027 represents a partial period and should not be compared directly with a complete financial year.

**Product Category Performance**

Beauty contributes 28% of displayed category sales, followed by Dispensary at 23% and Front Shop at 22%.

Together, these three categories account for approximately 73% of the displayed category mix.

Baby contributes 13%, Pharmacy OTC 11% and Wellness Food 3%.

This indicates that Beauty, Dispensary and Front Shop are the major revenue contributors and should receive significant attention in stock management and sales strategies.

**Sales Growth Over 18 Months**

Beauty recorded an increase in Q1 and Q2 of 2026 compared to the previous year.

Dispensary, Front Shop, Pharmacy OTC and Wellness Food showed different sales movements, while Baby remained relatively similar.

This highlights the importance of monitoring category-specific sales trends rather than applying the same strategy across all product categories.

**Store Format Performance**

Full Store formats are the highest-performing store format, contributing 60.53% of displayed performance.

Baby City is the lowest-performing store format in the analysis, potentially due to its more limited product offering.

This creates an opportunity to investigate successful store practices and identify improvements for lower-performing formats.

**Marketing Summary versus Gold Layer**

A significant discrepancy was identified between the Marketing Summary and Gold Layer revenue figures.

The Marketing Summary displays approximately R450 billion, while the Gold Layer category results are consistent with the reported total revenue of R612.56 million.

The difference is too large to be explained by normal rounding and may indicate an issue with units, aggregation, duplication or revenue definitions.

The Gold Layer was used provisionally for reporting, subject to further validation.

**Wellness Club Activation**

The Treatment group accounts for 74.21% of displayed revenue, while the Holdout group accounts for 25.79%.

Although the Treatment group represents a larger revenue share, the graph alone cannot establish the campaign's incremental impact.

Further analysis is required using audience counts, historical spending, pre- and post-campaign performance and a valid control group.

**R01 versus Gold Layer – March 2026**

Both reports rank Beauty as the highest-performing category, followed by Front Shop and Dispensary.

However, differences exist in the percentage contribution of the categories between the two reports.

This highlights the importance of establishing consistent sales definitions and reconciling reporting results before management decisions are made.

## Recommendations

**Recommendations to Management**

1. Establish one trusted sales definition: Standardise net sales calculations across reporting platforms and validate discounts, returns, cancellations and fiscal periods.
2. Prioritise major revenue categories: Focus on Beauty, Dispensary and Front Shop, which contribute approximately 73% of displayed category sales.
3. Improve store performance: Investigate successful Full Store practices and identify opportunities to improve lower-performing store formats.
4. Improve data accuracy: Reconcile Marketing Summary, R01 and Gold Layer results to identify differences in SQL logic, aggregation and source data.
5. Re-test Wellness Club campaigns: Use randomised Treatment and Holdout groups to measure incremental revenue and campaign effectiveness accurately.

**Overall Recommendation:** Focus on improving sales performance across major product categories and store formats while establishing reliable and consistent reporting across business intelligence platforms. Data accuracy and validation should be prioritised to ensure management decisions are based on trustworthy information.
