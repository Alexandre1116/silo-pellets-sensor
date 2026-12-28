# Pellet silo level sensor

ESP32-C3 Super Mini + HC-SR05 ultrasonic sensor under the silo lid, running ESPHome, shown in Home Assistant.

![Sensor in the silo](fotos/01-sensor-no-silo.jpg)

## Parts
- ESP32-C3 Super Mini and USB-C cable/charger
- HC-SR05 (Whadda WPSE306N)
- 3 x 1 kOhm resistors, wires, foam tape, double-sided tape, a safety tether

## Wiring
VCC to 5V, GND to GND, Trig to GPIO4. Echo goes through 1 kOhm to GPIO3, and GPIO3 goes through 2 kOhm (1 + 1) to GND. OUT is not connected.

![Wiring](circuito/diagrama-silo-peletes.png)

## Setup
1. Copy `esphome/secrets.yaml.example` to `secrets.yaml`, flash `silo-peletes.yaml`, then set Wi-Fi through the `Silo-Setup` access point.
2. Add `home-assistant/package.yaml` and `automations.yaml`. The silo drawing (`silo-card.yaml`) needs button-card; the blinking alert needs card-mod.
3. Calibrate: store the distance with the silo empty and full.

Labels in the YAML files and the card are in Portuguese. The card draws the shape of my silo and shows height, not volume.

## Honest notes
Box dimensions came from online sources; I taped mine shut. With a full silo my readings jump between 36.5 and 43 cm. Tether the box so it cannot fall into the auger, and unplug before touching wires.

License: CC BY-NC-SA 4.0.
