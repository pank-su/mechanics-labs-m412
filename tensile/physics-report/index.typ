#import "lib/template.typ": *
#show: gost
#import "../context/profile/style.typ": profile-style
#show: profile-style
#import "offset-values.typ": offset-results
#set page(numbering: (..numbers) => str(numbers.pos().first() + 1))

= Цель работы

Определить прочностные характеристики и пластичность стального образца по диаграмме растяжения и замерам до и после разрыва.

= Описание лабораторной установки

Испытание проводится на разрывной машине ИМ-4Р: при растяжении образца записываются нагрузка $P$ и удлинение $Delta l$. Размеры измеряют штангенциркулем.

На рисунке #ref(<fig:machine>, supplement: none) показаны основные узлы машины: 1 — двигатель, 6 — грузовой винт, 7 и 8 — захваты, 12 — датчики усилия.

#figure(
  image("images/im4r-scheme.png", width: 78mm),
  caption: [Кинематическая схема машины ИМ-4Р (методичка, рис. 1.6)],
) <fig:machine>

= Рабочие формулы

#set math.equation(numbering: "(1)")

Средний диаметр и площади сечений до и после разрыва:

$
  d_0 = (d_1 + d_2 + d_3)/3,
  quad S_0 = (pi d_0^2)/4,
  quad S_"ш" = (pi d_"ш"^2)/4
$ <eq:areas>

Напряжение в характерной точке ($P$ — кН, $S_0$ — мм²):

$
  sigma_i = (1000 P_i)/S_0
$ <eq:stress>

#block(breakable: false)[
Относительное удлинение и сужение:

$
  delta = (l_1 - l_0)/l_0 dot 100 %,
  quad psi = (S_0 - S_"ш")/S_0 dot 100 %
$ <eq:plasticity>
]

Допускаемое напряжение при коэффициенте запаса $n = 4$:

$
  [sigma] = sigma_"оп"/n
$ <eq:allowable>

= Результаты измерений и вычислений

В таблице #ref(<tab:source>, supplement: none) приведены размеры образца до и после разрыва по протоколу (материал — сталь). Прочерки означают отсутствие повторного замера.

#figure(
  table(
    columns: (1.8fr, 1.3fr, 1.3fr, 1.3fr, 1.3fr),
    inset: 4pt,
    align: center,
    table.header(
      table.cell(rowspan: 2)[Замер],
      table.cell(colspan: 2)[До разрыва],
      table.cell(colspan: 2)[После разрыва],
      [$d_0$, мм], [$l_0$, мм], [$d_"ш"$, мм], [$l_1$, мм],
    ),
    [1], [4,9], [30,7], [3,7], [34,7],
    [2], [4,9], [—], [—], [—],
    [3], [5,0], [—], [—], [—],
    [По протоколу], [4,9], [30,7], [3,7], [34,7],
  ),
  caption: [Размеры образца до и после разрыва по протоколу],
) <tab:source>

Расчётные характеристики сведены в таблицу #ref(<tab:results>, supplement: none).

#block(breakable: false)[
#figure(
  table(
    columns: (0.9fr, 1.35fr, 1.25fr, 1.2fr, 0.8fr, 0.8fr),
    inset: 3pt,
    align: center,
    table.header(
      table.cell(rowspan: 2)[Название точки],
      table.cell(colspan: 2)[Координаты точки],
      table.cell(colspan: 3)[Механические характеристики],
      [$Delta l$, мм], [$P$, кН], [$sigma$, МПа], [$delta$, %], [$psi$, %],
    ),
    [A], [≈1,0], [≈8,9], [≈465,6], table.cell(rowspan: 6, align: center + horizon)[≈13,0], table.cell(rowspan: 6, align: center + horizon)[≈43,8],
    [B], [≈1,1], [≈9,6], [≈502,2],
    [$C^"*"$], [≈#offset-results.extension], [≈#offset-results.force], [≈#offset-results.sigma],
    [D], [—], [—], [—],
    [E], [≈4,8], [≈18,2], [≈952,1],
    [M], [≈6,2], [≈16,1], [≈842,3],
    table.cell(colspan: 6, align: left)[Вывод: хрупко-пластичный материал; марка 40Х — ближайший аналог.],
  ),
  caption: [Результаты лабораторной работы по растяжению],
) <tab:results>
]

#pagebreak()
= Определение условного предела текучести

Построение выполнено для участка образца длиной 30,7~мм: удлинение $Delta l$ по диаграмме отнесено к этой длине.

Начальная прямая проведена по участку $Delta l = "0,60" "–" "0,90"$ мм и продолжена до оси удлинения. От полученного начала отложен сдвиг 0,2% принятой базы:

$
  Delta l_("0,2") = "0,002" dot "30,7" = "0,0614" space "мм",
  quad sigma_("0,2") = (1000 P_("0,2"))/S_0.
$ <eq:offset>

В пособии напечатано $"0,02" l_0$ — это 2%, а не 0,2%. Поэтому использовано 0,002. Построение на рисунке #ref(<fig:offset>, supplement: none) даёт $P_("0,2") approx #offset-results.force$ кН. Именно это пересечение приведено в строке C таблицы #ref(<tab:results>, supplement: none), а не программная метка $P_"т" approx "10,2"$ кН.

Ручная метка $P_"уп" approx "9,6"$ кН лежит выше полученного пересечения.

#figure(
  image("images/offset-yield.svg", width: 150mm),
  caption: [Построение условного предела текучести по исходной диаграмме],
) <fig:offset>

#pagebreak()
= Примеры вычислений

#set math.equation(numbering: none)

Значения округлены до 0,1 только при записи. D не выделена; M считана за последней подписью оси. Для $P_("0,2")$ использовано неокруглённое пересечение.

#block(breakable: false)[
По формуле @eq:areas:

$
  d_0 = (4.9 + 4.9 + 5.0)/3 approx 4.9 space "мм", \
  S_0 = pi/4 dot ((4.9 + 4.9 + 5.0)/3)^2 approx 19.1 space "мм"^2,
  quad S_"ш" = (pi dot 3.7^2)/4 approx 10.8 space "мм"^2.
$
]

#block(breakable: false)[
По формуле @eq:stress, например:

$
  sigma_"пр" = (8.9 dot 1000)/S_0 approx 465.6 space "МПа",
  quad sigma_"в" = (18.2 dot 1000)/S_0 approx 952.1 space "МПа".
$
]

По данным таблицы #ref(<tab:source>, supplement: none) отношение диаметров $d_"ш"/d_0 = 3/4$. По формуле @eq:plasticity:

$
  delta = (34.7 - 30.7)/30.7 dot 100 % approx 13.0 %,
  quad psi = (1 - (3/4)^2) dot 100 % approx 43.8 %.
$

По построению и формуле @eq:offset:

$
  sigma_("0,2") = (1000 P_("0,2"))/S_0
    approx #offset-results.sigma space "МПа".
$

Для принятой группы материала $sigma_"оп" = sigma_("0,2")$. По формуле @eq:allowable при $n = 4$:

$ [sigma] = sigma_("0,2")/4 approx #offset-results.allowable space "МПа". $

Остальные напряжения из таблицы #ref(<tab:results>, supplement: none) получены по @eq:stress.

#block(breakable: false)[
= Влияние округления диаметра

Средний диаметр из трёх показаний после округления равен 4,9 мм, как в протоколе. Если округлить его до вычисления площади, а не только при записи результата, по формулам @eq:areas и @eq:stress получится:

$
  S_"окр" = (pi dot 4.9^2)/4 approx 18.9 space "мм"^2,
  quad sigma_("в, окр") = (18.2 dot 1000)/((pi dot 4.9^2)/4) approx 965.1 space "МПа".
$

Разность с расчётом без промежуточного округления составляет $abs(965.1 - 952.1) approx 13.0$ МПа, или 1,4%.
]

#pagebreak()
= Вывод

#include "conclusion.typ"
