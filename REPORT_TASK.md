# Занятие 1. Отчёт по JFrog Artifactory

[Репозиторий](https://github.com/ThatsRightImKiryu/artifactory-lab-students) · [Условия](README_TASK.md)

<!-- Сохраняйте скриншоты в image/task/. Уберите комментарий вокруг нужного блока <p> после добавления файла. Проверьте, что пароли и токены скрыты. -->

<a id="task01"></a>

## Задание 1. Запуск стенда

[Условие](README_TASK.md#task01)

Вывод `docker compose ps`

```text

```

<a id="task02"></a>

## Задание 2. Ожидание готовности

[Условие](README_TASK.md#task02)

Ответ `/router/api/v1/system/health` с HTTP-кодом

```text

```

<a id="task03"></a>

## Задание 3. Вход в интерфейс и смена пароля

[Условие](README_TASK.md#task03)

Главный экран Artifactory после смены пароля

<!--
<p align="center">
  <img src="image/task/03.png" width="100%">
</p>
-->

<a id="task04"></a>

## Задание 4. Создание репозитория в интерфейсе

[Условие](README_TASK.md#task04)

Список репозиториев с `myapp-local`

<!--
<p align="center">
  <img src="image/task/04.png" width="100%">
</p>
-->

<a id="task05"></a>

## Задание 5. Список репозиториев через API

[Условие](README_TASK.md#task05)

Ответ `GET /artifactory/api/repositories`

```json

```

<a id="task06"></a>

## Задание 6. Сборка приложения и архива

[Условие](README_TASK.md#task06)

Содержимое архива по выводу `tar -tzf myapp-1.0.0.tar.gz`

```text

```

<a id="task07"></a>

## Задание 7. Публикация артефакта

[Условие](README_TASK.md#task07) · [07_upload.sh](scripts/task/07_upload.sh)

Ответ Artifactory при загрузке версии `1.0.0`

```json

```

<a id="task08"></a>

## Задание 8. Артефакт в интерфейсе

[Условие](README_TASK.md#task08)

Панель артефакта с контрольными суммами

<!--
<p align="center">
  <img src="image/task/08.png" width="50%">
</p>
-->

<a id="task09"></a>

## Задание 9. Скачивание артефакта

[Условие](README_TASK.md#task09)

Вывод `ls -la downloads/myapp-1.0.0.tar.gz`

```text

```

<a id="task10"></a>

## Задание 10. Проверка целостности (sha256)

[Условие](README_TASK.md#task10)

| Источник | SHA-256 |
|---|---|
| Скачанный архив до изменения |  |
| Поле `checksums.sha256` из API |  |
| Архив после изменения |  |

<a id="task11"></a>

## Задание 11. Выпуск новой версии

[Условие](README_TASK.md#task11)

Версии `1.0.0` и `1.0.1` в дереве `myapp-local/myapp`

<!--
<p align="center">
  <img src="image/task/11.png" width="50%">
</p>
-->

<a id="task12"></a>

## Задание 12. Паспорт артефакта

[Условие](README_TASK.md#task12)

Паспорт `myapp-1.0.0.tar.gz` из Storage API

```json

```

<a id="task13"></a>

## Задание 13. Получение SHA-256 из JSON

[Условие](README_TASK.md#task13) · [13_info.sh](scripts/task/13_info.sh)

Команда получения SHA-256 без пароля в тексте

```bash

```

<a id="task14"></a>

## Задание 14. Проверка контрольной суммы при загрузке

[Условие](README_TASK.md#task14) · [14_checked-upload.sh](scripts/task/14_checked-upload.sh)

| Переданная сумма | HTTP-код |
|---|---|
| SHA-256 архива |  |
| `0000` |  |

<a id="task15"></a>

## Задание 15. Поиск по хранилищу (AQL)

[Условие](README_TASK.md#task15)

Итоговый AQL-запрос для версии `1.0.0`

```javascript

```
