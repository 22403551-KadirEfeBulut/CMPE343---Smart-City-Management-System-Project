--Query 4. teams with at least 2 work orders and their total labor cost
SELECT
    ft.team_name,
    ft.specialization,
    COUNT(wo.work_order_id) AS order_count,
    COALESCE(SUM(wo.labor_cost), 0) AS total_labor_cost
FROM field_teams AS ft
INNER JOIN work_orders AS wo ON ft.team_id = wo.team_id
GROUP BY ft.team_id, ft.team_name, ft.specialization
HAVING COUNT(wo.work_order_id) >= 2
ORDER BY total_labor_cost DESC;

