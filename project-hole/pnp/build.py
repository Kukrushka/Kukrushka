import json, re, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from codes import R, FAIL, BARRIER
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils import get_column_letter
E = {e["n"]: e for e in json.load(open("entries_2016.json"))}
REF = re.compile(r"refut|counter-?example|flaw|critique|criticiz|comments by|closed the discussion|withdrawn|mistake|incorrect|error", re.I)
SIDE = {"Equal": "P = NP", "Not equal": "P ≠ NP", "Undecidable": "неразрешимо", "Unprovable": "недоказуемо", "": "другое"}
def pclass(p):
    p = p.lower()
    for k, ws in (("SAT-семейство", ("sat", "тавтолог")), ("гамильтонов цикл / TSP", ("гамильтон", "tsp")),
                  ("клика / независимое множество", ("клик", "независим")), ("числа: subset sum, partition", ("subset", "partition", "факториз")),
                  ("своя задача или класс", ("своя", "свой", "certif")), ("общая / классы", ("общая", "класс", "np", "zfc", "σ2p", "pspace", "exp"))):
        if any(w in p for w in ws): return k
    return "другая задача"
rows = []
for n in range(1, 117):
    y, a, prob, meth, f = R[n]; e = E[n]; t = e["text"]
    side = "P = NP и P ≠ NP" if n == 72 else SIDE.get(e["side"], "другое")
    ref = "да" if REF.search(t.split("]:", 1)[-1]) else "нет"
    rows.append([n, y, a, side, prob, pclass(prob), meth, f, FAIL[f], ref, BARRIER.get(n, ""),
                 " ".join(e["links"][:2]), (t[:400] + "…") if len(t) > 400 else t])
wb = Workbook(); ws = wb.active; ws.title = "Каталог"
H = ["№", "Год", "Автор(ы)", "Сторона", "Задача", "Класс задачи", "Метод", "Код поломки", "Тип поломки (гипотеза)",
     "Опровержение упомянуто в списке", "Барьер / теорема", "Ссылки", "Описание из списка (сокращено)"]
F = Font(name="Arial", size=10); B = Font(name="Arial", size=10, bold=True, color="FFFFFF"); fill = PatternFill("solid", fgColor="305496")
ws.append(H)
for r in rows: ws.append(r)
for c in ws[1]: c.font = B; c.fill = fill; c.alignment = Alignment(wrap_text=True, vertical="top")
for row in ws.iter_rows(min_row=2):
    for c in row: c.font = F; c.alignment = Alignment(wrap_text=c.column in (3, 5, 7, 9, 11, 13), vertical="top")
for i, w in enumerate([5, 6, 24, 12, 22, 22, 26, 8, 34, 12, 30, 40, 70], 1): ws.column_dimensions[get_column_letter(i)].width = w
ws.freeze_panes = "A2"; ws.auto_filter.ref = f"A1:M{len(rows) + 1}"
N = len(rows) + 1
# --- Шаблоны: тип поломки × сторона, тип поломки × класс задачи (формулы COUNTIFS)
s = wb.create_sheet("Шаблоны")
sides = ["P = NP", "P ≠ NP"]; classes = sorted({r[5] for r in rows})
s.append(["Тип поломки × сторона (считается формулами по листу «Каталог»)"]); s.append(["Код", "Тип поломки"] + sides + ["Всего"])
for k, v in FAIL.items():
    i = s.max_row + 1
    s.append([k, v] + [f'=COUNTIFS(Каталог!$H$2:$H${N},$A{i},Каталог!$D$2:$D${N},{get_column_letter(3 + j)}$2)' for j in range(2)]
             + [f'=COUNTIF(Каталог!$H$2:$H${N},$A{i})'])
end1 = s.max_row
s.append(["", "Итого", f"=SUM(C3:C{end1})", f"=SUM(D3:D{end1})", f"=SUM(E3:E{end1})"])
s.append([]); start = s.max_row + 1
s.append(["Тип поломки × класс задачи: пустые клетки = никто не пробовал (среди этих 116)"])
hdr = s.max_row + 1; s.append(["Код", "Тип поломки"] + classes)
for k, v in FAIL.items():
    i = s.max_row + 1
    s.append([k, v] + [f'=COUNTIFS(Каталог!$H$2:$H${N},$A{i},Каталог!$F$2:$F${N},{get_column_letter(3 + j)}${hdr})' for j in range(len(classes))])
s.append([]); s.append(["Опровержение упомянуто в списке", f'=COUNTIF(Каталог!$J$2:$J${N},"да")', "из", f"=COUNTA(Каталог!$A$2:$A${N})"])
for row in s.iter_rows():
    for c in row: c.font = F
for rr in (1, 2, start, hdr): 
    for c in s[rr]: c.font = Font(name="Arial", size=10, bold=True)
s.column_dimensions["B"].width = 60
for j in range(3, 3 + len(classes)): s.column_dimensions[get_column_letter(j)].width = 18
for c in s[hdr]: c.alignment = Alignment(wrap_text=True, vertical="top")
# --- Легенда
L = wb.create_sheet("Легенда")
for line in [
    "Источник: список Герхарда Вёгингера «The P-versus-NP page», последнее обновление 2016 (https://www.win.tue.nl/~gwoegi/P-versus-NP.htm), скачан 7.12.2026.",
    "116 записей: 62 «P = NP», 49 «P ≠ NP», 1 «неразрешимо», 2 «недоказуемо», №72 — обе стороны, №11 и №35 — без метки.",
    "Год, автор, задача, метод — по тексту списка. «Тип поломки» — МОЯ ГИПОТЕЗА по описанию, не проверенный разбор статьи.",
    "«Опровержение упомянуто» — найдено автоматически по словам refutation / flaw / critique / comments и т. п. в тексте записи.",
    "«Барьер / теорема» — только где метод прямо подпадает под известный результат: Yannakakis 1988; Fiorini, Massar, Pokutta, Tiwary, de Wolf (STOC 2012, JACM 2015); Lee, Raghavendra, Steurer (STOC 2015); барьеры релятивизации (Baker–Gill–Solovay 1975) и естественных доказательств (Razborov–Rudich 1994) указаны как вероятные, не как доказанное опровержение.",
    "Ограничения: в список попало только то, что заметил Вёгингер; многие работы слабые; после 2016 года записей нет (их надо собирать отдельно, например с arXiv).",
    "Как дополнять: новые строки добавлять в конец листа «Каталог» в тех же столбцах; лист «Шаблоны» пересчитается сам, если расширить диапазоны.",
]: L.append([line])
L.append([]); L.append(["Код", "Тип поломки"])
for k, v in FAIL.items(): L.append([k, v])
for row in L.iter_rows():
    for c in row: c.font = F; c.alignment = Alignment(wrap_text=True, vertical="top")
L.column_dimensions["A"].width = 120
wb.save("pnp_catalog.xlsx"); print("saved", len(rows))
