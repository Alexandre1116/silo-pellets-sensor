import cairosvg

o = []
def rect(x, y, w, h, fill, stroke="#333", sw=2, rx=10):
    o.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"/>')
def text(x, y, s, size=22, anchor="start", fill="#111", bold=False):
    o.append(f'<text x="{x}" y="{y}" font-family="DejaVu Sans" font-size="{size}" text-anchor="{anchor}" fill="{fill}" font-weight="{"bold" if bold else "normal"}">{s}</text>')
def wire(pts, c):
    o.append(f'<polyline points="{" ".join(f"{x},{y}" for x, y in pts)}" fill="none" stroke="{c}" stroke-width="5" stroke-linejoin="round"/>')
def dot(x, y, c="#111"):
    o.append(f'<circle cx="{x}" cy="{y}" r="8" fill="{c}"/>')

text(40, 50, "Sensor de peletes: ligações", 32, bold=True)

# ESP32-C3 (USB-C em cima)
rect(60, 140, 300, 500, "#e8eef7")
rect(160, 112, 100, 45, "#bbb")
text(210, 142, "USB-C", 18, "middle")
text(80, 200, "ESP32-C3", 24, bold=True)
text(80, 230, "Super Mini", 20)
text(80, 258, "lado dos componentes", 16)
pins = {"5V": 300, "GND": 370, "3V3": 440, "GPIO4": 510, "GPIO3": 580}
for n, y in pins.items():
    dot(360, y)
    text(342, y + 8, n, 22, "end", bold=True)
text(80, 448, "(livre)", 17, fill="#666")

# Sensor
rect(940, 140, 300, 500, "#e6f4ea")
text(1220, 190, "Sensor HC-SR05", 24, "end", bold=True)
text(1220, 220, "WPSE306N", 20, "end")
s = {"VCC": 300, "Trig": 370, "Echo": 440, "OUT": 510, "GND": 580}
for n, y in s.items():
    dot(940, y)
    text(958, y + 8, n, 22, bold=True)
text(1220, 518, "não ligar", 18, "end", "#666")

# fios
wire([(360, 300), (940, 300)], "#d32f2f")                              # 5V
text(650, 288, "vermelho: 5V a VCC", 19, "middle")
wire([(360, 510), (440, 510), (440, 370), (940, 370)], "#f9a825")      # Trig
text(650, 358, "amarelo: GPIO4 a Trig", 19, "middle")

# divisor: Echo - R1 - no - R2 - R3 - GND
def res(x, y, label, vert=False):
    if vert:
        rect(x - 20, y, 40, 90, "#f3dfb6", rx=8)
        text(x + 32, y + 52, label, 19, bold=True)
    else:
        rect(x, y - 20, 110, 40, "#f3dfb6", rx=8)
        text(x + 55, y - 30, label, 19, "middle", bold=True)

wire([(940, 440), (780, 440)], "#1976d2")
res(670, 440, "R1 = 1 kΩ")
wire([(670, 440), (560, 440)], "#2e7d32")
wire([(560, 440), (500, 440), (500, 580), (360, 580)], "#2e7d32")       # no -> GPIO3
dot(560, 440, "#2e7d32")
text(532, 612, "verde: GPIO3", 19, "end")
wire([(560, 440), (560, 480)], "#2e7d32")
res(560, 480, "R2 = 1 kΩ", True)
wire([(560, 570), (560, 610)], "#555")
res(560, 610, "R3 = 1 kΩ", True)
wire([(560, 700), (560, 750)], "#111")

# massa
wire([(360, 370), (400, 370), (400, 750), (900, 750), (900, 580), (940, 580)], "#111")
dot(560, 750)
text(730, 784, "preto: GND comum", 19, "middle")

rect(40, 815, 1200, 150, "#fff8e1", "#c9a227")
text(60, 855, "1. Desliga o USB enquanto ligas os fios.", 22)
text(60, 892, "2. O Echo NUNCA vai direto ao ESP: passa por R1. R2 + R3 vão para GND.", 22)
text(60, 929, "3. Confirma os nomes impressos nas placas antes de ligar. O pino 3V3 fica livre.", 22)

svg = f'<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="990"><rect width="1280" height="990" fill="white"/>{"".join(o)}</svg>'
open("diagrama.svg", "w").write(svg)
cairosvg.svg2png(bytestring=svg.encode(), write_to="diagrama-silo-peletes.png", output_width=1600)
