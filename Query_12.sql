-- 12. All field teams and their order counts  [RIGHT JOIN + GROUP BY + COUNT / AVG]
SELECT ft.team_name,
       COUNT(wo.work_order_id)      AS total_orders,
       ROUND(AVG(wo.labor_cost), 2) AS avg_labor_cost
FROM work_orders AS wo
RIGHT JOIN field_teams AS ft ON wo.team_id = ft.team_id
GROUP BY ft.team_id, ft.team_name
ORDER BY total_orders DESC;
