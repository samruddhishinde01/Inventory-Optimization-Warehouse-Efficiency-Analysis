# Inventory Optimization & Warehouse Efficiency Analysis

An end-to-end data analytics project focused on optimizing warehouse inventory, identifying stockout risks, and improving inventory management and warehouse efficiency.

## Project Overview

This project analyzes warehouse inventory data to identify stock replenishment requirements, stockout risks, inventory holding costs, and warehouse operational efficiency. The analysis aims to support better inventory planning and reduce unnecessary inventory costs.

## Business Problem

**How can the business optimize inventory levels to reduce excess stock and minimize stockout risks while maintaining product availability?**

The objective was to analyze inventory data, identify operational challenges, and provide data-driven recommendations for better inventory management.

## Tools & Technologies

* **Excel** – Dataset exploration, initial data understanding, and validation.
* **Python** – Data cleaning, preprocessing, feature engineering, and analysis using Pandas, NumPy, and Matplotlib.
* **MySQL** – Database creation, data import, SQL queries, and business analysis.
* **Power BI** – Interactive dashboards, KPI tracking, and business insights.

## Data Source

The project uses a warehouse inventory optimization dataset containing 3,204 records and 23 original columns. It includes product categories, stock levels, reorder points, demand, lead times, warehouse zones, inventory costs, stockout counts, and operational efficiency metrics.

Additional analytical features were created using Python to support inventory status classification, reorder analysis, and stockout risk assessment.
The project uses the [Logistics Warehouse Dataset](https://www.kaggle.com/datasets/ziya07/logistics-warehouse-dataset/data) from Kaggle, containing 3,204 records and 23 columns.

## Analysis Highlights

* Explored and understood the inventory dataset using Excel and Python.
* Cleaned and preprocessed the data using Python.
* Created additional analytical features for inventory and stockout risk analysis.
* Imported the processed dataset into MySQL.
* Used SQL queries to answer business questions related to inventory management.
* Analyzed stock levels, reorder requirements, and stockout risks.
* Evaluated inventory holding costs and inventory turnover.
* Examined warehouse layout efficiency, handling costs, and picking time.
* Built interactive Power BI dashboards to present key findings.

## Key Business Findings

| Metric / Finding                       |     Result |
| -------------------------------------- | ---------: |
| Total Inventory Items                  |      3,204 |
| Total Stock                            |    844,227 |
| Items Requiring Reorder                |        240 |
| High Risk Items                        |        818 |
| Total Stockout Count                   |     14,746 |
| Recommended Reorder Quantity           |    104,675 |
| Estimated Daily Inventory Holding Cost | 881,546.11 |
| Average Inventory Turnover             |      8.12x |
| Average Layout Efficiency              |     60.06% |
| Average Order Fulfillment Rate         |     84.97% |

## Recommendations

* Prioritize replenishment for items requiring reorder.
* Monitor high-risk inventory items to reduce potential stockouts.
* Use recommended reorder quantities for better purchasing decisions.
* Review inventory holding costs to identify opportunities to reduce unnecessary stock.
* Improve warehouse layout efficiency through better storage and space utilization.
* Monitor picking time and handling costs to identify operational improvements.
* Track order fulfillment rates to maintain product availability.

## Power BI Dashboard

The Power BI report contains three pages:

1. **Inventory Overview** – Inventory KPIs, stock distribution, reorder requirements, and warehouse zone analysis.
2. **Stockout Risk & Reorder Analysis** – Stockout risk distribution, lead-time demand, reorder requirements, and stockout analysis.
3. **Inventory Cost & Warehouse Efficiency** – Holding costs, inventory turnover, warehouse layout efficiency, and handling cost versus picking time.

### Page 1 – Inventory Overview

![Inventory Overview Dashboard](Screenshots/page1.png)

### Page 2 – Stockout Risk & Reorder Analysis

![Stockout Risk & Reorder Analysis Dashboard](Screenshots/page2.png)

### Page 3 – Inventory Cost & Warehouse Efficiency

![Inventory Cost & Warehouse Efficiency Dashboard](Screenshots/page3.png)

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Excel, Python, MySQL, and Power BI. It transforms raw inventory data into meaningful analysis, interactive dashboards, and actionable recommendations to improve inventory planning, reduce stockout risks, control holding costs, and enhance warehouse efficiency.
