--Query 7. incident categories with avg labor cost above overall average
SELECT
    si.category,
    COUNT(wo.work_order_id) AS orders,
    ROUND(AVG(wo.labor_cost), 2) AS avg_labor_cost
FROM service_incidents AS si
INNER JOIN work_orders AS wo ON si.incident_id = wo.incident_id
GROUP BY si.category
HAVING AVG(wo.labor_cost) > (SELECT AVG(labor_cost) FROM work_orders)
ORDER BY avg_labor_cost DESC;

