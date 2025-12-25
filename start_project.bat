@echo off
REM ------------------------------
REM Скрипт запуска проекта FastAPI с загрузкой данных
REM ------------------------------

REM Проверка виртуального окружения
IF NOT EXIST venv (
    echo Создаём виртуальное окружение...
    python -m venv venv
)

REM Активация виртуального окружения
call venv\Scripts\activate

REM Установка зависимостей
IF EXIST requirements.txt (
    echo Устанавливаем зависимости...
    python -m pip install --upgrade pip
    pip install -r requirements.txt
) ELSE (
    echo Файл requirements.txt не найден! Пожалуйста, создайте его.
    exit /b 1
)

REM Загрузка данных в базу
echo Загружаем данные в базу...
python -m load_data

REM Запуск FastAPI
echo Запускаем сервер FastAPI...
uvicorn main:app --reload --host 127.0.0.1 --port 8000

pause