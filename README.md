# Pellet silo level sensor

ESP32-C3 Super Mini + HC-SR05 ultrasonic sensor under the silo lid, running ESPHome, shown in Home Assistant.

![Sensor in the silo](photos/01-sensor-in-silo.jpg)

![Wiring](circuit/wiring-diagram.png)

![Electronics on the bench](photos/05-electronics.jpg)

## Home Assistant card
![Home Assistant card: full, almost empty and no signal](photos/06-home-assistant-card.png)

The card shows the level inside the silo shape, and blinks a warning when the silo is almost empty or the sensor stops reporting. (Image rendered from `silo-card.yaml` with example values.)

## Parts
- ESP32-C3 Super Mini and USB-C cable/charger
- HC-SR05 (Whadda WPSE306N)
- 3 x 1 kOhm resistors (Echo divider, 5 V down to about 3.3 V)
- Wires, foam tape, double-sided tape and a safety tether

## Wiring
| Sensor | ESP32-C3 |
|---|---|
| VCC | 5V |
| Trig | GPIO4 |
| Echo | 1 kOhm to GPIO3; from GPIO3, 1 kOhm + 1 kOhm to GND |
| GND | GND |

OUT is not connected.

## Folders
- `esphome/`: firmware. Copy `secrets.yaml.example` to `secrets.yaml`.
- `circuit/`: diagram, the script that draws it (`diag.py`) and the divider simulation (`sim.py`, ngspice).
- `case/v2/`: compact case (OpenSCAD and STL), prints without supports. `case/v1-large/`: bigger version with more cable room.
- `home-assistant/`: `package.yaml` (helpers and level percentage), `automations.yaml`, `silo-card.yaml` (silo drawing, needs button-card) and `fill-silo-alert.yaml` (needs card-mod).
- `photos/`: installation and circuit.

## Setup
1. Flash `esphome/pellet-silo.yaml`, then set Wi-Fi through the `Silo-Setup` access point.
2. Add `home-assistant/package.yaml` and `automations.yaml`, then the two cards.
3. Check the distance entity is `sensor.pellet_silo_distance`, or rename it in the YAML files.
4. Calibrate: with the silo empty, store the distance in `silo_distance_empty`; full, in `silo_distance_full`. Mine are 109 cm and 43 cm.

The card draws the shape of my silo (motor corner and funnel). The percentage is height, not volume.

## Honest notes
Case dimensions came from online sources; in the photos the case is held with tape. With a full silo my readings jump between 36.5 and 43 cm. The learned kg/h figure is not verified yet.

## Safety
Tether the case so it cannot fall into the auger. Unplug before touching the wiring.

## License
CC BY-NC-SA 4.0.
