--Query 6. work orders with labor cost above average
SELECT
    work_order_id,
    incident_id,
    team_id,
    labor_cost
FROM work_orders
WHERE labor_cost > (SELECT AVG(labor_cost) FROM work_orders)
ORDER BY labor_cost DESC;

