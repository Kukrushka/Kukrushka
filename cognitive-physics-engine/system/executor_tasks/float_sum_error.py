"""Fixed demo task: error of naive float summation versus math.fsum. Reads params.json, writes out.json."""
import json, math, random
p = json.load(open("params.json"))
rng = random.Random(p["seed"])
xs = [rng.random() for _ in range(p["n"])]
naive = 0.0
for x in xs:
    naive += x
exact = math.fsum(xs)
json.dump(dict(n=p["n"], naive=naive, fsum=exact, abs_error=abs(naive - exact)), open("out.json", "w"))
