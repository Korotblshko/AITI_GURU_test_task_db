--Категории 
INSERT INTO categories (name, parent_id) VALUES
    ('Бытовая техника', NULL),
    ('Стиральные машины', 1),
    ('Холодильники', 1),
    ('однокамерные', 3),
    ('двухкамерные', 3),
    ('Телевизоры', 1),
    ('Компьютеры', NULL),
    ('Ноутбуки', 7),
    ('17“', 8),
    ('19“', 8),
    ('Моноблоки', 7);

-- Товары
INSERT INTO goods (name, quantity, price, category_id) VALUES
    ('Стиральная машина Bosch', 10, 30000.00, 2),
    ('Холодильник LG', 5, 50000.00, 4),
    ('Телевизор Samsung', 8, 40000.00, 6),
    ('Ноутбук Lenovo', 15, 60000.00, 9);

-- Клиенты
INSERT INTO clients (name, address) VALUES
    ('Дмитрий Баринов', 'Москва, ул. Пушкина 1'),
    ('Владимир Семенов', 'Москва, ул. Победы 12'),
	('Артем Петров', 'Москва, ул. Правды 29');

-- Заказы
INSERT INTO orders (client_id) VALUES
    (1),
    (2),
	(3);

INSERT INTO order_goods (order_id, good_id, quantity) VALUES
    (1, 1, 2), 
    (1, 3, 1), 
    (2, 2, 1),
	(3, 1, 1); 