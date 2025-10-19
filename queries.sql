-- 2.1. Получение информации о сумме товаров заказанных под каждого клиента (Наименование клиента, сумма)
SELECT 
    c.name client_name,
    COALESCE(SUM(og.quantity * g.price), 0) total_sum
FROM clients c
LEFT JOIN orders o ON o.client_id = c.id
LEFT JOIN order_goods og ON og.order_id = o.id
LEFT JOIN goods g ON g.id = og.good_id
GROUP BY c.id, c.name
ORDER BY c.name;

-- 2.2. Найти количество дочерних элементов первого уровня вложенности для категорий номенклатуры.
WITH RECURSIVE category_tree (id, name, parent_id, level) AS (
    -- Корневые категории
    SELECT id, name, parent_id, 0 level
    FROM categories
    WHERE parent_id IS NULL
    UNION ALL
    -- Дочерние категории
    SELECT c.id, c.name, c.parent_id, ct.level + 1
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT 
    (SELECT COUNT(*) FROM categories c2 WHERE c2.parent_id = ct.id) child_count
FROM category_tree ct
ORDER BY ct.level, ct.name;