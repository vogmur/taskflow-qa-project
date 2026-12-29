-- 1. Проверка всех записей в таблице tasks (базовая проверка после создания задачи)
SELECT id, title, status FROM tasks;

-- 2. Проверка конкретной задачи по названию (например, из тест-кейса ТС-001)
SELECT id, title, status FROM tasks WHERE title = 'Купить хлеб';

-- 3. Проверка статусов: убедиться, что новая задача имеет статус 'todo'
SELECT id, title, status FROM tasks WHERE status = 'todo';

-- 4. Группировка и подсчет задач по статусам
SELECT status, COUNT(*) AS tasks_count
FROM tasks
GROUP BY status;

-- 5. Проверка отсутствия пустых значений (валидация на уровне БД, если фронт пропустил баг)
SELECT id, title FROM tasks WHERE TRIM(title) = '';

-- 6. Подготовка/очистка тестовых данных (использовать осторожно на локальной БД)
-- DELETE FROM tasks WHERE title = 'Купить хлеб';
