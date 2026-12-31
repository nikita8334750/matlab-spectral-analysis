# Лаборатория проектов

В ветке `main` находится лабораторная работа по обработке сигналов. Каждый проект из таблицы открывается в своей ветке с исходным кодом и инструкциями.

## Каталог

| Проект | Что внутри | Обсуждение |
| --- | --- | --- |
| [Спектральный анализ](LR3_variant2_master_updated.m) | MATLAB · выделение основной гармоники и подготовка данных для Simulink | `main` |
| [Telegram-помощник](https://github.com/nikita8334750/project-lab/tree/codex/develop-smart-personal-assistant-bot) | Диалог по правилам, напоминания и обработка текста | [#1](https://github.com/nikita8334750/project-lab/pull/1) |
| [Конвертер валют](https://github.com/nikita8334750/project-lab/tree/codex/build-telegram-currency-converter-bot) | Курсы из нескольких источников и уведомления об изменениях | [#2](https://github.com/nikita8334750/project-lab/pull/2) |
| [Умное освещение](https://github.com/nikita8334750/project-lab/tree/codex/create-firmware-for-smart-led-lighting) | Прошивка для ESP32 и ленты WS2812B, сцены и автоматизация | [#5](https://github.com/nikita8334750/project-lab/pull/5) |
| [Пассажирские перевозки](https://github.com/nikita8334750/project-lab/tree/codex/develop-passenger-transport-logistics-program) | Планирование рейсов и расписаний | [#3](https://github.com/nikita8334750/project-lab/pull/3) |
| [Спидометр W212](https://github.com/nikita8334750/project-lab/tree/codex/develop-speedometer-program-for-w212) | Расчёт скорости по оборотам колёс на тестовой телеметрии | [#4](https://github.com/nikita8334750/project-lab/pull/4) |
| [car-ts-audio-fix](https://github.com/nikita8334750/project-lab/tree/codex/create-car-ts-audio-fix-project-structure) | Подготовка видео для автомагнитол при помощи FFmpeg | [#6](https://github.com/nikita8334750/project-lab/pull/6) |
| [Архиватор](https://github.com/nikita8334750/project-lab/tree/codex/implement-file-super-compression) | Упаковка файлов и каталогов с выбором алгоритма сжатия | [#8](https://github.com/nikita8334750/project-lab/pull/8) |

### Другие версии

- **Конвертер валют** · [альтернативная сборка](https://github.com/nikita8334750/project-lab/tree/codex/build-telegram-currency-co), [аналитика и API](https://github.com/nikita8334750/project-lab/tree/%D1%80%D0%B5%D0%BA%D0%BE%D0%BD%D1%81%D1%82%D1%80%D1%83%D0%BA%D1%86%D0%B8%D1%8F-%D0%BA%D0%BE%D0%B4%D0%B0-%D1%80%D0%B5%D0%BF%D0%BE%D0%B7%D0%B8%D1%82%D0%BE%D1%80%D0%B8%D1%8F-c9db2) ([#9](https://github.com/nikita8334750/project-lab/pull/9)), [документация модулей](https://github.com/nikita8334750/project-lab/tree/repository-code-reconstruction-c32c1) ([#11](https://github.com/nikita8334750/project-lab/pull/11)).
- **Пассажирские перевозки** · [версия с доработанной обработкой ошибок](https://github.com/nikita8334750/project-lab/tree/codex/develop-passenger-transport-logistics-program-k1n1oi) ([#7](https://github.com/nikita8334750/project-lab/pull/7)).

Для скачивания отдельного проекта откройте его по ссылке в таблице и выберите **Code → Download ZIP**. Архив с главной страницы содержит только ветку `main`.

## Лабораторная работа № 3 · вариант 2

Скрипт строит односторонний амплитудный спектр сигнала, определяет наиболее сильную ненулевую частоту и восстанавливает соответствующую гармонику через `ifft`.

1. Скачайте [скрипт MATLAB](LR3_variant2_master_updated.m) и откройте его папку в MATLAB.
2. Положите рядом полученный у преподавателя файл `V_02.mat`. В нём нужны частота дискретизации `Fs`, отсчёты сигнала `s` и вектор времени `t` той же длины. Если файла в папке нет, скрипт предложит выбрать его вручную.
3. Выполните команду в MATLAB.

```matlab
LR3_variant2_master_updated
```

В каталоге `LR3_variant2_output` появятся шесть графиков в папке `figures`, численные результаты в `LR3_variant2_report_values.txt` и данные для Simulink в `LR3_variant2_results.mat`.
