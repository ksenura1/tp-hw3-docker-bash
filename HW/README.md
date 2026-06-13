# HW 3. Docker и Bash

В проекте есть три части:
1. генератор данных;
2. аналитик данных;
3. веб-сервер для просмотра отчёта.

Генератор создаёт CSV-файл с данными о фильмах.
Аналитик читает этот CSV-файл и создаёт HTML-отчёт.
Веб-сервер раздаёт готовый отчёт в браузере.

## Структура проекта

```text
HW/
├── data/
├── generator/
│   ├── Dockerfile
│   └── generate.py
├── reporter/
│   ├── Dockerfile
│   ├── package.json
│   └── report.js
├── server/
│   └── Dockerfile
├── README.md
└── run.sh
```

## Какие данные генерируются

Тема данных - фильмы.

В файле `data/data.csv` есть такие колонки:
```text
YEAR, RATING, DIRECTOR, GENRE
```

Пример:
```text
YEAR,RATING,DIRECTOR,GENRE
1991,6.9,Fincher,romantic
2009,1.1,Nolan,comedy
```

## Как запускать

Все команды нужно запускать из папки `HW`.

### Генератор

Собрать Docker-образ генератора:
```bash
./run.sh build_generator
```

Запустить генератор:
```bash
./run.sh run_generator
```

После этого появится файл:
```text
data/data.csv
```

Для локальной проверки без Docker:
```bash
./run.sh create_local_data
```

В этом случае CSV создаётся в папке `local_data`.

### Аналитик

Собрать Docker-образ аналитика:
```bash
./run.sh build_reporter
```

Запустить аналитика:
```bash
./run.sh run_reporter
```

После этого появится файл:
```text
data/report.html
```

### Вспомогательные команды

Показать структуру проекта:
```bash
./run.sh structure
```

Удалить сгенерированные файлы из `data`:
```bash
./run.sh clear_data
```

Проверить, что контейнер генератора видит папку `data`:
```bash
./run.sh inside_generator
```

Проверить, что контейнер аналитика видит папку `data`:
```bash
./run.sh inside_reporter
```

### Веб-сервер

Собрать образ веб-сервера:
```bash
./run.sh build_server
```

Запустить веб-сервер:
```bash
./run.sh report_server
```

Сервер работает на порту `8080`.

В GitHub Codespaces нужно открыть вкладку `PORTS`, перейти по ссылке для порта `8080` и дописать в конец адреса:
```text
/report.html
```

## Полный порядок запуска
```bash
./run.sh clear_data
./run.sh build_generator
./run.sh run_generator
./run.sh build_reporter
./run.sh run_reporter
./run.sh report_server
```

После этого отчёт можно открывать в браузере.