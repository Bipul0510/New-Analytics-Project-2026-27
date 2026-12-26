-- Compare with the row counts in the setup section of the guide.
SELECT 'supply_stretch.bom' AS table_name, COUNT(*) AS row_count FROM supply_stretch.bom UNION ALL
SELECT 'supply_stretch.inventory_daily' AS table_name, COUNT(*) AS row_count FROM supply_stretch.inventory_daily UNION ALL
SELECT 'supply_stretch.parts' AS table_name, COUNT(*) AS row_count FROM supply_stretch.parts UNION ALL
SELECT 'supply_stretch.products' AS table_name, COUNT(*) AS row_count FROM supply_stretch.products UNION ALL
SELECT 'supply_stretch.purchase_orders' AS table_name, COUNT(*) AS row_count FROM supply_stretch.purchase_orders UNION ALL
SELECT 'supply_stretch.sales_daily' AS table_name, COUNT(*) AS row_count FROM supply_stretch.sales_daily UNION ALL
SELECT 'supply_stretch.suppliers' AS table_name, COUNT(*) AS row_count FROM supply_stretch.suppliers UNION ALL
SELECT 'supply_stretch.warehouses' AS table_name, COUNT(*) AS row_count FROM supply_stretch.warehouses
ORDER BY table_name;
