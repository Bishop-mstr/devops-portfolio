# Лабораторна робота 4: Безперервна інтеграція (CI)

## Командні репозиторії (форки)
* **Frontend UI (`wishlist-ui`):** https://github.com/StanislavHst/wishlist-ui
* **Backend API (`wishlist-api`):** https://github.com/StanislavHst-devops/withlist-api

## Мій внесок
У командному проєкті WishList (вебзастосунок для керування списками бажань із FastAPI/PostgreSQL/Redis на бекенді та Vue 3/TypeScript на фронтенді) я відповідав(ла) за налаштування CI-конвеєра для UI та локальний запуск усього стеку:

* У репозиторії `wishlist-ui` створив(ла) файл `.github/workflows/ci.yml` для автоматичної перевірки коду при кожному `push` та `pull_request` у гілку `main`.
* Закріпив(ла) конкретні версії ОС (`ubuntu-24.04`), Node.js (`20.18.0`) та GitHub Actions (`checkout@v4.2.2`, `setup-node@v4.2.0`, `upload-artifact@v4.6.0`), щоб збірка не залежала від неконтрольованих оновлень середовища.
* Налаштував(ла) кешування `npm`-залежностей через `package-lock.json` та відтворюване встановлення командою `npm ci`.
* Вибудував(ла) перевірки від найдешевших до найдорожчих: перевірка стилю (`npm run lint`), перевірка типів (`npx vue-tsc -b`), збірка (`npm run build`) і збереження результату `dist/` в артефакт `ui-dist-bundle`.
* Зміни оформлено та злито через Pull Request: https://github.com/StanislavHst/wishlist-ui/pull/2.

## Як працює UI-конвеєр (`.github/workflows/ci.yml`)
* **Тригери (`on`)**: запускається лише на `push` і `pull_request` у `main`, щоб не витрачати ресурси на кожну проміжну дію.
* **Читабельне ім'я job'а (`UI: Lint, Type Check & Build`)**: у списку перевірок PR одразу видно, що саме перевірялося або впало.
* **`npm ci`**: встановлює точні версії пакетів із `package-lock.json` і не змінює його на відміну від `npm install`.
* **Порядок кроків**: спочатку швидкий лінтер (`npm run lint`), далі перевірка типів (`npx vue-tsc -b`), потім збірка (`npm run build`). Якщо код не проходить стиль, подальші кроки не запускаються.
* **Артефакт (`ui-dist-bundle`)**: зберігає зібрану теку `dist/` на 7 днів для перевірки або завантаження.

## Локальний запуск проєкту (Завдання 1)

### Передумови
* Docker та Docker Compose
* Node.js (v20+) і npm
* Git

### 1. Клонування репозиторіїв
mkdir wishlist-local && cd wishlist-local
git clone <URL_ФОРКУ_WISHLIST_API> wishlist-api
git clone https://github.com/StanislavHst/wishlist-ui.git wishlist-ui

### 2. Налаштування `.env` та запуск PostgreSQL, Redis і API
cd wishlist-api
cp .env.example .env
docker compose up -d --build

Перевірка, що контейнери працюють і API відповідає:
docker compose ps
curl -I http://localhost:8000/docs

Документація API (Swagger) доступна за адресою `http://localhost:8000/docs`.

### 3. Запуск Frontend UI
У новому терміналі:

cd wishlist-ui
npm ci
npm run dev

Інтерфейс відкривається за адресою `http://localhost:5173` і за замовчуванням звертається до API на `http://localhost:8000`.

### 4. Перевірка інтеграції UI, API та бази даних
1. Відкрити `http://localhost:5173` у браузері.
2. Зареєструвати користувача (Register), увійти (Login) та створити список бажань.
3. Оновити сторінку (`F5`): створені дані зберігаються, тобто UI реально взаємодіє з API та PostgreSQL.


##

<img width="220" height="20" alt="зображення" src="https://github.com/user-attachments/assets/004ad9ee-c127-4946-8cd8-3435010e0232" />
<img width="375" height="86" alt="{F52BA4FA-0546-4962-AD68-15B6F622885B}" src="https://github.com/user-attachments/assets/f414b2b4-6134-4b15-a62d-04d0e4c16892" />

<img width="323" height="207" alt="{5D893D66-B004-4753-95D5-63367AAB2A8A}" src="https://github.com/user-attachments/assets/0dbf2c9b-9e63-4a19-94cc-2875a714b0f5" />

<img width="1906" height="990" alt="зображення" src="https://github.com/user-attachments/assets/739ccd68-89eb-4554-9eba-1a5d60e39161" />

<img width="1912" height="994" alt="{56E72EB0-6ED4-4C60-839B-11CCF8374A86}" src="https://github.com/user-attachments/assets/c0db1aab-e57b-4608-beda-0a67546a980b" />


3. https://github.com/StanislavHst/wishlist-ui/actions
https://github.com/StanislavHst/wishlist-ui/pull/2
<img width="1322" height="856" alt="{A537CCFD-F22F-4077-924A-C59767C7B768}" src="https://github.com/user-attachments/assets/34a99c24-32c7-43db-80f6-1e064b49107f" />
<img width="1920" height="750" alt="{4760106E-8C78-400F-898B-8202D41CEA39}" src="https://github.com/user-attachments/assets/a9a0da9f-a25d-49c0-bd7c-964335a49a50" />

