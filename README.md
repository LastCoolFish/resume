# resume

## Автодеплой из ветки `master`

GitHub Actions собирает Flutter Web и отправляет на сервер по SSH снимок
коммита и папку `build/web`. Сервер собирает nginx-образ и обновляет Compose-проект
`resume`. Файлы текущей версии доступны в `~/resume-deploy/current`.

Для первого запуска:

1. На Linux-сервере подготовьте SSH-пользователя с доступом к Docker и Docker
   Compose. SSH-порт должен быть доступен GitHub Actions. Для этого
   пользователя сервер должен разрешать вход по паролю.
2. В GitHub откройте **Settings → Secrets and variables → Actions**. В
   **Variables** задайте `DEPLOY_HOST` (IP или домен), `DEPLOY_USER` (логин) и,
   если нужно, `DEPLOY_PORT` (SSH-порт, по умолчанию 22).
   В **Secrets** добавьте `DEPLOY_PASSWORD` (SSH-пароль пользователя).
   Ключ сервера принимается при первом подключении каждого запуска
   и затем проверяется до конца этого запуска.
3. Подключите контейнер Caddy к сети `resume_network` и настройте прокси
   на `resume:80`. Если сеть ещё не создана, скрипт создаст её при первом
   деплое. Для предварительной настройки Caddy можно создать её вручную
   командой `docker network create resume_network`.
4. Отправьте актуальный код вместе с `.github/workflows/deploy.yml` в ветку
   `master`. Результат виден во вкладке **Actions → Deploy resume**.

## Развёртывание в Docker с Caddy

Соберите веб-версию на машине с Flutter:

```bash
flutter build web --release
```

На сервер перенесите `Dockerfile`, `.dockerignore`, `compose.yaml`,
`deploy/nginx.conf` и каталог `build/web` целиком, сохранив эти пути.
На сервере достаточно Docker и Docker Compose. Nginx в контейнере будет
отдавать готовые файлы приложения.

Если общей сети ещё нет, создайте её один раз. Затем запустите контейнер
из папки с файлами:

```bash
docker network create resume_network
docker compose up -d --build
```

В Compose проекта Caddy добавьте `resume_network` к сетям сервиса Caddy,
сохранив его существующие сети. Объявите её в корне его Compose-файла:

```yaml
networks:
  resume_network:
    external: true
```

В `Caddyfile` добавьте:

```caddyfile
rybalk.in {
    reverse_proxy resume:80
}
```

Порты `80` и `443` публикует Caddy. Контейнер резюме доступен по
`resume:80` внутри общей сети.

Для ручного обновления пересоберите `build/web`, перенесите новую сборку и
снова запустите `docker compose up -d --build`.

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
