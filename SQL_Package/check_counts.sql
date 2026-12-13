-- Compare with the expected counts in the Setup Guide.
SELECT 'bank_solo.accounts' AS table_name, COUNT(*) AS row_count FROM bank_solo.accounts UNION ALL
SELECT 'bank_solo.branches' AS table_name, COUNT(*) AS row_count FROM bank_solo.branches UNION ALL
SELECT 'bank_solo.customers' AS table_name, COUNT(*) AS row_count FROM bank_solo.customers UNION ALL
SELECT 'bank_solo.loan_payments' AS table_name, COUNT(*) AS row_count FROM bank_solo.loan_payments UNION ALL
SELECT 'bank_solo.loans' AS table_name, COUNT(*) AS row_count FROM bank_solo.loans UNION ALL
SELECT 'bank_solo.transactions' AS table_name, COUNT(*) AS row_count FROM bank_solo.transactions UNION ALL
SELECT 'hr_guided.departments' AS table_name, COUNT(*) AS row_count FROM hr_guided.departments UNION ALL
SELECT 'hr_guided.employees' AS table_name, COUNT(*) AS row_count FROM hr_guided.employees UNION ALL
SELECT 'hr_guided.jobs' AS table_name, COUNT(*) AS row_count FROM hr_guided.jobs UNION ALL
SELECT 'hr_guided.leave_requests' AS table_name, COUNT(*) AS row_count FROM hr_guided.leave_requests UNION ALL
SELECT 'hr_guided.performance_reviews' AS table_name, COUNT(*) AS row_count FROM hr_guided.performance_reviews UNION ALL
SELECT 'logistics_guided.carriers' AS table_name, COUNT(*) AS row_count FROM logistics_guided.carriers UNION ALL
SELECT 'logistics_guided.customers' AS table_name, COUNT(*) AS row_count FROM logistics_guided.customers UNION ALL
SELECT 'logistics_guided.finance_control' AS table_name, COUNT(*) AS row_count FROM logistics_guided.finance_control UNION ALL
SELECT 'logistics_guided.shipment_events' AS table_name, COUNT(*) AS row_count FROM logistics_guided.shipment_events UNION ALL
SELECT 'logistics_guided.shipments' AS table_name, COUNT(*) AS row_count FROM logistics_guided.shipments UNION ALL
SELECT 'logistics_guided.warehouses' AS table_name, COUNT(*) AS row_count FROM logistics_guided.warehouses UNION ALL
SELECT 'shop_solo.customers' AS table_name, COUNT(*) AS row_count FROM shop_solo.customers UNION ALL
SELECT 'shop_solo.funnel_events' AS table_name, COUNT(*) AS row_count FROM shop_solo.funnel_events UNION ALL
SELECT 'shop_solo.marketing_spend' AS table_name, COUNT(*) AS row_count FROM shop_solo.marketing_spend UNION ALL
SELECT 'shop_solo.order_items' AS table_name, COUNT(*) AS row_count FROM shop_solo.order_items UNION ALL
SELECT 'shop_solo.orders' AS table_name, COUNT(*) AS row_count FROM shop_solo.orders UNION ALL
SELECT 'shop_solo.products' AS table_name, COUNT(*) AS row_count FROM shop_solo.products UNION ALL
SELECT 'shop_solo.web_sessions' AS table_name, COUNT(*) AS row_count FROM shop_solo.web_sessions UNION ALL
SELECT 'supply_stretch.bom' AS table_name, COUNT(*) AS row_count FROM supply_stretch.bom UNION ALL
SELECT 'supply_stretch.inventory_daily' AS table_name, COUNT(*) AS row_count FROM supply_stretch.inventory_daily UNION ALL
SELECT 'supply_stretch.parts' AS table_name, COUNT(*) AS row_count FROM supply_stretch.parts UNION ALL
SELECT 'supply_stretch.products' AS table_name, COUNT(*) AS row_count FROM supply_stretch.products UNION ALL
SELECT 'supply_stretch.purchase_orders' AS table_name, COUNT(*) AS row_count FROM supply_stretch.purchase_orders UNION ALL
SELECT 'supply_stretch.sales_daily' AS table_name, COUNT(*) AS row_count FROM supply_stretch.sales_daily UNION ALL
SELECT 'supply_stretch.suppliers' AS table_name, COUNT(*) AS row_count FROM supply_stretch.suppliers UNION ALL
SELECT 'supply_stretch.warehouses' AS table_name, COUNT(*) AS row_count FROM supply_stretch.warehouses
ORDER BY table_name;
