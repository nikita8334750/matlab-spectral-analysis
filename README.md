![Спектральный анализ сигналов](docs/cover.svg)

# Спектральный анализ сигналов

Выделение основной гармоники через FFT, восстановление сигнала и экспорт данных для Simulink.

[Исходный код](LR3_variant2_master_updated.m) · [Скачать ZIP](https://github.com/nikita8334750/matlab-spectral-analysis/archive/refs/heads/main.zip) · [Каталог проектов](https://github.com/nikita8334750/project-lab)

[![CI](https://github.com/nikita8334750/matlab-spectral-analysis/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/nikita8334750/matlab-spectral-analysis/actions/workflows/ci.yml) · [MIT](LICENSE) · [Релизы](https://github.com/nikita8334750/matlab-spectral-analysis/releases)

## Как это работает

```mermaid
flowchart LR
    A["Сигнал"] --> B["FFT"] --> C["выбор пика"] --> D["IFFT"]
```

Выполните `test_spectrum` в MATLAB. Тест генерирует два сигнала с 127 и 128 отсчётами. В обоих случаях ожидается гармоника 63 Гц с амплитудой 2.

![Амплитудный спектр синтетического сигнала, 127 отсчётов](docs/spectrum.png)

## Лабораторная работа № 3 · вариант 2

Скрипт строит односторонний амплитудный спектр сигнала, определяет наиболее сильную ненулевую частоту и восстанавливает соответствующую гармонику через `ifft`.

1. Скачайте [скрипт MATLAB](LR3_variant2_master_updated.m) и откройте его папку в MATLAB.
2. Положите рядом полученный у преподавателя файл `V_02.mat`. В нём нужны частота дискретизации `Fs`, отсчёты сигнала `s` и вектор времени `t` той же длины. Если файла в папке нет, скрипт предложит выбрать его вручную.
3. Выполните команду в MATLAB.

```matlab
LR3_variant2_master_updated
```

В каталоге `LR3_variant2_output` появятся шесть графиков в папке `figures`, численные результаты в `LR3_variant2_report_values.txt` и данные для Simulink в `LR3_variant2_results.mat`.

## Как читать результаты

| Переменная | Значение |
| --- | --- |
| `df` в текстовом отчёте | Шаг частотной сетки, равный `Fs / N` |
| `f0` | Частота самого высокого пика после исключения постоянной составляющей |
| `srec` | Восстановленная гармоника во временной области |
| `signal_ts` | Исходный сигнал в формате MATLAB timeseries |

Исходный файл варианта в репозиторий не входит. Повторный запуск заменяет предыдущие результаты в той же папке.
