"""Project Hole — честный тест: работает ли механизм лучше случайности на реальных данных."""
import csv, json, hashlib, math, random, sys
import numpy as np

DATA = sys.argv[1] if len(sys.argv) > 1 else "data/seattle-weather.csv"
rng = random.Random(42)

def brier(p, y): return (p - y) ** 2
def seal(obj): return hashlib.sha256(json.dumps(obj, sort_keys=True).encode()).hexdigest()
def p_chance(k, n):  # P(>=k верных из n при случайном угадывании)
    return sum(math.comb(n, i) for i in range(k, n + 1)) / 2 ** n

def hedge(expert_ps, ys, eta=2.0):
    """Онлайн-смесь: прогноз на шаг t делается ДО того, как виден ответ y_t."""
    names = list(expert_ps); w = np.ones(len(names)); out = []
    for t, y in enumerate(ys):
        ps = np.array([expert_ps[n][t] for n in names])
        out.append(float(w @ ps / w.sum()))
        w *= np.exp(-eta * (ps - y) ** 2)
    return out, dict(zip(names, (w / w.sum()).round(3)))

def bootstrap_skill(p_model, p_base, ys, B=5000, seed=0):
    r = np.random.default_rng(seed); p_model, p_base, ys = map(np.array, (p_model, p_base, ys))
    n = len(ys); s = []
    for _ in range(B):
        i = r.integers(0, n, n)
        s.append(1 - ((p_model[i] - ys[i]) ** 2).sum() / ((p_base[i] - ys[i]) ** 2).sum())
    return np.percentile(s, [2.5, 97.5])

def report(title, ys, experts, split, baseline="базовая частота"):
    print("\n" + "=" * 70 + f"\n{title}\n" + "=" * 70)
    mix, weights = hedge(experts, ys)
    test = slice(split, len(ys)); yt = ys[test]; n = len(yt)
    # 1) Запечатываем прогнозы на тестовый период ДО подсчёта результатов
    sealed = [round(p, 4) for p in mix[test]]
    print(f"Печать (SHA-256) прогнозов на {n} будущих шагов: {seal(sealed)[:32]}…")
    # 2) Раскрываем и считаем
    rows = []
    for name, ps in list(experts.items()) + [("HOLE (смесь Hedge)", mix)]:
        b = np.mean([brier(p, y) for p, y in zip(ps[test], yt)])
        acc = np.mean([(p > 0.5) == bool(y) for p, y in zip(ps[test], yt)])
        rows.append((name, b, acc))
    print(f"{'источник':32s} {'Brier↓':>8s} {'точность':>9s}")
    for name, b, acc in rows: print(f"{name:32s} {b:8.4f} {acc:9.1%}")
    k = sum((p > 0.5) == bool(y) for p, y in zip(mix[test], yt))
    base = np.array(experts[baseline])
    skill = 1 - np.mean((np.array(mix[test]) - yt) ** 2) / np.mean((base[test] - yt) ** 2)
    lo, hi = bootstrap_skill(mix[test], base[test], yt)
    print(f"\nHOLE: верно {k}/{n} = {k/n:.1%};  p-value против монетки = {p_chance(k, n):.2e}")
    print(f"Навык против «{baseline}»: {skill:+.3f}  (95% интервал {lo:+.3f} … {hi:+.3f})")
    # калибровка
    print("Калибровка (сказали → случилось):", end=" ")
    pm = np.array(mix[test])
    for a, b2 in [(0, .3), (.3, .5), (.5, .7), (.7, 1.01)]:
        m = (pm >= a) & (pm < b2)
        if m.sum() >= 5: print(f"[{pm[m].mean():.0%}→{yt[m].mean():.0%}, n={m.sum()}]", end=" ")
    print("\nВеса, которые механизм сам выдал источникам:", weights)
    verdict = ("ЗНАНИЕ ЕСТЬ: лучше и монетки, и базовой линии" if lo > 0 and p_chance(k, n) < 0.01
               else "ДОКАЗАННОГО ПРЕИМУЩЕСТВА НЕТ (может быть везением)")
    print("ВЕРДИКТ:", verdict)
    return mix

def fit_logreg(X, y, steps=3000, lr=0.1):
    X = np.c_[np.ones(len(X)), X]; w = np.zeros(X.shape[1])
    for _ in range(steps): w -= lr * X.T @ (1 / (1 + np.exp(-X @ w)) - y) / len(y)
    return lambda Z: 1 / (1 + np.exp(-np.c_[np.ones(len(Z)), Z] @ w))

# ---------------- ТЕСТ 1: дождь завтра в Сиэтле (2012–2015) ----------------
rows = list(csv.DictReader(open(DATA)))
rain = np.array([float(r["precipitation"]) > 0 for r in rows], float)
month = np.array([int(r["date"].split("/")[1]) for r in rows])
X = np.array([[float(r["precipitation"]), float(r["temp_max"]) - float(r["temp_min"]),
               float(r["wind"]), math.sin(2 * math.pi * m / 12), math.cos(2 * math.pi * m / 12)]
              for r, m in zip(rows, month)])
ys = rain[1:]; today = rain[:-1]; Xt = X[:-1]; mt = month[:-1]
split = sum(1 for r in rows[:-1] if r["date"] < "2014")        # учимся на 2012–2013, проверяем 2014–2015
tr = slice(0, split)
br = ys[tr].mean()
p_after_rain = ys[tr][today[tr] == 1].mean(); p_after_dry = ys[tr][today[tr] == 0].mean()
by_month = {m: ys[tr][mt[tr] == m].mean() for m in range(1, 13)}
mu, sd = Xt[tr].mean(0), Xt[tr].std(0)
lr = fit_logreg((Xt[tr] - mu) / sd, ys[tr])
experts = {
    "монетка 50%": np.full(len(ys), .5),
    "шум (случайные числа)": np.array([rng.random() for _ in ys]),
    "базовая частота": np.full(len(ys), br),
    "инерция (как сегодня)": np.where(today == 1, p_after_rain, p_after_dry),
    "сезон (по месяцу)": np.array([by_month[m] for m in mt]),
    "наоборот (ложная идея)": np.where(today == 1, 1 - p_after_rain, 1 - p_after_dry),
    "модель по погоде сегодня": lr((Xt - mu) / sd),
}
report("ТЕСТ 1. Будет ли завтра дождь? Сиэтл, учёба 2012–13, проверка 2014–15", ys, experts, split)

# ---------------- ТЕСТ 2: отрицательный контроль — те же данные, ответы перемешаны ----------------
ys_shuf = ys.copy(); np.random.default_rng(7).shuffle(ys_shuf[split:])
report("ТЕСТ 2. КОНТРОЛЬ: ответы 2014–15 перемешаны (сигнала нет по определению)", ys_shuf, experts, split)

# ---------------- ТЕСТ 3: биткоин, вверх или вниз на следующем шаге (~3 дня), декабрь 2025 – декабрь 2026 ----------------
px = np.array(json.load(open("data/btc365.json")))
up = (np.diff(px) > 0).astype(float); yb = up[1:]; last = up[:-1]
sb = len(yb) // 2; trb = slice(0, sb)
pu_u = yb[trb][last[trb] == 1].mean(); pu_d = yb[trb][last[trb] == 0].mean()
ret5 = np.array([px[i + 1] / px[max(0, i - 4)] - 1 for i in range(len(yb))])
experts_b = {
    "монетка 50%": np.full(len(yb), .5),
    "шум (случайные числа)": np.array([rng.random() for _ in yb]),
    "базовая частота": np.full(len(yb), yb[trb].mean()),
    "импульс (как прошлый шаг)": np.where(last == 1, pu_u, pu_d),
    "возврат к среднему": np.where(ret5 > 0, .4, .6),
    "тренд": np.where(ret5 > 0, .6, .4),
}
mix_b = report("ТЕСТ 3. Биткоин: вверх или вниз через ~3 дня (CoinGecko, 120 точек за год)", yb, experts_b, sb)
