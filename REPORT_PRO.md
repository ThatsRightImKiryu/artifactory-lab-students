# Занятие 2. Отчёт по JFrog Artifactory

[Репозиторий](https://github.com/ThatsRightImKiryu/artifactory-lab-students) · [Условия](README_PRO.md)

<!-- Сохраняйте скриншоты в image/pro/. Уберите комментарий вокруг нужного блока <p> после добавления файла. Проверьте, что пароли и токены скрыты. -->

<a id="pro01"></a>

## Задание 1. Retention: чистка старых версий

[Условие](README_PRO.md#pro01) · [01_cleanup.sh](scripts/pro/01_cleanup.sh)

Список версий после очистки (`curl … | grep uri`)

```text

```

<a id="pro02"></a>

## Задание 2. Скрипт публикации

[Условие](README_PRO.md#pro02) · [02_publish.sh](scripts/pro/02_publish.sh)

Вывод успешного запуска для версии `1.1.0`

```text

```

<a id="pro03"></a>

## Задание 3. Деплой последней версии

[Условие](README_PRO.md#pro03) · [03_deploy.sh](scripts/pro/03_deploy.sh)

Первый запуск до публикации новой версии

```text

```

Повторный запуск после публикации

```text

```

<a id="pro04"></a>

## Задание 4. Права доступа

[Условие](README_PRO.md#pro04)

| Операция от имени `developer` | HTTP-код |
|---|---|
| Загрузка `test.txt` |  |
| Удаление `test.txt` |  |

**Почему CI-пользователю не дают право удалять артефакты?**

<!-- Впишите ответ -->

<a id="pro05"></a>

## Задание 5. Секреты: убираем пароль из скриптов

[Условие](README_PRO.md#pro05)

Строка чтения пароля из переменной окружения в [02_publish.sh](scripts/pro/02_publish.sh)

```bash

```

Вывод `curl -n http://localhost:8081/artifactory/api/repositories`

```json

```

**Какой способ хранения секрета выбрать для CI-сервера и почему?**

<!-- Впишите ответ -->

<a id="pro06"></a>

## Задание 6. Remote-репозиторий: кэш для внешнего мира

[Условие](README_PRO.md#pro06)

| Загрузка `junit-4.13.2.jar` | Время (real) |
|---|---|
| Первая |  |
| Повторная |  |

Кэш Maven Central в дереве артефактов

<!--
<p align="center">
  <img src="image/pro/06.png" width="100%">
</p>
-->

**Чем remote-репозиторий отличается от local?**

<!-- Впишите ответ -->

<a id="pro07"></a>

## Задание 7. Virtual-репозиторий: один URL поверх всего

[Условие](README_PRO.md#pro07)

HTTP-код при скачивании через `myapp-all` - `___`

**Какой файл получит клиент, если путь совпадает в local и remote? Как порядок поиска влияет на риск dependency confusion?**

<!-- Впишите ответ -->

<a id="pro08"></a>

## Задание 8. Promotion: из dev в прод

[Условие](README_PRO.md#pro08)

| Версия | SHA-256 в dev | SHA-256 в prod |
|---|---|---|
| `1.2.0` |  |  |

**Чем опасна повторная сборка артефакта для продакшена?**

<!-- Впишите ответ -->

<a id="pro09"></a>

## Задание 9. Мини-пайплайн CI/CD

[Условие](README_PRO.md#pro09) · [09_pipeline.sh](scripts/pro/09_pipeline.sh)

Вывод успешного прогона для версии `1.3.0`

```text

```

<a id="pro10"></a>

## Задание 10. Настоящий CI: GitHub Actions

[Условие](README_PRO.md#pro10) · [10_publish.yml](scripts/pro/10_publish.yml)

**Чем запуск в GitHub Actions отличается от локального запуска `02_publish.sh` с точки зрения воспроизводимости?**

<!-- Впишите ответ -->
