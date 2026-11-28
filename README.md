# Лабораторные по механике · М412

Три отчёта В. Д. Панкова. Готовые публичные PDF лежат в [`pdf/`](pdf/). Таблицы измерений сохранены; рукописные подписи и списки участников бригады в публичные копии не включены.

| Работа | Вывод | Основной текст |
|---|---|---|
| Разрывная машина (растяжение) | [conclusion.typ](tensile/physics-report/conclusion.typ) | [index.typ](tensile/physics-report/index.typ) |
| Изгиб | [conclusion.typ](bending/report/conclusion.typ) | [index.typ](bending/report/index.typ) |
| Трение в подшипниках | [conclusion.typ](friction/report/conclusion.typ) | [index.typ](friction/report/index.typ) |

## Как внести правку

1. Открой нужный `conclusion.typ` или `index.typ` и измени текст.
2. Из корня репозитория запусти `uv run build.py tensile` (растяжение), `uv run build.py bending` (изгиб) или `uv run build.py friction` (трение). Для всех трёх: `uv run build.py`.
3. Открой обновлённый файл в `pdf/`. При необходимости закоммить исходник и PDF вместе.

Для сборки нужны **Typst** (проверено с 0.14.2), **uv** и установленный шрифт **Times New Roman**. `uv` сам установит зависимость PyMuPDF. Скрипт берёт титульник и страницы опыта из `protocol-and-cover.pdf` и добавляет к ним текст, собранный из Typst.
