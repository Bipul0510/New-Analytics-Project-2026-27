-- Compare with the row counts in the setup section of the guide.
SELECT 'shop_solo.customers' AS table_name, COUNT(*) AS row_count FROM shop_solo.customers UNION ALL
SELECT 'shop_solo.funnel_events' AS table_name, COUNT(*) AS row_count FROM shop_solo.funnel_events UNION ALL
SELECT 'shop_solo.marketing_spend' AS table_name, COUNT(*) AS row_count FROM shop_solo.marketing_spend UNION ALL
SELECT 'shop_solo.order_items' AS table_name, COUNT(*) AS row_count FROM shop_solo.order_items UNION ALL
SELECT 'shop_solo.orders' AS table_name, COUNT(*) AS row_count FROM shop_solo.orders UNION ALL
SELECT 'shop_solo.products' AS table_name, COUNT(*) AS row_count FROM shop_solo.products UNION ALL
SELECT 'shop_solo.web_sessions' AS table_name, COUNT(*) AS row_count FROM shop_solo.web_sessions
ORDER BY table_name;
