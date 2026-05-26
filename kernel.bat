@echo off
setlocal enabledelayedexpansion
chcp 65001 > nul

:boot_sequence
:: --- АВТОМАТИЧЕСКАЯ ИНИЦИАЛИЗАЦИЯ СТРУКТУРЫ ---
set "BASE_DIR=%~dp0"
if "%BASE_DIR:~-1%"=="\" set "BASE_DIR=%BASE_DIR:~0,-1%"

set "ROOT_DIR=%BASE_DIR%\quare32"
set "SYS_DIR=%ROOT_DIR%\system"
set "CFG_DIR=%ROOT_DIR%\config"
set "DRIVE_A=%ROOT_DIR%\drive_a"
set "APPS_DIR=%ROOT_DIR%\apps"
set "REC_DIR=%ROOT_DIR%\recovery"

:: Фиксация времени запуска для диспетчера задач
set "START_TIME=%time:~0,5%"

:: Создание папок, если они ещё не существуют
if not exist "%ROOT_DIR%" md "%ROOT_DIR%" >nul 2>&1
if not exist "%SYS_DIR%" md "%SYS_DIR%" >nul 2>&1
if not exist "%CFG_DIR%" md "%CFG_DIR%" >nul 2>&1
if not exist "%DRIVE_A%" md "%DRIVE_A%" >nul 2>&1
if not exist "%APPS_DIR%" md "%APPS_DIR%" >nul 2>&1
if not exist "%REC_DIR%" md "%REC_DIR%" >nul 2>&1

:: Генерация дефолтных системных файлов
if not exist "%CFG_DIR%\os_name.cfg" echo SimpleOS> "%CFG_DIR%\os_name.cfg"
if not exist "%CFG_DIR%\shell.cfg" echo Classic Shell v1.0> "%CFG_DIR%\shell.cfg"
if not exist "%CFG_DIR%\color.cfg" echo 17> "%CFG_DIR%\color.cfg"
if not exist "%CFG_DIR%\last_repo.cfg" echo https://github.com/datasets/test-repo> "%CFG_DIR%\last_repo.cfg"
if not exist "%SYS_DIR%\notes.dat" echo [%date% %time:~0,5%] Журнал: Система успешно запущена.> "%SYS_DIR%\notes.dat"
if not exist "%DRIVE_A%\readme.txt" (
    echo Добро пожаловать!
    echo Это ваш локальный диск A:. Храните файлы здесь.
) > "%DRIVE_A%\readme.txt"

:: Демо-приложение, чтобы папка приложений не была пустой
if not exist "%APPS_DIR%\HelloWorld.bat" (
    echo @echo off
    echo title Hello App
    echo echo ==================================
    echo echo   Привет из сторонней программы ^!
    echo echo ==================================
    echo pause
) > "%APPS_DIR%\HelloWorld.bat"

:: Считывание конфигурации системы
set /p OS_NAME=<"%CFG_DIR%\os_name.cfg"
set /p SHELL_VER=<"%CFG_DIR%\shell.cfg"
set /p SYS_COLOR=<"%CFG_DIR%\color.cfg"

:: --- НАСТРОЙКА ОКНА ТЕРМИНАЛА И ЦВЕТОВ ---
title %OS_NAME% [%SHELL_VER%]
mode con: cols=85 lines=40
color %SYS_COLOR%

:: Включение поддержки ANSI-цветов
for /f %%a in ('echo prompt $E^|cmd') do set "ESC=%%a"

:apply_ansi_colors
if "%SYS_COLOR%"=="17" (
    set "BG_MAIN=%ESC%[44m"
    set "TEXT_WHITE=%ESC%[97m"
    set "TEXT_YELLOW=%ESC%[93m"
    set "TEXT_GRAY=%ESC%[37m"
    set "SELECT_BG=%ESC%[46m%ESC%[93m"
)
if "%SYS_COLOR%"=="0A" (
    set "BG_MAIN=%ESC%[40m"
    set "TEXT_WHITE=%ESC%[92m"
    set "TEXT_YELLOW=%ESC%[93m"
    set "TEXT_GRAY=%ESC%[32m"
    set "SELECT_BG=%ESC%[42m%ESC%[90m"
)
if "%SYS_COLOR%"=="07" (
    set "BG_MAIN=%ESC%[40m"
    set "TEXT_WHITE=%ESC%[97m"
    set "TEXT_YELLOW=%ESC%[90m"
    set "TEXT_GRAY=%ESC%[37m"
    set "SELECT_BG=%ESC%[47m%ESC%[30m"
)
if "%SYS_COLOR%"=="5E" (
    set "BG_MAIN=%ESC%[45m"
    set "TEXT_WHITE=%ESC%[97m"
    set "TEXT_YELLOW=%ESC%[93m"
    set "TEXT_GRAY=%ESC%[35m"
    set "SELECT_BG=%ESC%[43m%ESC%[35m"
)
set "RESET=%ESC%[0m%BG_MAIN%%TEXT_WHITE%"

set "current_item=1"


:: --- ГЛАВНОЕ МЕНЮ ---
:main_menu
cls
set "m1= " & set "m2= " & set "m3= " & set "m4= " & set "m5= " & set "m6= " & set "m7= " & set "m8= " & set "m9= " & set "m10= " & set "m11= " & set "m12= " & set "m13= "
if "%current_item%"=="1" set "m1=%SELECT_BG%"
if "%current_item%"=="2" set "m2=%SELECT_BG%"
if "%current_item%"=="3" set "m3=%SELECT_BG%"
if "%current_item%"=="4" set "m4=%SELECT_BG%"
if "%current_item%"=="5" set "m5=%SELECT_BG%"
if "%current_item%"=="6" set "m6=%SELECT_BG%"
if "%current_item%"=="7" set "m7=%SELECT_BG%"
if "%current_item%"=="8" set "m8=%SELECT_BG%"
if "%current_item%"=="9" set "m9=%SELECT_BG%"
if "%current_item%"=="10" set "m10=%SELECT_BG%"
if "%current_item%"=="11" set "m11=%SELECT_BG%"
if "%current_item%"=="12" set "m12=%SELECT_BG%"
if "%current_item%"=="13" set "m13=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  %TEXT_YELLOW%%OS_NAME% Рабочий Стол%RESET%    ^|   %SHELL_VER%   ^| %date%   ^|   %time:~0,5%  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │     %SELECT_BG% Меню Пуск %RESET%     Программы        Файлы          Настройки      Выход       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  %TEXT_GRAY%[ БАЗОВЫЕ ПРОГРАММЫ ]%RESET%                                                          │
echo │  %m1%  [Офис] Текстовый редактор, Таблицы, Плеер, Калькулятор                    %RESET%│
echo │  %m2%  Проводник (Файловый менеджер диска A:)                                    %RESET%│
echo │  %m3%  Блокнот (Написать и сохранить быструю заметку)                            %RESET%│
echo │  %m4%  Журнал событий (Посмотреть системные логи)                                %RESET%│
echo │  %m5%  Диспетчер задач (Процессор и время работы)                                %RESET%│
echo │  %m6%  Игры: Головоломка "Угадай число"                                          %RESET%│
echo │  %TEXT_GRAY%[ ИНТЕРНЕТ И РАЗРАБОТКА ]%RESET%                                                      │
echo │  %m7%  [Все программы] Запуск установленных приложений                           %RESET%│
echo │  %m8%  [Браузер] Просмотр страниц в интернете                                    %RESET%│
echo │  %m9%  [Редактор кода] Создание собственных скриптов                             %RESET%│
echo │  %TEXT_GRAY%[ СИСТЕМА И НАСТРОЙКИ ]%RESET%                                                        │
echo │  %m10%  [Безопасность] Восстановление системы и бэкапы                            %RESET%│
echo │  %m11%  Параметры (Цветовая тема и оформление)                                    %RESET%│
echo │  %m12%  Перезагрузка компьютера                                                   %RESET%│
echo │  %m13%  Завершение работы                                                         %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ %TEXT_GRAY%▲ / ▼ - Перемещение по меню ^| ENTER - Открыть выбранный пункт%RESET%                        │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "pressed=%%k"

if "%pressed%"=="UP" (
    set /a current_item-=1
    if !current_item! lss 1 set "current_item=13"
    goto main_menu
)
if "%pressed%"=="DOWN" (
    set /a current_item+=1
    if !current_item! gtr 13 set "current_item=1"
    goto main_menu
)
if "%pressed%"=="ENTER" goto action_trigger
goto main_menu

:action_trigger
if "%current_item%"=="1" set "off_item=1" & goto office_suite_menu
if "%current_item%"=="2" set "file_item=1" & goto file_manager
if "%current_item%"=="3" goto quick_note
if "%current_item%"=="4" goto read_notes
if "%current_item%"=="5" goto sys_monitor
if "%current_item%"=="6" goto game_sector
if "%current_item%"=="7" goto app_center_init
if "%current_item%"=="8" goto web_browser_url_prompt
if "%current_item%"=="9" goto bat_ide_editor
if "%current_item%"=="10" set "rec_item=1" & goto recovery_manager
if "%current_item%"=="11" set "cust_item=1" & goto customization_menu
if "%current_item%"=="12" echo [%date% %time:~0,5%] Пользователь выполнил горячую перезагрузку. >> "%SYS_DIR%\notes.dat" & goto boot_sequence
if "%current_item%"=="13" goto exit_program
goto main_menu


:: --- МОДУЛЬ: ОФИСНЫЕ ПРОГРАММЫ ---
:office_suite_menu
cls
set "o1= " & set "o2= " & set "o3= " & set "o4= " & set "o5= " & set "o6= " & set "o7= "
if "%off_item%"=="1" set "o1=%SELECT_BG%"
if "%off_item%"=="2" set "o2=%SELECT_BG%"
if "%off_item%"=="3" set "o3=%SELECT_BG%"
if "%off_item%"=="4" set "o4=%SELECT_BG%"
if "%off_item%"=="5" set "o5=%SELECT_BG%"
if "%off_item%"=="6" set "o6=%SELECT_BG%"
if "%off_item%"=="7" set "o7=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  %OS_NAME%   ^| %TEXT_YELLOW%Офисные программы (Рабочий набор)%RESET%                                │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Выберите нужную программу:                                                       │
echo │                                                                                   │
echo │  %o1%  [Текстовый редактор] Создать документ (Аналог Word)                       %RESET%│
echo │  %o2%  [Таблицы] Работа с табличными данными (Аналог Excel)                      %RESET%│
echo │  %o3%  [Плеер] Воспроизведение встроенной музыки                                 %RESET%│
echo │  %o4%  [Синтезатор] Редактор мелодий: создай свою музыку                         %RESET%│
echo │  %o5%  [Калькулятор] Быстрый подсчет математических формул                       %RESET%│
echo │  %o6%  [Таймер] Часы для фокусировки внимания (25 мин)                           %RESET%│
echo │  %o7%  Выйти в главное меню системы                                              %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ %TEXT_GRAY%▲ / ▼ - Навигация ^| ENTER - Запустить программу%RESET%                                  │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "off_pressed=%%k"

if "%off_pressed%"=="UP" (
    set /a off_item-=1
    if !off_item! lss 1 set "off_item=7"
    goto office_suite_menu
)
if "%off_pressed%"=="DOWN" (
    set /a off_item+=1
    if !off_item! gtr 7 set "off_item=1"
    goto office_suite_menu
)
if "%off_pressed%"=="ENTER" goto office_action
goto office_suite_menu

:office_action
if "%off_item%"=="1" goto office_word_init
if "%off_item%"=="2" goto office_cells_menu
if "%off_item%"=="3" goto office_beats_drum_machine
if "%off_item%"=="4" goto beats_editor_init
if "%off_item%"=="5" goto office_calculator
if "%off_item%"=="6" goto office_pomodoro
if "%off_item%"=="7" goto main_menu

:: --- ПОДМОДУЛЬ: ТЕКСТОВЫЙ РЕДАКТОР ---
:office_word_init
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Офис   ^| %TEXT_YELLOW%Текстовый редактор (Аналог Word)%RESET%                                      │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Редактор позволяет создавать полноценные текстовые файлы на Диске A:.            │
echo │                                                                                   │
echo │  Инструкция:                                                                      │
echo │  1. Введите имя файла (расширение .txt добавится само).                           │
echo │  2. Напишите текст любой длины.                                                   │
echo │  3. Для сохранения нажмите %TEXT_YELLOW%[Ctrl + Z]%RESET%, а затем %TEXT_YELLOW%[Enter]%RESET%.                       │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Введите имя документа:                                                              │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "edit_filename="
set /p edit_filename="Имя файла > "
if not defined edit_filename goto office_suite_menu
if /i not "%edit_filename:~-4%"==".txt" set "edit_filename=%edit_filename%.txt"

cls
echo ═════════════════════════════════════════════════════════════════════════════════════
echo  Текстовый редактор. Документ: \drive_a\%edit_filename%
echo  Вводите текст. Для сохранения зажмите [Ctrl + Z] и нажмите [Enter].
echo ═════════════════════════════════════════════════════════════════════════════════════
echo.
powershell -Command "[Console]::InputEncoding = [System.Text.Encoding]::UTF8; $text = [Console]::In.ReadToEnd(); [System.IO.File]::WriteAllText('%DRIVE_A%\%edit_filename%', $text, [System.Text.Encoding]::UTF8)"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Текстовый редактор     ^| Статус сохранения                                       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Документ %TEXT_YELLOW%%edit_filename%%RESET% успешно сохранен на диске A:.                        │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата в меню...                                              │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto office_suite_menu

:: --- ПОДМОДУЛЬ: ТАБЛИЦЫ ---
:office_cells_menu
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Офис   ^| %TEXT_YELLOW%Таблицы (Аналог Excel)%RESET%                                                │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Программа создает таблицы формата .csv на диске A:.                              │
echo │                                                                                   │
echo │  Доступные операции:                                                              │
echo │  [1] Создать новую таблицу                                                        │
echo │  [2] Посмотреть существующую таблицу                                              │
echo │  [3] Вернуться назад                                                              │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Выберите действие:                                                                │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "cells_act="
set /p cells_act="Выбор > "
if "%cells_act%"=="1" goto office_cells_create
if "%cells_act%"=="2" goto office_cells_view
if "%cells_act%"=="3" goto office_suite_menu
goto office_cells_menu

:office_cells_create
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Таблицы    ^| Создание новой таблицы                                             │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  Введите имя новой таблицы (например, otchet):                                    │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "tbl_name="
set /p tbl_name="Имя таблицы > "
if not defined tbl_name goto office_cells_menu
if /i not "%tbl_name:~-4%"==".csv" set "tbl_name=%tbl_name%.csv"

set "TBL_FILE=%DRIVE_A%\%tbl_name%"
echo Наименование;Количество;Цена > "%TBL_FILE%"

cls
echo Создание таблицы: %tbl_name%
echo Вводите данные строки. Формат: Название;Количество;Цена
echo Пример: Яблоки;12;450
echo Чтобы завершить заполнение таблицы, введите слово "END".
echo ------------------------------------------------------------------
:cells_input_loop
set "row_data="
set /p row_data="Строка > "
if /i "%row_data%"=="END" goto office_cells_menu
if not defined row_data goto cells_input_loop
echo %row_data% >> "%TBL_FILE%"
goto cells_input_loop

:office_cells_view
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Таблицы    ^| Выберите таблицу (.csv) для просмотра:                             │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
set "has_csv=0"
for %%t in ("%DRIVE_A%\*.csv") do (
    echo │   - %%~nxt
    set "has_csv=1"
)
if "%has_csv%"=="0" (
    echo │   Таблицы .csv не найдены на диске A:.                                        │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для возврата...                                                   │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto office_cells_menu
)
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Введите точное имя файла (например, otchet.csv):                                  │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "view_tbl="
set /p view_tbl="Открыть > "
if not defined view_tbl goto office_cells_menu
if /i not "%view_tbl:~-4%"==".csv" set "view_tbl=%view_tbl%.csv"

if not exist "%DRIVE_A%\%view_tbl%" (
    echo Файл не найден.
    timeout /t 2 > nul
    goto office_cells_view
)

cls
echo ═════════════════════════════════════════════════════════════════════════════════════
echo  ПРОСМОТР ТАБЛИЦЫ: %view_tbl%
echo ═════════════════════════════════════════════════════════════════════════════════════
echo  [№]   ^| Наименование                ^| Кол-во     ^| Цена/Показатель
echo -------------------------------------------------------------------------------------
set "line_num=0"
for /f "usebackq skip=1 delims=" %%l in ("%DRIVE_A%\%view_tbl%") do (
    set /a line_num+=1
    for /f "tokens=1,2,3 delims=;" %%a in ("%%l") do (
        echo  [!line_num!]   ^| %%a                         ^| %%b         ^| %%c
    )
)
echo ═════════════════════════════════════════════════════════════════════════════════════
echo Нажмите ENTER для закрытия отчета...
pause > nul
goto office_cells_menu


:: --- ПОДМОДУЛЬ: МУЗЫКАЛЬНЫЙ ПЛЕЕР ---
:office_beats_drum_machine
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Офис   ^| %TEXT_YELLOW%Музыкальный плеер (Воспроизведение мелодий)%RESET%                          │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Добро пожаловать в системный проигрыватель!                                      │
echo │  Здесь вы можете выбрать готовую мелодию для воспроизведения.                     │
echo │                                                                                   │
echo │  Доступные треки:                                                                 │
echo │  [1] Глубокий Бас (Космический мотив)                                             │
echo │  [2] Быстрый Киберпанк (Динамичный звук)                                          │
echo │  [3] Медленный Хип-Хоп (Тяжелые аккорды)                                          │
echo │  [4] Вернуться назад                                                              │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Введите номер трека:                                                              │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "beat_act="
set /p beat_act="Плеер > "
if "%beat_act%"=="1" goto play_beat_1
if "%beat_act%"=="2" goto play_beat_2
if "%beat_act%"=="3" goto play_beat_3
if "%beat_act%"=="4" goto office_suite_menu
goto office_beats_drum_machine

:play_beat_1
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Плеер    ^| Воспроизведение: Трек [1] Бас                                        │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Генерируются звуковые волны...                                                   │
echo │                                                                                   │
echo │  [Статус]: Проигрывание...                                                        │
echo │  Для остановки воспроизведения дождитесь окончания или нажмите Ctrl+C             │
echo │                                                                                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘
powershell -Command "for($i=0; $i -lt 4; $i++){ [Console]::Beep(150, 300); Start-Sleep -m 100; [Console]::Beep(150, 150); [Console]::Beep(280, 200); Start-Sleep -m 200 }"
goto office_beats_drum_machine

:play_beat_2
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Плеер    ^| Воспроизведение: Трек [2] Киберпанк                                  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Генерируются звуковые волны высокой частоты...                                   │
echo │                                                                                   │
echo │  [Статус]: Проигрывание...                                                        │
echo │  Для остановки воспроизведения дождитесь окончания или нажмите Ctrl+C             │
echo │                                                                                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘
powershell -Command "for($i=0; $i -lt 6; $i++){ [Console]::Beep(500, 100); [Console]::Beep(700, 100); [Console]::Beep(400, 100); [Console]::Beep(900, 150); Start-Sleep -m 50 }"
goto office_beats_drum_machine

:play_beat_3
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Плеер    ^| Воспроизведение: Трек [3] Хип-Хоп                                    │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Синтез ритма...                                                                  │
echo │                                                                                   │
echo │  [Статус]: Проигрывание...                                                        │
echo │  Для остановки воспроизведения дождитесь окончания или нажмите Ctrl+C             │
echo │                                                                                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘
powershell -Command "for($i=0; $i -lt 3; $i++){ [Console]::Beep(200, 400); Start-Sleep -m 300; [Console]::Beep(350, 200); Start-Sleep -m 150; [Console]::Beep(200, 200); Start-Sleep -m 400 }"
goto office_beats_drum_machine


:: --- ПОДМОДУЛЬ: СИНТЕЗАТОР (СОЗДАНИЕ МЕЛОДИЙ) ---
:beats_editor_init
set "be_cur_row=1"
set "be_cur_step=1"
set "be_mode=edit"
set "be_bpm=120"
for /l %%r in (1,1,4) do (
    for /l %%s in (1,1,16) do (
        if not defined be_r%%r_s%%s set "be_r%%r_s%%s=0"
    )
)
set "be_name1=BASS "
set "be_name2=DRUM "
set "be_name3=HIHAT"
set "be_name4=PIANO"
set "be_freq1_on=120"  & set "be_freq1_dur=250"
set "be_freq2_on=400"  & set "be_freq2_dur=80"
set "be_freq3_on=800"  & set "be_freq3_dur=40"
set "be_freq4_on=600"  & set "be_freq4_dur=150"
goto beats_editor_draw

:beats_editor_draw
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Синтезатор       ^| %TEXT_YELLOW%Создание собственной мелодии%RESET%                                  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  Темп (BPM): %TEXT_YELLOW%%be_bpm%%RESET%   ^| Режим: %TEXT_YELLOW%РЕДАКТОР%RESET%   ^|  ◄►-шаг  ▲▼-инструмент  SPC-вкл/выкл│
echo ├──────────┬────────────────────────────────────────────────────────────────────────┤
echo │ Инструм. │  1  2  3  4  5  6  7  8  9  10 11 12 13 14 15 16                      │
echo ├──────────┼────────────────────────────────────────────────────────────────────────┤

for /l %%r in (1,1,4) do (
    set "be_rowlabel= "
    if "%%r"=="%be_cur_row%" set "be_rowlabel=%SELECT_BG%"
    set /p =!be_rowlabel! & call set "be_ln=!be_name%%r!" 2>nul
    set "be_ln=!be_name%%r!"
    set "be_line="
    for /l %%s in (1,1,16) do (
        set "be_cell= . "
        if "!be_r%%r_s%%s!"=="1" set "be_cell= # "
        if "%%r"=="%be_cur_row%" if "%%s"=="%be_cur_step%" (
            if "!be_r%%r_s%%s!"=="1" (set "be_cell=[#]") else (set "be_cell=[.]")
        )
        set "be_line=!be_line!!be_cell!"
    )
    echo │  !be_name%%r! │!be_line! %RESET%
)

echo ├──────────┴────────────────────────────────────────────────────────────────────────┤
echo │  #=звук включен  .=пусто  []=курсор                                               │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  ENTER-воспроизвести  ПРОБЕЛ-вкл/выкл звук  C-очистить  B-Темп  ESC-выход       │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command ^
    "$k=[Console]::ReadKey($true);$n=$k.Key;$c=$k.KeyChar;^
    if($n -eq 'LeftArrow'){'LEFT'}^
    elseif($n -eq 'RightArrow'){'RIGHT'}^
    elseif($n -eq 'UpArrow'){'UP'}^
    elseif($n -eq 'DownArrow'){'DOWN'}^
    elseif($n -eq 'Enter'){'ENTER'}^
    elseif($n -eq 'Escape'){'ESC'}^
    elseif($c -eq ' '){'SPACE'}^
    elseif($c -eq 'c' -or $c -eq 'C'){'CLEAR'}^
    elseif($c -eq 'b' -or $c -eq 'B'){'BPM'}^
    else{'NONE'}"') do set "be_key=%%k"

if "%be_key%"=="ESC"   goto office_suite_menu
if "%be_key%"=="LEFT"  (set /a be_cur_step-=1 & if !be_cur_step! lss 1  set "be_cur_step=16"  & goto beats_editor_draw)
if "%be_key%"=="RIGHT" (set /a be_cur_step+=1 & if !be_cur_step! gtr 16 set "be_cur_step=1"   & goto beats_editor_draw)
if "%be_key%"=="UP"    (set /a be_cur_row-=1  & if !be_cur_row! lss 1  set "be_cur_row=4"   & goto beats_editor_draw)
if "%be_key%"=="DOWN"  (set /a be_cur_row+=1  & if !be_cur_row! gtr 4  set "be_cur_row=1"   & goto beats_editor_draw)
if "%be_key%"=="SPACE" goto beats_editor_toggle
if "%be_key%"=="ENTER" goto beats_editor_play
if "%be_key%"=="CLEAR" goto beats_editor_clear
if "%be_key%"=="BPM"   goto beats_editor_set_bpm
goto beats_editor_draw

:beats_editor_toggle
call set "_tv=%%be_r%be_cur_row%_s%be_cur_step%%%"
if "!_tv!"=="1" (
    set "be_r%be_cur_row%_s%be_cur_step%=0"
) else (
    set "be_r%be_cur_row%_s%be_cur_step%=1"
)
goto beats_editor_draw

:beats_editor_clear
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Синтезатор       ^| Очистить всю сетку? (Y/N)                                    │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "be_confirm="
set /p be_confirm="Очистить? (y/n) > "
if /i "%be_confirm%"=="y" (
    for /l %%r in (1,1,4) do (
        for /l %%s in (1,1,16) do (
            set "be_r%%r_s%%s=0"
        )
    )
)
goto beats_editor_draw

:beats_editor_set_bpm
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Синтезатор       ^| Установить Темп (текущий: %be_bpm%)                                │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  Введите значение от 60 до 240                                                    │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "be_new_bpm="
set /p be_new_bpm="Темп > "
if not defined be_new_bpm goto beats_editor_draw
if %be_new_bpm% lss 40  set "be_new_bpm=40"
if %be_new_bpm% gtr 300 set "be_new_bpm=300"
set "be_bpm=%be_new_bpm%"
goto beats_editor_draw

:beats_editor_play
set /a be_step_ms=60000 / %be_bpm% / 4
if %be_step_ms% lss 30 set "be_step_ms=30"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Синтезатор       ^| %TEXT_YELLOW%ВОСПРОИЗВЕДЕНИЕ МЕЛОДИИ%RESET%                                      │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │

set "be_ps_cmd="
for /l %%s in (1,1,16) do (
    set "be_has_note=0"
    set "be_ps_step="
    for /l %%r in (1,1,4) do (
        call set "be_sval=%%be_r%%r_s%%s%%%"
        if "!be_sval!"=="1" (
            set "be_has_note=1"
            call set "be_f=%%be_freq%%r_on%%%"
            call set "be_d=%%be_freq%%r_dur%%%"
            set "be_ps_step=!be_ps_step![Console]::Beep(!be_f!,!be_d!); "
        )
    )
    if "!be_has_note!"=="0" (
        set "be_ps_step=Start-Sleep -Milliseconds %be_step_ms%; "
    ) else (
        set "be_ps_step=!be_ps_step!Start-Sleep -Milliseconds %be_step_ms%; "
    )
    set "be_ps_cmd=!be_ps_cmd!!be_ps_step!"
)

echo │  Шаги: ^| 1  2  3  4  ^| 5  6  7  8  ^| 9  10 11 12 ^| 13 14 15 16 ^|                  │
set "be_vis="
for /l %%s in (1,1,16) do (
    set "be_dot= . "
    for /l %%r in (1,1,4) do (
        call set "be_sv=%%be_r%%r_s%%s%%%"
        if "!be_sv!"=="1" set "be_dot= # "
    )
    set "be_vis=!be_vis!!be_dot!"
)
echo │ !be_vis!                                │
echo │                                                                                   │
echo │  Для остановки нажмите Ctrl+C                                                     │
echo └───────────────────────────────────────────────────────────────────────────────────┘

powershell -Command "for($loop=0;$loop -lt 2;$loop++){!be_ps_cmd!}"
echo.
echo  Воспроизведение завершено. Нажмите ENTER для возврата...
pause > nul
goto beats_editor_draw


:: --- ВСПОМОГАТЕЛЬНЫЕ ИНСТРУМЕНТЫ ОФИСА ---
:office_calculator
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Калькулятор      ^| Быстрый подсчет формул                                        │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Введите математический пример (+, -, *, /)                                       │
echo │  Или оставьте строку пустой для выхода.                                           │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Пример:                                                                           │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "expr="
set /p expr="> "
if not defined expr goto office_suite_menu
set /a res=%expr% 2>nul
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │ Результат вычислений:                                                             │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  Ваш пример: %expr%                                                               │
echo │  Ответ:      %TEXT_YELLOW%%res%%RESET%                                                              │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для повтора...                                                      │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto office_calculator

:office_pomodoro
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Таймер           ^| Часы для фокусировки внимания                                 │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Запущен таймер на 25 минут.                                                      │
echo │  Сконцентрируйтесь на работе.                                                     │
echo │  Для отмены нажмите Ctrl + C.                                                     │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Отсчет времени пошел...                                                           │
echo └───────────────────────────────────────────────────────────────────────────────────┘
timeout /t 1500 /nobreak
goto office_suite_menu


:: --- ОСТАЛЬНЫЕ СИСТЕМНЫЕ МОДУЛИ ---
:file_manager
cls
set "f1= " & set "f2= " & set "f3= " & set "f4= " & set "f5= "
if "%file_item%"=="1" set "f1=%SELECT_BG%"
if "%file_item%"=="2" set "f2=%SELECT_BG%"
if "%file_item%"=="3" set "f3=%SELECT_BG%"
if "%file_item%"=="4" set "f4=%SELECT_BG%"
if "%file_item%"=="5" set "f5=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  %OS_NAME%   ^| %TEXT_YELLOW%Проводник (Файлы на Диске A:)%RESET%                                         │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  %f1%  Показать список файлов на диске A:                                        %RESET%│
echo │  %f2%  Выбрать файл для просмотра                                                %RESET%│
echo │  %f3%  Создать быстрый текстовый файл (.txt)                                     %RESET%│
echo │  %f4%  Открыть полноценный Текстовый редактор                                    %RESET%│
echo │  %f5%  Вернуться в главное меню                                                  %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ %TEXT_GRAY%▲ / ▼ - Перемещение ^| ENTER - Выбрать%RESET%                                          │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "pressed=%%k"

if "%pressed%"=="UP" (
    set /a file_item-=1
    if !file_item! lss 1 set "file_item=5"
    goto file_manager
)
if "%pressed%"=="DOWN" (
    set /a file_item+=1
    if !file_item! gtr 5 set "file_item=1"
    goto file_manager
)
if "%pressed%"=="ENTER" goto file_action
goto file_manager

:file_action
if "%file_item%"=="1" goto file_list
if "%file_item%"=="2" goto file_selector_init
if "%file_item%"=="3" goto file_create
if "%file_item%"=="4" goto office_word_init
if "%file_item%"=="5" goto main_menu

:file_list
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Проводник          ^| Список файлов диска A:\                                    │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
set "has_files=0"
for %%f in ("%DRIVE_A%\*.*") do (
    echo │   - %%~nxf
    set "has_files=1"
)
if "%has_files%"=="0" (
    echo │   Папка пуста.                                                                │
)
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата...                                                     │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto file_manager

:file_selector_init
set "sel_idx=1"
:file_selector_loop
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Проводник          ^| Выберите документ СТРЕЛКАМИ и нажмите ENTER:               │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
set "count=0"
set "chosen_file="
for %%f in ("%DRIVE_A%\*.*") do (
    set /a count+=1
    if !count! == !sel_idx! (
        echo │  %SELECT_BG% ^> %%~nxa                                                                  %RESET%
        set "chosen_file=%%~f"
        set "chosen_name=%%~nxf"
    ) else (
        echo │    %%~nxf
    )
)
if !count! == 0 (
    echo │   На диске нет файлов.                                                        │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для выхода...                                                       │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto file_manager
)
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ ▲ / ▼ - Выбор файла ^| ENTER - Открыть ^| Пробел - Назад                            │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' } elseif ($key.KeyChar -eq ' ') { 'SPACE' }"') do set "f_pressed=%%k"

if "%f_pressed%"=="SPACE" goto file_manager
if "%f_pressed%"=="UP" (
    set /a sel_idx-=1
    if !sel_idx! lss 1 set "sel_idx=!count!"
    goto file_selector_loop
)
if "%f_pressed%"=="DOWN" (
    set /a sel_idx+=1
    if !sel_idx! gtr !count! set "sel_idx=1"
    goto file_selector_loop
)
if "%f_pressed%"=="ENTER" (
    if defined chosen_file goto display_file_content
)
goto file_selector_loop

:display_file_content
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Проводник          ^| Содержимое файла: %chosen_name%                                │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
type "%chosen_file%"
echo.
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для закрытия файла...                                               │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto file_manager

:file_create
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Проводник          ^| Создание нового файла                                      │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Придумайте имя (автоматически будет .txt) и введите одну строку текста           │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Имя нового файла:                                                                 │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "new_filename="
set /p new_filename="> "
if not defined new_filename goto file_manager
if /i not "%new_filename:~-4%"==".txt" set "new_filename=%new_filename%.txt"
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │ Введите текст внутри файла:                                                       │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "new_filetext="
set /p new_filetext="> "
powershell -Command "[System.IO.File]::WriteAllText('%DRIVE_A%\%new_filename%', '%new_filetext%', [System.Text.Encoding]::UTF8)"
goto file_manager

:quick_note
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Блокнот     ^| %TEXT_YELLOW%Новая быстрая заметка%RESET%                                          │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Введите текст заметки. Она сохранится в общий журнал.                            │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Текст:                                                                            │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "note_text="
set /p note_text="> "
if not defined note_text goto main_menu
echo [%date% %time:~0,5%] Заметка: %note_text% >> "%SYS_DIR%\notes.dat"
goto main_menu

:read_notes
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Журнал      ^| %TEXT_YELLOW%Просмотр заметок и системных логов%RESET%                               │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
type "%SYS_DIR%\notes.dat"
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата в главное меню...                                      │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto main_menu

:sys_monitor
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Диспетчер задач ^| %TEXT_YELLOW%Информация о системе%RESET%                                        │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Время включения ПК:  %TEXT_YELLOW%%START_TIME%%RESET%                                                 │
echo │  Текущее время:       %TEXT_YELLOW%%time:~0,5%%RESET%                                                 │
echo │  Имя пользователя:    %TEXT_YELLOW%%USERNAME%%RESET%                                                 │
echo │                                                                                   │
echo │  Загрузка информации о процессоре...                                              │
for /f "skip=1" %%p in ('wmic cpu get loadpercentage') do (
    set "cpu_load=%%p"
    goto break_cpu
)
:break_cpu
echo │  Текущая загрузка ЦП: %TEXT_YELLOW%%cpu_load%%%RESET%                                                 │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата в главное меню...                                      │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto main_menu

:game_sector
cls
set /a target_num=(%RANDOM% %% 50) + 1
set "attempts=6"
:game_loop
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Игры        ^| %TEXT_YELLOW%Головоломка "Угадай число"%RESET%                                       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Компьютер загадал число от 1 до 50.                                              │
echo │  Осталось попыток: %TEXT_YELLOW%%attempts%%RESET%                                                            │
echo │                                                                                   │
if "%attempts%"=="0" (
    echo │  %SELECT_BG% ВЫ ПРОИГРАЛИ! %RESET% Загаданное число было: %TEXT_YELLOW%%target_num%%RESET%                             │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для выхода...                                                       │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto main_menu
)
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Введите ваше число (или пусто для выхода):                                        │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "guess="
set /p guess="> "
if not defined guess goto main_menu

set /a attempts-=1
if %guess% equ %target_num% (
    cls
    echo ┌───────────────────────────────────────────────────────────────────────────────────┐
    echo │  Игры        ^| РЕЗУЛЬТАТ                                                         │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │                                                                                   │
    echo │  %SELECT_BG% ПОЗДРАВЛЯЕМ! %RESET% Вы угадали число %TEXT_YELLOW%%target_num%%RESET%!                                    │
    echo │                                                                                   │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для возврата в главное меню...                                      │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto main_menu
)
if %guess% lss %target_num% (
    echo Загаданное число БОЛЬШЕ.
    timeout /t 2 > nul
    goto game_loop
)
if %guess% gtr %target_num% (
    echo Загаданное число МЕНЬШЕ.
    timeout /t 2 > nul
    goto game_loop
)
goto game_loop

:app_center_init
set "app_idx=1"
:app_center_loop
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Программы   ^| %TEXT_YELLOW%Запуск установленных приложений%RESET%                                  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
set "app_count=0"
set "chosen_app_path="
set "chosen_app_name="

for %%a in ("%APPS_DIR%\*.bat") do (
    set /a app_count+=1
    if !app_count! == !app_idx! (
        echo │  %SELECT_BG% ^> %%~nxa                                                                 %RESET%
        set "chosen_app_path=%%~fa"
        set "chosen_app_name=%%~nxa"
    ) else (
        echo │    %%~nxa
    )
)

if !app_count! == 0 (
    echo │   Нет установленных программ.                                                 │
    echo │   Откройте браузер и скачайте что-нибудь из интернета.                        │
    echo │                                                                                   │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для возврата в главное меню...                                      │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto main_menu
)

echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ ▲ / ▼ - Выбор программы ^| ENTER - Запустить ^| Пробел - Назад                      │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' } elseif ($key.KeyChar -eq ' ') { 'SPACE' }"') do set "app_pressed=%%k"

if "%app_pressed%"=="SPACE" goto main_menu
if "%app_pressed%"=="UP" (
    set /a app_idx-=1
    if !app_idx! lss 1 set "app_idx=!app_count!"
    goto app_center_loop
)
if "%app_pressed%"=="DOWN" (
    set /a app_idx+=1
    if !app_idx! gtr !app_count! set "app_idx=1"
    goto app_center_loop
)
if "%app_pressed%"=="ENTER" (
    if defined chosen_app_path goto execute_external_app
)
goto app_center_loop

:execute_external_app
cls
echo [%date% %time:~0,5%] Запуск программы: %chosen_app_name% >> "%SYS_DIR%\notes.dat"
call "%chosen_app_path%"
title %OS_NAME% [%SHELL_VER%]
mode con: cols=85 lines=40
color %SYS_COLOR%
goto app_center_loop


:: --- МОДУЛЬ: БРАУЗЕР ---
:web_browser_url_prompt
set "LAST_REPO_URL="
if exist "%CFG_DIR%\last_repo.cfg" set /p LAST_REPO_URL=<"%CFG_DIR%\last_repo.cfg"
if not defined LAST_REPO_URL set "LAST_REPO_URL=https://github.com/datasets/test-repo"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Браузер     ^| %TEXT_YELLOW%Просмотр сайтов (Интернет)%RESET%                                       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Добро пожаловать в браузер!                                                      │
echo │  Введите адрес страницы в интернете (репозитория GitHub).                         │
echo │                                                                                   │
echo │  Пример: https://github.com/user/repository                                       │
echo │  Текущий адрес: %TEXT_YELLOW%%LAST_REPO_URL%%RESET%                                    │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для текущего адреса или введите новый (0 для выхода):               │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "input_url="
set /p input_url="Адрес > "
if "%input_url%"=="0" goto main_menu
if not defined input_url set "input_url=%LAST_REPO_URL%"

set "input_url=%input_url:"=%"
if "%input_url:~-1%"=="/" set "input_url=%input_url:~0,-1%"

set "clean_url=%input_url%"
set "clean_url=%clean_url:http://=%"
set "clean_url=%clean_url:https://=%"
set "clean_url=%clean_url:github.com/=%"

set "gh_user="
set "gh_repo="
for /f "tokens=1,2 delims=/" %%a in ("%clean_url%") do (
    set "gh_user=%%a"
    set "gh_repo=%%b"
)

if not defined gh_user goto browser_parse_error
if not defined gh_repo goto browser_parse_error
goto browser_connect

:browser_parse_error
echo Ошибка: Неверный формат адреса сайта!
timeout /t 2 >nul
goto web_browser_url_prompt

:browser_connect
echo https://github.com/%gh_user%/%gh_repo%> "%CFG_DIR%\last_repo.cfg"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │ Подключение к сайту...                                                            │
echo │ Адрес: %gh_user%/%gh_repo%                                                         │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Идет загрузка страниц. Пожалуйста, подождите...                                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘

set "NET_INDEX=%TEMP%\inblelt_net.tmp"
if exist "%NET_INDEX%" del "%NET_INDEX%" >nul 2>&1

powershell -Command "$ProgressPreference = 'SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { $res = Invoke-RestMethod -Uri 'https://api.github.com/repos/%gh_user%/%gh_repo%/contents' -Headers @{'User-Agent'='SimpleBrowser'} -ErrorAction Stop; $found = $false; foreach($f in $res){ if($f.type -eq 'file' -and $f.name.EndsWith('.bat')) { [Console]::WriteLine($f.name); Out-File -FilePath '%NET_INDEX%' -InputObject $f.name -Append -Encoding UTF8; $found = $true } }; if(-not $found) { Out-File -FilePath '%NET_INDEX%' -InputObject 'EMPTY_REPO' -Encoding UTF8 } } catch { Out-File -FilePath '%NET_INDEX%' -InputObject 'NET_ERROR' -Encoding UTF8 }" >nul 2>&1

if not exist "%NET_INDEX%" goto browser_net_error

set "net_test="
set /p net_test=<"%NET_INDEX%" 2>nul
if "%net_test%"=="NET_ERROR" goto browser_net_error
if "%net_test%"=="EMPTY_REPO" (
    cls
    echo Ошибка: На сайте нет доступных страниц!
    timeout /t 3 >nul
    goto web_browser_url_prompt
)
if not defined net_test goto browser_net_error

set "web_idx=1"

:web_pages_menu
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Браузер         ^| %TEXT_YELLOW%Страницы на сайте: %gh_user%/%gh_repo%%RESET%                           │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │  Выберите страницу стрелочками и нажмите ENTER для просмотра:                     │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │

set "w_count=0"
set "chosen_web_file="

for /f "usebackq delims=" %%w in ("%NET_INDEX%") do (
    set "line=%%w"
    if defined line (
        set /a w_count+=1
        if !w_count! == !web_idx! (
            echo │  %SELECT_BG% [СТРАНИЦА] ^> !line!                                                           %RESET%
            set "chosen_web_file=!line!"
        ) else (
            echo │    [СТРАНИЦА]   !line!
        )
    )
)

echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ ▲ / ▼ - Выбор страницы ^| ENTER - Открыть ^| Пробел - Другой сайт                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' } elseif ($key.KeyChar -eq ' ') { 'SPACE' }"') do set "web_pressed=%%k"

if "%web_pressed%"=="SPACE" goto web_browser_url_prompt
if "%web_pressed%"=="UP" (
    set /a web_idx-=1
    if !web_idx! lss 1 set "web_idx=!w_count!"
    goto web_pages_menu
)
if "%web_pressed%"=="DOWN" (
    set /a web_idx+=1
    if !web_idx! gtr !w_count! set "web_idx=1"
    goto web_pages_menu
)
if "%web_pressed%"=="ENTER" (
    if defined chosen_web_file (
        goto live_run_website
    ) else (
        goto web_pages_menu
    )
)
goto web_pages_menu

:browser_net_error
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Браузер               ^| Ошибка сети / Сайт не найден                            │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Не удалось загрузить страницу. Проверьте подключение.                            │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата...                                                     │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause >nul
goto web_browser_url_prompt

:live_run_website
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │ Загрузка страницы: %chosen_web_file%                                              │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Пожалуйста, подождите... Идет открытие сайта...                                   │
echo └───────────────────────────────────────────────────────────────────────────────────┘

set "TEMP_WEB_RUN=%TEMP%\simpleos_site.bat"
if exist "%TEMP_WEB_RUN%" del "%TEMP_WEB_RUN%" >nul 2>&1

curl -s -L -o "%TEMP_WEB_RUN%" "https://raw.githubusercontent.com/%gh_user%/%gh_repo%/main/%chosen_web_file%"

if exist "%TEMP_WEB_RUN%" (
    echo [%date% %time:~0,5%] Браузер: Просмотр страницы %chosen_web_file% >> "%SYS_DIR%\notes.dat"
    cls
    call "%TEMP_WEB_RUN%"
    if exist "%TEMP_WEB_RUN%" del "%TEMP_WEB_RUN%" >nul 2>&1
    title %OS_NAME% [%SHELL_VER%]
    mode con: cols=85 lines=40
    color %SYS_COLOR%
) else (
    echo Ошибка при открытии страницы.
    timeout /t 2 >nul
)
goto web_pages_menu


:: --- МОДУЛЬ: РЕДАКТОР КОДА ---
:bat_ide_editor
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Редактор кода   ^| %TEXT_YELLOW%Создание собственных скриптов%RESET%                                │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Здесь вы можете написать свой код (скрипт) и сохранить его как программу.        │
echo │                                                                                   │
echo │  Инструкция по сохранению:                                                        │
echo │  Когда закончите писать код, нажмите %TEXT_YELLOW%[Ctrl + Z]%RESET%, а затем нажмите %TEXT_YELLOW%[Enter]%RESET%.      │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Придумайте имя для вашей программы (на английском):                               │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "ide_name="
set /p ide_name="> "
if not defined ide_name goto main_menu

if /i "%ide_name:~-4%"==".bat" set "ide_name=%ide_name:~0,-4%"

cls
echo ═════════════════════════════════════════════════════════════════════════════════════
echo  Редактор кода. Файл сохранится в: \apps\%ide_name%.bat
echo  Пишите код. Нажмите [Ctrl + Z] и затем [Enter] для СОХРАНЕНИЯ.
echo ═════════════════════════════════════════════════════════════════════════════════════
echo.
powershell -Command "[Console]::InputEncoding = [System.Text.Encoding]::UTF8; $text = [Console]::In.ReadToEnd(); [System.IO.File]::WriteAllText('%APPS_DIR%\%ide_name%.bat', $text, [System.Text.Encoding]::UTF8)"

if exist "%APPS_DIR%\%ide_name%.bat" (
    echo [%date% %time:~0,5%] Редактор кода: Создана программа %ide_name%.bat >> "%SYS_DIR%\notes.dat"
    cls
    echo ┌───────────────────────────────────────────────────────────────────────────────────┐
    echo │  Редактор кода    ^| Сохранение успешно завершено!                                │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │                                                                                   │
    echo │  Программа %TEXT_YELLOW%%ide_name%.bat%RESET% создана. Вы можете запустить её из меню программ!│
    echo │                                                                                   │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для возврата в главное меню...                                      │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
)
goto main_menu


:: --- МОДУЛЬ: ВОССТАНОВЛЕНИЕ СИСТЕМЫ ---
:recovery_manager
cls
set "r1= " & set "r2= " & set "r3= "
if "%rec_item%"=="1" set "r1=%SELECT_BG%"
if "%rec_item%"=="2" set "r2=%SELECT_BG%"
if "%rec_item%"=="3" set "r3=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Безопасность  ^| %TEXT_YELLOW%Восстановление системы и резервные копии%RESET%                        │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  %r1%  Создать резервную копию компьютера (Точка восстановления)                 %RESET%│
echo │  %r2%  Восстановить систему из старой резервной копии                            %RESET%│
echo │  %r3%  Вернуться в главное меню                                                  %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ %TEXT_GRAY%▲ / ▼ - Перемещение по меню ^| ENTER - Открыть выбранный пункт%RESET%                        │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "pressed=%%k"

if "%pressed%"=="UP" (
    set /a rec_item-=1
    if !rec_item! lss 1 set "rec_item=3"
    goto recovery_manager
)
if "%pressed%"=="DOWN" (
    set /a rec_item+=1
    if !rec_item! gtr 3 set "rec_item=1"
    goto recovery_manager
)
if "%pressed%"=="ENTER" goto recovery_action
goto recovery_manager

:recovery_action
if "%rec_item%"=="1" goto create_restore_point
if "%rec_item%"=="2" goto restore_point_selector
if "%rec_item%"=="3" goto main_menu

:create_restore_point
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Восстановление  ^| Создание резервной копии                                      │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Введите короткое описание копии (без пробелов, например: MyBackup)               │
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Описание:                                                                         │
echo └───────────────────────────────────────────────────────────────────────────────────┘
set "point_desc="
set /p point_desc="> "
if not defined point_desc goto recovery_manager

set "stamp=%date%_%time:~0,2%-%time:~3,2%-%time:~6,2%"
set "stamp=%stamp: =0%"
set "stamp=%stamp:.=-%"
set "POINT_FOLDER=%REC_DIR%\POINT_%stamp%_%point_desc%"

md "%POINT_FOLDER%" >nul 2>&1
md "%POINT_FOLDER%\config" >nul 2>&1
md "%POINT_FOLDER%\apps" >nul 2>&1

xcopy "%CFG_DIR%" "%POINT_FOLDER%\config" /E /I /Y >nul 2>&1
xcopy "%APPS_DIR%" "%POINT_FOLDER%\apps" /E /I /Y >nul 2>&1

echo [%date% %time:~0,5%] Бэкап: Создана резервная копия %point_desc% >> "%SYS_DIR%\notes.dat"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Восстановление  ^| Копия готова                                                  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Компьютер успешно сохранил свое состояние.                                       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для возврата...                                                     │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto recovery_manager

:restore_point_selector
set "p_idx=1"
:restore_loop
cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Восстановление  ^| Выберите копию для возврата СТРЕЛКАМИ и нажмите ENTER:        │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
set "p_count=0"
set "chosen_point_path="
set "chosen_point_name="

for /d %%d in ("%REC_DIR%\POINT_*") do (
    set /a p_count+=1
    if !p_count! == !p_idx! (
        echo │  %SELECT_BG% ^> %%~nxd                                                                 %RESET%
        set "chosen_point_path=%%~fd"
        set "chosen_point_name=%%~nxd"
    ) else (
        echo │    %%~nxd
    )
)

if !p_count! == 0 (
    echo │   Резервных копий пока нет.                                                   │
    echo ├───────────────────────────────────────────────────────────────────────────────────┤
    echo │ Нажмите ENTER для возврата...                                                     │
    echo └───────────────────────────────────────────────────────────────────────────────────┘
    pause > nul
    goto recovery_manager
)

echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ ▲ / ▼ - Выбор копии ^| ENTER - Восстановить ПК ^| Пробел - Назад                    │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' } elseif ($key.KeyChar -eq ' ') { 'SPACE' }"') do set "p_pressed=%%k"

if "%p_pressed%"=="SPACE" goto recovery_manager
if "%p_pressed%"=="UP" (
    set /a p_idx-=1
    if !p_idx! lss 1 set "p_idx=!p_count!"
    goto restore_loop
)
if "%p_pressed%"=="DOWN" (
    set /a p_idx+=1
    if !p_idx! gtr !p_count! set "p_idx=1"
    goto restore_loop
)
if "%p_pressed%"=="ENTER" (
    if defined chosen_point_path goto execute_restore
)
goto restore_loop

:execute_restore
cls
echo.
del "%CFG_DIR%\*.*" /Q >nul 2>&1
del "%APPS_DIR%\*.*" /Q >nul 2>&1

xcopy "%chosen_point_path%\config" "%CFG_DIR%" /E /Y >nul 2>&1
xcopy "%chosen_point_path%\apps" "%APPS_DIR%" /E /Y >nul 2>&1

echo [%date% %time:~0,5%] Бэкап: Выполнено восстановление %chosen_point_name% >> "%SYS_DIR%\notes.dat"

cls
echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Восстановление  ^| Готово!                                                       │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  Система восстановлена до состояния: %chosen_point_name%                                  │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ Нажмите ENTER для перезапуска компьютера...                                       │
echo └───────────────────────────────────────────────────────────────────────────────────┘
pause > nul
goto boot_sequence


:: --- МОДУЛЬ: НАСТРОЙКИ ---
:customization_menu
cls
set "c1= " & set "c2= " & set "c3= " & set "c4= "
if "%cust_item%"=="1" set "c1=%SELECT_BG%"
if "%cust_item%"=="2" set "c2=%SELECT_BG%"
if "%cust_item%"=="3" set "c3=%SELECT_BG%"
if "%cust_item%"=="4" set "c4=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  %OS_NAME%   ^| %TEXT_YELLOW%Настройки (Цвет и персонализация)%RESET%                                 │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  %c1%  Изменить цвет окон (Цветовая тема)                                        %RESET%│
echo │  %c2%  Переименовать компьютер (Текущее имя: %OS_NAME%)                            %RESET%│
echo │  %c3%  Изменить версию системы (Текущая: %SHELL_VER%)                              %RESET%│
echo │  %c4%  Вернуться в главное меню                                                  %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ %TEXT_GRAY%▲ / ▼ - Перемещение по меню ^| ENTER - Открыть выбранный пункт%RESET%                        │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "pressed=%%k"

if "%pressed%"=="UP" (
    set /a cust_item-=1
    if !cust_item! lss 1 set "cust_item=4"
    goto customization_menu
)
if "%pressed%"=="DOWN" (
    set /a cust_item+=1
    if !cust_item! gtr 4 set "cust_item=1"
    goto customization_menu
)
if "%pressed%"=="ENTER" goto cust_action
goto customization_menu

:cust_action
if "%cust_item%"=="1" set "theme_item=1" & goto theme_selector
if "%cust_item%"=="2" goto rename_os
if "%cust_item%"=="3" goto rename_shell
if "%cust_item%"=="4" goto main_menu

:theme_selector
cls
set "t1= " & set "t2= " & set "t3= " & set "t4= " & set "t5= "
if "%theme_item%"=="1" set "t1=%SELECT_BG%"
if "%theme_item%"=="2" set "t2=%SELECT_BG%"
if "%theme_item%"=="3" set "t3=%SELECT_BG%"
if "%theme_item%"=="4" set "t4=%SELECT_BG%"
if "%theme_item%"=="5" set "t5=%SELECT_BG%"

echo ┌───────────────────────────────────────────────────────────────────────────────────┐
echo │  Настройки      ^| Выберите цвет экрана:                                          │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │                                                                                   │
echo │  %t1%  Синий фон / Белый текст                                                   %RESET%│
echo │  %t2%  Черный фон / Зеленый текст                                                %RESET%│
echo │  %t3%  Черный фон / Серый текст                                                  %RESET%│
echo │  %t4%  Фиолетовый фон / Желтый текст                                             %RESET%│
echo │  %t5%  Назад в настройки                                                         %RESET%│
echo │                                                                                   │
echo ├───────────────────────────────────────────────────────────────────────────────────┤
echo │ ▲ / ▼ - Выбор темы ^| ENTER - Применить цвет                                        │
echo └───────────────────────────────────────────────────────────────────────────────────┘

for /f "delims=" %%k in ('powershell -Command "$key = [Console]::ReadKey($true); if ($key.Key -eq 'UpArrow') { 'DOWN' } elseif ($key.Key -eq 'DownArrow') { 'UP' } elseif ($key.Key -eq 'Enter') { 'ENTER' }"') do set "pressed=%%k"

if "%pressed%"=="UP" (
    set /a theme_item-=1
    if !theme_item! lss 1 set "theme_item=5"
    goto theme_selector
)
if "%pressed%"=="DOWN" (
    set /a theme_item+=1
    if !theme_item! gtr 5 set "theme_item=1"
    goto theme_selector
)
if "%pressed%"=="ENTER" goto apply_theme
goto theme_selector

:apply_theme
if "%theme_item%"=="5" goto customization_menu
if "%theme_item%"=="1" set "SYS_COLOR=17"
if "%theme_item%"=="2" set "SYS_COLOR=0A"
if "%theme_item%"=="3" set "SYS_COLOR=07"
if "%theme_item%"=="4" set "SYS_COLOR=5E"

echo %SYS_COLOR%> "%CFG_DIR%\color.cfg"
echo [%date% %time:~0,5%] Настройки: Цвет изменен на %SYS_COLOR% >> "%SYS_DIR%\notes.dat"
color %SYS_COLOR%
goto apply_ansi_colors

:rename_os
cls
set "new_os_name="
set /p new_os_name="Новое имя ПК > "
if not defined new_os_name goto customization_menu
echo [%date% %time:~0,5%] Настройки: Имя изменено: %OS_NAME% -> %new_os_name% >> "%SYS_DIR%\notes.dat"
set "OS_NAME=%new_os_name%"
echo %OS_NAME%> "%CFG_DIR%\os_name.cfg"
title %OS_NAME% [%SHELL_VER%]
goto customization_menu

:rename_shell
cls
set "new_shell_ver="
set /p new_shell_ver="Новая версия > "
if not defined new_shell_ver goto customization_menu
echo [%date% %time:~0,5%] Настройки: Версия изменена на: %new_shell_ver% >> "%SYS_DIR%\notes.dat"
set "SHELL_VER=%new_shell_ver%"
echo %SHELL_VER%> "%CFG_DIR%\shell.cfg"
title %OS_NAME% [%SHELL_VER%]
goto customization_menu

:exit_program
cls
color 07
echo.
echo  Компьютер выключен. Окно закроется.
timeout /t 2 > nul
exit