# Занятие 1. Отчёт по JFrog Artifactory


<a id="task01"></a>

## Задание 1. Запуск стенда

Пришлось переименовать контейнеры, потому что остались названия с задания семинара наставника

![alt text](image/task/image.png)

![alt text](image/task/image-1.png)


## Задание 2. Ожидание готовности


Ответ `/router/api/v1/system/health` с HTTP-кодом

![alt text](image/task/image-2.png)


Логи

![alt text](image/task/image-3.png)

UI отвечает

![alt text](image/task/image-4.png)

![alt text](image/task/image-5.png)


## Задание 3. Вход в интерфейс и смена пароля

Переделывай пароли

![alt text](image/task/image-6.png)

Главный экран Artifactory после смены пароля без ошибки и после перелогина

![alt text](image/task/image-7.png)


## Задание 4. Создание репозитория в интерфейсе


Список репозиториев с `myapp-local`

![alt text](image/task/image-8.png)

<a id="task05"></a>

## Задание 5. Список репозиториев через API


Оставлю пароль через env и export

`export PASSWORD=...`

По курлу получил список репо

![alt text](image/task/image-9.png)
<a id="task06"></a>

А создание репо только в ПРО версии. Нам недоступно, так как у нас базовый минимум

![alt text](image/task/image-10.png)

## Задание 6. Сборка приложения и архива

Создаем проект и tarball

![alt text](image/task/image-11.png)


Содержимое

![alt text](image/task/image-12.png)


## Задание 7. Публикация артефакта

Что-то запустили, что-то отработало и загрузилось

![alt text](image/task/image-16.png)

## Задание 8. Артефакт в интерфейсе

Панель артефакта с контрольными суммами

![alt text](image/task/image-15.png)

<a id="task09"></a>

## Задание 9. Скачивание артефакта

Создадим директорию downloads и скачаем загруженный архив

![alt text](image/task/image-17.png)

Проверим его существование локально и его содержимое

![alt text](image/task/image-18.png)

## Задание 10. Проверка целостности (sha256)

По cmd+f все так же светится тот же хэш

![alt text](image/task/image-20.png)

После подмены хэш поменялся

![alt text](image/task/image-21.png)

При скачивании заново он снова тот же

![alt text](image/task/image-22.png)

Почему tar -tzf не видит нового куска мусора?

Потому что эта команда читает файлы в пределах структуры tar. Если попробовать прочитать байты после архива - получится наш вписанное слово. Но это часть файла и для него хэш сумма будет другая

![alt text](image/task/image-23.png)

PS: 24 байта потому что 11 русских букв в UTF-8 по 2 байта, а еще есть пробел и перенос строки по 1 байту

## Задание 11. Выпуск новой версии

Добавим новый функционал в приложение

![alt text](image/task/image-24.png)

И загрузим новую версию в локальный репо

![alt text](image/task/image-25.png)

Версии `1.0.0` и `1.0.1` в дереве `myapp-local/myapp`

![alt text](image/task/image-26.png)

<a id="task12"></a>

## Задание 12. Паспорт артефакта


Паспорт `myapp-1.0.0.tar.gz` из Storage API

![alt text](image/task/image-27.png)

Состояние папки

![alt text](image/task/image-28.png)

## Задание 13. Получение SHA-256 из JSON


Команда получения SHA-256 без пароля в тексте

![alt text](image/task/image-29.png)

Результат выполнения

![alt text](image/task/image-30.png)

Или через jq

![alt text](image/task/image-31.png)

## Задание 14. Проверка контрольной суммы при загрузке

Скрипт проверки

![alt text](image/task/image-32.png)

Чексумма нашего архива

![alt text](image/task/image-33.png)

![alt text](image/task/image-34.png)

Для неподходящей чексуммы файл не скачается по некорректному запросу 409

![alt text](image/task/image-35.png)

## Задание 15. Поиск по хранилищу (AQL)

AQL для path каждого загруженного артефакта

![alt text](image/task/image-37.png)

Итоговый AQL-запрос для версии `1.0.0`

![alt text](image/task/image-39.png)
