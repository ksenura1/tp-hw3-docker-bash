#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$PROJECT_DIR/data"

case "$1" in
  build_generator)
    docker build -t hw-generator "$PROJECT_DIR/generator"
    ;;

  run_generator)
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR:/data" hw-generator
    ;;

  create_local_data)
    mkdir -p "$PROJECT_DIR/local_data"
    python "$PROJECT_DIR/generator/generate.py" "$PROJECT_DIR/local_data"
    ;;

  build_reporter)
    docker build -t hw-reporter "$PROJECT_DIR/reporter"
    ;;

  run_reporter)
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR:/data" hw-reporter
    ;;

  structure)
    find "$PROJECT_DIR" -maxdepth 3 -not -path "*/.git/*" | sort
    ;;

  clear_data)
    rm -f "$DATA_DIR"/*.csv "$DATA_DIR"/*.html
    echo "Файлы .csv и .html удалены из data/"
    ;;

  inside_generator)
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR:/data" hw-generator ls -la /data
    ;;

  inside_reporter)
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR:/data" hw-reporter ls -la /data
    ;;

  build_server)
    docker build -t hw-report-server "$PROJECT_DIR/server"
    ;;

  report_server)
    if [ ! -f "$DATA_DIR/report.html" ]; then
      echo "report.html не найден. Сначала выполните: ./run.sh run_reporter"
      exit 1
    fi

    docker build -t hw-report-server "$PROJECT_DIR/server"
    docker rm -f hw-report-server-container 2>/dev/null || true
    docker run -d \
      --name hw-report-server-container \
      -p 8080:80 \
      -v "$DATA_DIR:/usr/share/nginx/html:ro" \
      hw-report-server

    echo "Веб-сервер работает на порту 8080."
    echo "В Codespaces откройте вкладку PORTS и перейдите по ссылке для порта 8080."
    ;;

  *)
    echo "Использование: ./run.sh COMMAND"
    echo ""
    echo "Команды:"
    echo "  build_generator"
    echo "  run_generator"
    echo "  create_local_data"
    echo "  build_reporter"
    echo "  run_reporter"
    echo "  structure"
    echo "  clear_data"
    echo "  inside_generator"
    echo "  inside_reporter"
    echo "  build_server"
    echo "  report_server"
    exit 1
    ;;
esac
