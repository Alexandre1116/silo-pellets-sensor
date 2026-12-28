# Sensor de nivel para silo de pellets

ESP32-C3 Super Mini + HC-SR05 (Whadda WPSE306N) na tampa do silo, com ESPHome e Home Assistant.

> Em desenvolvimento: as medidas do sensor na caixa sao provisorias (tiradas da internet), o encaixe nao foi testado e a calibracao no silo esta por fazer.

![Ligacoes](circuito/diagrama-silo-peletes.png)

## Material
- ESP32-C3 Super Mini e cabo/carregador USB-C
- HC-SR05 (WPSE306N)
- 3 resistencias de 1 kOhm (divisor do Echo, 5 V para cerca de 3,3 V)
- Fios, fita de espuma, fita dupla face e um fio de seguranca

## Ligacoes
| Sensor | ESP32-C3 |
|---|---|
| VCC | 5V |
| Trig | GPIO4 |
| Echo | 1 kOhm -> GPIO3; do GPIO3, 1 kOhm + 1 kOhm -> GND |
| GND | GND |

## Pastas
- `esphome/`: firmware. Copiar `secrets.yaml.example` para `secrets.yaml`; o Wi-Fi configura-se no portal `Silo-Setup`.
- `circuito/`: diagrama, script que o gera (`diag.py`) e simulacao do divisor (`sim.py`, ngspice).
- `caixa/v2/`: caixa compacta (OpenSCAD e STL), imprime sem suportes. `caixa/v1-grande/`: versao maior, com mais espaco para cabos.
- `home-assistant/`: `package.yaml` (percentagem), `silo-card.yaml` (desenho do silo, precisa de button-card) e `alerta-encher-silo.yaml`.
- `fotos/`: montagem (por adicionar).

O desenho do cartao segue a forma do meu silo (canto do motor e funil). A percentagem e de altura, nao de volume.

## Seguranca
Prende a caixa tambem com um fio, para nao cair no sem-fim. Desliga a alimentacao antes de mexer nas ligacoes.
