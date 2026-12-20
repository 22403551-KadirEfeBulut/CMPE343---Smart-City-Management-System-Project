--10. Work orders with total material cost over 50  [SUM + GROUP BY + HAVING]
SELECT work_order_id,
       SUM(quantity)             AS total_items,
       SUM(quantity * unit_cost) AS total_material_cost
FROM work_order_materials
GROUP BY work_order_id
HAVING SUM(quantity * unit_cost) > 50
ORDER BY total_material_cost DESC;
