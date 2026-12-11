import requests

# Базовый адрес нашего приложения
BASE_URL = "http://127.0.0.1:5000"

def test_get_all_tasks():
    """Тест: Проверка получения списка задач (GET /api/tasks)"""

    # 1. Отправляем GET_запрос по адресу
    response = requests.get(f"{BASE_URL}/api/tasks")

    # 2. Проверяем (assert), что статус-код ответа равен 200 (OK)
    assert response.status_code == 200, f"Ожидали 200, получили {response.status_code}"

    # 3. Превращаем ответ в JSON (список словарей) и проверяем, что это действительно список
    data = response.json()
    assert isinstance(data, list), "Ожидали, что ответ будет списком"

    print("\n[УСПЕХ] Список задач успешно получен!")
