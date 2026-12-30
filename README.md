# QA Portfolio Project: TaskFlow

Добро пожаловать в мой учебный проект по тестированию веб-приложений полного цикла (STLC).


## О проекте
**TaskFlow** - это простой таск-менеджер (backend: Python/Flask, frontend: HTML/JS, DB: SQLIte), созданный для отработки навыков тестирования: от анализа требований до API/SQL/нагрузочное тестирование, CI/CD и работы с заглушками.

## Примененные инструменты
* **Web & UI:** Chrome DevTools (Network, Console, перехват запросов и анализ задержек).
* **API & Mocking:** Postman (REST, коллекции, окружения), Mockoon (заглушка API с задержкой 3 с).
* **Backend & DB:** SQL (SQLite), DBeaver, pgAdmin.
* **Automation & Load:** Python (pytest, requests), Apache JMeter.
* **Infrastructure & CI/CD:** Git, GitHub, VS Code, CMD/Git Bash, Docker, Jenkins (Jenkinsfile).

## Структура репозитория
* [`/docs`](./docs) - Документация: `01_PRD.md`, `02_Test Plan.md`, `03_Checklists.md`, `05_Test_Cases.md`.
* [`/app`](./app) - Исходный код приложения (`app.py`, `templates/index.html`, `Dockerfile`, `tasks.db`).
* [`/bugs`](./bugs/) - Баг-репорты (`04_Bug_Reports.md`: BUG-001, BUG-002, BUG-003).
* [`/automation`](./automation/) - Автотесты API на Python (`test_api.py`, `requirements.txt`).
* [`/tests`](./tests) - Артефакты тестирования:
  * [`/tests/postman`](./tests/postman/) - Коллекция `TaskFlow API` и окружение `Portfolio`.
  * [`/tests/jmeter`](./tests/jmeter/) - Нагрузочный тест `TaskFlow_Load_Test.jmx` (100 потоков).
  * [`/tests/mockoon`](./tests/mockoon/) - Конфигурация заглушки `TaskFlow_Mock.json` (latency 3000 мс).
  * [`/tests/sql`](./tests/sql/) - SQL-запросы проверки БД `verify_tasks.sql`.
  * [`devtools_notes.md`](.//tests/devtools_notes.md) - Отчет по проверке Network/Console в DevTools.
* `Jenkinsfile` - Пайплайн CI/CD (Checkout → Docker build → Smoke Test).


## Как запустить проект локально

### Вариает 1: Локальный запуск (Python + Flask)
1. Установите Python (версия 3.10+).
2. Активируйте виртуальное окружение (если используется) и установите зависимости: `pip install flask`.
3. **Важно:** перейдите в папку приложения, чтобы SQLite использовал нужный файл `task.db`:
   ```bash
   cd app
   python app.py
4. Приложение доступно по адресу: `http://127.0.0.1:5000`

### Запуск через Docker
1. Собрать образ: `docker build -t taskflow-app ./app`
2. Запустить контейнер: `docker run -d -p 5001:5000 --name taskflow-container taskflow-app`
3. Приложение доступно по адресу: `http://127.0.0.1:5001`

---
*Автор: Васильев Олег (QA Engineer)*
