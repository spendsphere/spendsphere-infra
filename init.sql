-- Инициализация категорий расходов
INSERT INTO categories (user_id, is_default, name, category_type, icon, color, created_at, updated_at)
VALUES
    (NULL, true, 'Продукты и еда', 'EXPENSE', '🛒', '#FF6B6B', NOW(), NOW()),
    (NULL, true, 'Кафе и рестораны', 'EXPENSE', '☕️', '#4ECDC4', NOW(), NOW()),
    (NULL, true, 'Транспорт', 'EXPENSE', '🚗', '#45B7D1', NOW(), NOW()),
    (NULL, true, 'Жилье и коммунальные услуги', 'EXPENSE', '🏠', '#96CEB4', NOW(), NOW()),
    (NULL, true, 'Одежда и обувь', 'EXPENSE', '👕', '#FFEAA7', NOW(), NOW()),
    (NULL, true, 'Здоровье и красота', 'EXPENSE', '💊', '#DFE6E9', NOW(), NOW()),
    (NULL, true, 'Развлечения', 'EXPENSE', '🎬', '#A29BFE', NOW(), NOW()),
    (NULL, true, 'Прочее', 'BOTH', '📦', '#B2BEC3', NOW(), NOW())
ON CONFLICT DO NOTHING;

-- Инициализация категорий доходов
INSERT INTO categories (user_id, is_default, name, category_type, icon, color, created_at, updated_at)
VALUES
    (NULL, true, 'Зарплата', 'INCOME', '💰', '#00B894', NOW(), NOW()),
    (NULL, true, 'Дополнительный доход', 'INCOME', '💵', '#55EFC4', NOW(), NOW()),
    (NULL, true, 'Инвестиции', 'INCOME', '📈', '#00CEC9', NOW(), NOW()),
    (NULL, true, 'Подарки', 'INCOME', '🎁', '#81ECEC', NOW(), NOW())
ON CONFLICT DO NOTHING;
