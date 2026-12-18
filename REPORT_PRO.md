# Занятие 2. Отчёт по JFrog Artifactory

[Репозиторий](https://github.com/ThatsRightImKiryu/artifactory-lab-students) · [Условия](README_PRO.md)


<a id="pro01"></a>

## Задание 1. Retention: чистка старых версий

Обновленный скрипт

![1797539850984](image/pro/1797539850984.png)

Варим 4 версии

![1797539924587](image/pro/1797539924587.png)

Публикем 

![1797539982071](image/pro/1797539982071.png)

Получаем 5 версия с 0 до 4

![1797540091675](image/pro/1797540091675.png)

Список версий после очистки (`curl … | grep uri`)

![1797540114293](image/pro/1797540114293.png)
<a id="pro02"></a>

Или как предлагается в задании

![alt text](image/task/image-40.png)

Про head -2

![alt text](image/task/image-41.png)

## Задание 2. Скрипт публикации

Новый доработанный скрипт

<details>
<summary>Новый доработанный скрипь</summary>

```bash
   #!/usr/bin/env bash
            # scripts/pro/02_publish.sh — упаковка и публикация артефакта с проверкой результата
    # Использование: scripts/pro/02_publish.sh <версия>
    set -euo pipefail
    
            VERSION="${1:?Использование: scripts/pro/02_publish.sh <версия>}"
    PASSWORD="$PASSWORD"   # ВПИШИТЕ пароль
    REPO="myapp-local"
    ART_URL="http://localhost:8081/artifactory"
    ART_NAME="myapp-$VERSION.tar.gz"
    
    # 1. ВПИШИТЕ команду упаковки каталога myapp в архив $ART_NAME
    #    (вы делали это в задании 6):
    tar -czf $ART_NAME -C myapp .
    
    # 2. Загружаем и запоминаем HTTP-код ответа
        CODE=$(curl -s -u "admin:$PASSWORD" -o /dev/null -w "%{http_code}" \
      -T "$ART_NAME" \
      "$ART_URL/$REPO/myapp/$VERSION/$ART_NAME")
    
    # 3. ВПИШИТЕ код успешной загрузки:
    if [[ "$CODE" == "201" ]]; then
      echo "Опубликовано: $REPO/myapp/$VERSION/$ART_NAME"
    else
      echo "Ошибка публикации: HTTP $CODE" >&2
      exit 1
    fi

```

</details>

Вывод успешного запуска для версии `1.1.0`

![alt text](image/task/image-42.png)

Ошибка публикации при невалином пароле - 401 Unauthorized

![alt text](image/task/image-44.png)

## Задание 3. Деплой последней версии

<details>
<summary>Скрипт с правками</summary>

```bash
    #!/usr/bin/env bash
    # scripts/pro/03_deploy.sh — находит последнюю версию myapp и распаковывает в deploy/
    set -euo pipefail

    PASSWORD="$PASSWORD"   # ВПИШИТЕ пароль
    REPO="myapp-local"
    ART_URL="http://localhost:8081/artifactory"
    
        versions=$(curl -fsS -u "admin:$PASSWORD" "$ART_URL/api/storage/$REPO/myapp/" \
      | grep -o '"uri" : "/[^"]*"' \
      | sed 's#"uri" : "/##; s#"##' \
      | sort -V)
    
        # 1. ВПИШИТЕ: как взять последнюю строку списка:
        latest=$(echo "$versions" | tail -n 1)
        echo "Последняя версия: $latest"
        
        file="myapp-$latest.tar.gz"
        curl -fsS -u "admin:$PASSWORD" -o "/tmp/$file" \
          "$ART_URL/$REPO/myapp/$latest/$file"
        
        rm -rf deploy && mkdir deploy
        # 2. ВПИШИТЕ команду распаковки /tmp/$file в каталог deploy:
        tar -xzf /tmp/$file -C deploy/
        
        echo "Развёрнута версия: $(cat deploy/VERSION)"

```

</details>


Первый запуск до публикации новой версии

![alt text](image/task/image-46.png)

Повторный запуск после публикации

Публикация новой версии и повторный деплой этой версии

![alt text](image/task/image-47.png)

## Задание 4. Права доступа

![alt text](image/task/image-48.png)

![alt text](image/task/image-49.png)

**Почему CI-пользователю не дают право удалять артефакты?**

Публикация артефактов лежит на том же процессе сборки. Удаление и управление историчностью опубликованных версий ни к чему в CI, это отдельный процесс, за которым надо следить, и нужно быть аккуратным, чтобы не снести нужную версию,  лишив себя возможности откатиться. Разработческий CI не должен вмешиваться в часть аудита образов

<a id="pro05"></a>

## Задание 5. Секреты: убираем пароль из скриптов

... ладно. Я надеюсь, передлывать ранее такой же подход не нужно будет...

Скрипт теперь выглядит так

![alt text](image/task/image-53.png)

Изменил енв с паролем. Если енв не задать, то будет ошибка

![alt text](image/task/image-50.png)

После export

![alt text](image/task/image-51.png)

Вывод `curl -n http://localhost:8081/artifactory/api/repositories`

![alt text](image/task/image-52.png)

**Какой способ хранения секрета выбрать для CI-сервера и почему?**

Обычно для паролей используют Vault и переменные окружения. Такой способ легче и удобнее для управления
С файлом ~/.netrc придется следить за chmod, подкладывать нужные файлы в какой-то момент, неудобно

## Задание 6. Remote-репозиторий: кэш для внешнего мира

2 попытки скачивания артефактов, с кэшом и без

![alt text](image/task/image-55.png)

Кэш Maven Central в дереве артефактов

![alt text](image/task/image-54.png)


**Чем remote-репозиторий отличается от local?**

remote оепозиторий означает внешний репо, который может быть от других компаний в том числе, репо с выходом в интернет. Локальный предназначен для нахождения во внутренне сети и в не можно хранить собственные образы без пуша в официальные собранные репо

## Задание 7. Virtual-репозиторий: один URL поверх всего


Ответ при скачивании через `myapp-all`

![alt text](image/task/image-56.png)

**Какой файл получит клиент, если путь совпадает в local и remote? Как порядок поиска влияет на риск dependency confusion?**

Лучше брать образы приоритетно из локального репозитория, так как внешние репозитории не всегда являются 100% безопасными и можно получить плохую версию образа

<a id="pro08"></a>

## Задание 8. Promotion: из dev в прод

![alt text](image/task/image-57.png)

**Чем опасна повторная сборка артефакта для продакшена?**

Даже если собирать из одного и того же коммита, за время между сборками могут обновиться зависимости, базовые образы или поменяться окружение сборки. В итоге в прод может уехать артефакт, который мы вообще не тестировали

Поэтому проще один раз собрать, прогнать все проверки и через promotion протащить тот же артефакт в прод, дополнительно сверив его чексумму

<a id="pro09"></a>

## Задание 9. Мини-пайплайн CI/CD

<details>
<summary>Новый скрипт. Списали вызов других скриптов и проверки версии</summary>

```bash
    #!/usr/bin/env bash
    # scripts/pro/09_pipeline.sh — мини-CI/CD: публикация → деплой → проверка
    # Использование: scripts/pro/09_pipeline.sh <версия>
    set -euo pipefail

        VERSION="${1:?Использование: scripts/pro/09_pipeline.sh <версия>}"
        
        echo "=== Этап 1: публикация $VERSION ==="
        ./scripts/pro/02_publish.sh $VERSION
        
        echo "=== Этап 2: деплой ==="
        ./scripts/pro/03_deploy.sh
        
        echo "=== Этап 3: проверка ==="
        ACTUAL=$(cat deploy/VERSION)
        # 3. ВПИШИТЕ условие: развёрнутая версия должна равняться запрошенной:
        if [[ "$ACTUAL" == "$VERSION" ]]; then
          echo "OK: в продуктиве версия $ACTUAL"
        else
          echo "ПРОВАЛ: просили $VERSION, а развернулась $ACTUAL" >&2
          exit 1
        fi

```

</details>

Вывод успешного прогона для версии `1.3.0`

![alt text](image/task/image-59.png)

Ошибка при неверной версии

![alt text](image/task/image-60.png)

<a id="pro10"></a>

## Задание 10. Настоящий CI: GitHub Actions
Починили проброс секретов, проверку версии
<details>
<summary>Починенный пайплайн</summary>

```bash
name: publish

on:
  push:
    branches: [main]

jobs:
  build-and-publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Подготовить приложение
        run: |
          mkdir myapp
          echo "print('hello from CI')" > myapp/main.py
          echo "${{ github.run_number }}" > myapp/VERSION

      - name: Упаковать артефакт
        run: tar -czf "myapp-${{ github.run_number }}.tar.gz" -C myapp .

      - name: Опубликовать в Artifactory
        env:
          ART_URL: ${{ secrets.ART_URL }}
          ART_USER: ${{ secrets.ART_USER }}
          ART_PASSWORD: ${{ secrets.ART_PASSWORD }}
        run: |
          FILE="myapp-${{ github.run_number }}.tar.gz"
          CODE=$(curl -sS -o /dev/null -w "%{http_code}" \
            -u "$ART_USER:$ART_PASSWORD" \
            -T "$FILE" \
            "${ART_URL%/}/myapp-local/myapp/${{ github.run_number }}/$FILE")
          if [ "$CODE" != "201" ]; then
            echo "Публикация не удалась: HTTP $CODE"
            exit 1
          fi
          echo "Опубликовано, код $CODE"

```
</details>

Секреты репо в GHA

![alt text](image/task/image-61.png)

Пайпланами наигрался в лабе по семинару наставника

**Чем запуск в GitHub Actions отличается от локального запуска `02_publish.sh` с точки зрения воспроизводимости?**

В CI как правило есть стандартизированный набор, где меняется в основном только код, есть нужные версии, установленные зависимости и настроенное окружение, которое от запуска к запуску(при условии насторенного пайплайна) меняться не будет
Из-за чего появлятся меньше шансов того, что будут неточности при локальной разработке, которые могут не соответствовать тестинг и продакшен окружению
