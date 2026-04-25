# NestJS API Boilerplate

Стартовый репозиторий **REST API на NestJS** с MySQL, слоем репозиториев, JWT-аутентификацией и Docker. В основе лежит подход [Squareboat NestJS boilerplate](https://github.com/squareboat/nestjs-boilerplate) (модуль `libs/boat` — единый обработчик ошибок, хелперы запроса/ответа, трансформеры). К проекту добавлена практичная **docker-compose**-схема и настройка окружения через **`.env`**.

Это **не** полноценное веб-приложение с интерфейсом: в браузере на корне `http://localhost:5000/` вы получите **404** — у API нет страницы «главной», это нормально. Проверяйте эндпоинты (Postman, Insomnia, curl) или подключайте отдельный фронтенд.

---

## Кому подойдёт

| Аудитория | Зачем |
|-----------|--------|
| Разработчики **Middle−** по backend | Быстрый старт API с типичными слоями: модули, DTO, guards, репозитории, конфиг. |
| Те, кто учит **NestJS** в связке с **SQL** | Готовая связка MySQL + Objection/Knex, примеры миграций. |
| Команда, которой нужен **каркас** под CRUD + auth | Можно развивать дальше, не собирая инфраструктуру с нуля. |

**Уровень:** выше «Hello World», но не enterprise-платформа из коробки. Ожидается понимание HTTP, async/await, работы с БД и переменных окружения. Для продакшена всё ещё нужны тесты, жёсткая политика секретов, доработка логирования и соглашения по API.

---

## Что внутри по функционалу

- **HTTP API** с префиксами `api/...` (пользователи, авторизация, рекрутинг/вакансии).
- **JWT** (Passport): логин, стратегия, guard для защищённых маршрутов; сброс пароля (эндпоинты + секрет `RESET_PASSWORD_SECRET`).
- **MySQL 8** через **Objection.js / Knex**: модели, репозитории, миграции в `database/migrations/`.
- **Валидация** входящих DTO: `class-validator` (+ интеграция с DI при необходимости).
- **Конвенции ответа**: хелперы `request` / `response` (библиотека `libs/boat`), **трансформеры** ответов по сущностям.
- **События** (`@squareboat/nest-events`), **консольные команды** (`@squareboat/nest-console`), **локализация** (`@squareboat/nestjs-localization`).
- **Docker**: `api` (Node 18 Alpine) + `db` (MySQL), `env_file: .env`, отдельный volume для `node_modules` в контейнере, пересборка нативного `bcrypt` под Linux.

### Основные маршруты (кратко)

| Метод | Путь | Описание |
|-------|------|----------|
| `GET` | `/api/users/profile` | Профиль (JWT) |
| `POST` | `/api/auth/login` | Вход |
| `POST` | `/api/auth/signup` | Регистрация |
| `POST` | `/api/auth/request-password-reset` | Запрос сброса пароля |
| `POST` | `/api/auth/reset-password` | Сброс по токену |
| `POST` | `/api/recruiter/jobs` | Создание вакансии (JWT) |
| `GET` | `/api/recruiter/jobs` | Список вакансий |

Точные контракты смотрите в контроллерах в `src/`.

---

## Требования

- **Node.js** 18+ (как в Docker-образе).
- **Docker Desktop** (или аналог) — для варианта с `docker compose`.
- **MySQL** — если запускаете API локально без Docker, поднимите БД сами и пропишите доступ в `.env`.

---

## Быстрый старт с Docker

1. Склонируйте репозиторий и перейдите в каталог проекта.

2. Скопируйте пример окружения и при необходимости отредактируйте:

   ```bash
   cp .env.example .env
   ```

3. В **`.env`** задайте как минимум (для dev можно оставить значения из примера, в проде — свои сильные секреты):

   - `DB_HOST=db` — имя сервиса MySQL в Docker Compose
   - `DB_USER`, `DB_PASSWORD`, `DB_DATABASE` — как в `docker-compose` для сервиса `db`
   - `JWT_SECRET`, `RESET_PASSWORD_SECRET`

4. Поднимите стек:

   ```bash
   docker compose up --build
   ```

5. API по умолчанию слушает порт **5000** (см. `APP_PORT` в `.env` и `docker-compose.yml`).

6. Миграции (Knex) — из контейнера или локально, если настроен `knex`/скрипты. Файлы лежат в `database/migrations/`.

---

## Локальный запуск без Docker

1. Установите зависимости:

   ```bash
   npm install
   ```

2. Настройте **`.env`**: `DB_HOST=localhost` (или IP вашей MySQL), остальные поля — под вашу БД.

3. Соберите и запустите:

   ```bash
   npm run build
   npm run start:prod
   ```

   Для разработки с hot-reload:

   ```bash
   npm run start:dev
   ```

---

## Переменные окружения (важные)

| Переменная | Назначение |
|------------|------------|
| `APP_PORT` | Порт HTTP-сервера (по умолчанию 5000) |
| `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_DATABASE` | Подключение к MySQL |
| `JWT_SECRET` | Подпись access-токенов |
| `RESET_PASSWORD_SECRET` | Подпись токена сброса пароля (отдельно от JWT) |

Полный шаблон — в **`.env.example`**. Файл **`.env`** в репозиторий не коммитится (см. `.gitignore`).

---

## Структура (обзор)

- `src/` — приложение: `auth`, `user`, `recruiter`, `main.ts`, `app.ts`
- `libs/boat` — общая библиотека (REST, исключения, валидаторы)
- `config/` — регистрация настроек Nest `ConfigModule`
- `database/migrations/` — миграции Knex
- `dockerfile`, `docker-compose.yml` — контейнеризация

---


