# Sensor de nivel para silo de pellets

ESP32-C3 Super Mini + HC-SR05 (Whadda WPSE306N) na tampa do silo, com ESPHome e Home Assistant.

[English summary](README.en.md)

> Montado e a funcionar no meu silo (ver fotos). As medidas da caixa vieram da internet; a fita preta nas fotos segura a caixa fechada. A leitura com o silo cheio salta entre 36,5 e 43 cm, por isso calibrei o cheio em 43 cm. O consumo em kg/h ainda nao foi verificado.

![Sensor no silo](fotos/01-sensor-no-silo.jpg)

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
- `home-assistant/`: `package.yaml` (helpers e percentagem), `automations.yaml`, `silo-card.yaml` (desenho do silo, precisa de button-card) e `alerta-encher-silo.yaml`.
- `fotos/`: montagem e circuito.

O desenho do cartao segue a forma do meu silo (canto do motor e funil). A percentagem e de altura, nao de volume.

## Seguranca
Prende a caixa tambem com um fio, para nao cair no sem-fim. Desliga a alimentacao antes de mexer nas ligacoes.

## Calibracao
Com o silo vazio, grava a distancia em `silo_distancia_vazio`; cheio, em `silo_distancia_cheio`. No meu: 109 cm e 43 cm.

## Licenca
CC BY-NC-SA 4.0.
