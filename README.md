# JFrog Artifactory

| Домашняя работа | Условия | Скрипты | Отчёт |
|---|---|---|---|
| 1. Базовый уровень | [15 заданий](README_TASK.md) | [scripts/task](scripts/task/) | [REPORT_TASK.md](REPORT_TASK.md) |
| 2. Pro | [10 заданий](README_PRO.md) | [scripts/pro](scripts/pro/) | [REPORT_PRO.md](REPORT_PRO.md) |

## Подготовка

```bash
git clone https://github.com/ThatsRightImKiryu/artifactory-lab-students.git
cd artifactory-lab-students
```

Если репозиторий уже есть, откройте его корень и начните с [запуска стенда](README_TASK.md#task01).
Для обеих работ используется один [docker-compose.yml](docker-compose.yml). В [презентации](slides.html) разобраны основные команды и термины.

Номер в имени скрипта соответствует номеру задания. Например, `./scripts/task/07_upload.sh` запускается из корня репозитория. Шаблон [10_publish.yml](scripts/pro/10_publish.yml) хранится отдельно от активных workflow до выполнения Pro 10.

В отчётах есть заготовки для команд, скриншотов и ответов на вопросы. Папки для изображений - `image/task/` и `image/pro/`.

## Оценка

| Выполнено заданий | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Баллы за ДЗ 1 | 1 | 2 | 3 | 4 | 5 | 6 | 6 | 7 | 7 | 8 | 8 | 9 | 9 | 10 | 10 |
| Баллы за ДЗ 2 | 2 | 4 | 5 | 6 | 7 | 8 | 8 | 9 | 9 | 10 | - | - | - | - | - |

## Если что-то не работает

- Стенд долго стартует — нормально до 3–7 минут: `docker compose logs -f`.
- UI не открывается, хотя API жив — проверьте, что в `docker-compose.yml`
  есть строка `JF_JFCONNECT_ENABLED: "false"` (сервис JFConnect в некоторых
  окружениях ломает загрузку интерфейса).
- `401 Unauthorized` — не тот пароль (нужен заданный при первом входе).
- `400 ... Artifactory Pro` — функция только в платной версии, нормально.
- Полный сброс стенда с удалением томов и данных: `docker compose down -v && docker compose up -d`.

[Исходные материалы преподавателя](https://github.com/vladoky/artifactory-lab-students)
