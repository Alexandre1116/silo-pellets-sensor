import itertools, subprocess, re

def sim(v, a, b, c):
    open("div.cir", "w").write(f"div\nV1 echo 0 {v}\nR1 echo gpio {a}\nR2 gpio mid {b}\nR3 mid 0 {c}\n.control\nop\nprint v(gpio)\n.endc\n.end\n")
    out = subprocess.run(["ngspice", "-b", "div.cir"], capture_output=True, text=True).stdout
    return float(re.search(r"v\(gpio\) = (\S+)", out).group(1))

for v in (4.5, 5.0, 5.25, 5.5):
    vals = [sim(v, *r) for r in itertools.product((950, 1050), repeat=3)]
    print(f"{v} V: min {min(vals):.2f}  nom {sim(v,1000,1000,1000):.2f}  max {max(vals):.2f}")
print("limites C3: VIH >= 2.48 V, max 3.6 V")
