USE  inventory_optimization;
SELECT  * FROM inventory_analysis;

-- Q1: Count total inventory items in the warehouse.
SELECT
    COUNT(*) AS total_items
FROM inventory_analysis;

-- Q2: Calculate total available stock across all inventory items.
SELECT
    SUM(stock_level) AS total_available_stock
FROM inventory_analysis;

-- Q3: Identify items with stock levels below their reorder points.
SELECT
    item_id,
    category,
    stock_level,
    reorder_point
FROM inventory_analysis
WHERE stock_level <= reorder_point
ORDER BY stock_level ASC;

-- Q4: Find items with the highest stockout counts in the last month.
SELECT
    item_id,
    category,
    stockout_count_last_month
FROM inventory_analysis
ORDER BY stockout_count_last_month DESC
LIMIT 10;

-- Q5: Identify items with the highest stockout risk based on demand and lead time.
SELECT
    item_id,
    category,
    stock_level,
    lead_time_demand,
    safety_stock,
    stockout_risk
FROM inventory_analysis
WHERE stockout_risk = 'High Risk'
ORDER BY stock_level ASC;

-- Q6: Identify items with high inventory levels compared to daily demand.
SELECT
    item_id,
    category,
    stock_level,
    daily_demand,
    ROUND(days_of_stock, 2) AS days_of_stock
FROM inventory_analysis
ORDER BY days_of_stock DESC
LIMIT 10;

-- Q7: Find items with the highest inventory holding costs.
SELECT
    item_id,
    category,
    stock_level,
    holding_cost_per_unit_day,
    inventory_holding_cost
FROM inventory_analysis
ORDER BY inventory_holding_cost DESC
LIMIT 10;

-- Q8: Identify items with low inventory turnover ratios.
SELECT
    item_id,
    category,
    turnover_ratio,
    stock_level
FROM inventory_analysis
ORDER BY turnover_ratio ASC
LIMIT 10;

-- Q9: Calculate recommended reorder quantities for each item.
SELECT
    item_id,
    category,
    stock_level,
    lead_time_demand,
    safety_stock,
    GREATEST(
        lead_time_demand + safety_stock - stock_level,
        0
    ) AS recommended_reorder_qty
FROM inventory_analysis
ORDER BY recommended_reorder_qty DESC;

-- Q10: Find items that require the highest reorder quantities.

SELECT 
    item_id, category, stock_level, recommended_reorder_qty
FROM
    inventory_analysis
WHERE
    recommended_reorder_qty > 0
ORDER BY recommended_reorder_qty DESC
LIMIT 10;

-- Q11: Identify items with insufficient stock to meet forecasted demand for the next 7 days.
SELECT
    item_id,
    category,
    stock_level,
    forecasted_demand_next_7d,
    (forecasted_demand_next_7d - stock_level) AS shortage_quantity
FROM inventory_analysis
WHERE stock_level < forecasted_demand_next_7d
ORDER BY shortage_quantity DESC;

-- Q12: Find product categories with the highest total inventory stock.
SELECT
    category,
    SUM(stock_level) AS total_stock
FROM inventory_analysis
GROUP BY category
ORDER BY total_stock DESC;

-- Q13: Identify product categories with the highest stockout counts.
SELECT
    category,
    SUM(stockout_count_last_month) AS total_stockouts
FROM inventory_analysis
GROUP BY category
ORDER BY total_stockouts DESC;

-- Q14: Find product categories with the highest total inventory holding costs.
SELECT
    category,
    ROUND(SUM(inventory_holding_cost), 2) AS total_daily_holding_cost
FROM inventory_analysis
GROUP BY category
ORDER BY total_daily_holding_cost DESC;

-- Q15: Identify warehouse zones with the lowest layout efficiency scores.
SELECT
    zone,
    ROUND(AVG(layout_efficiency_score), 2) AS average_efficiency
FROM inventory_analysis
GROUP BY zone
ORDER BY average_efficiency ASC;