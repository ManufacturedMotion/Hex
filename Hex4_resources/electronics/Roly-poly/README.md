# Roly-poly

KiCad project: [Roly-poly.kicad_pro](Roly-poly.kicad_pro).

## Harness pin mapping

| JST GH SM06 pin | Main PCB label | Breakout net | MT6701 connection |
| --- | --- | --- | --- |
| 1 | +3V3 | +3V3 | U1 pin 1 VDD |
| 2 | GND | GND | U1 pin 4 GND |
| 3 | ENC_SCK | ENC_SCK | U1 pin 7 CLK |
| 4 | ENC_MOSI | unused | No MOSI input exists in SSI mode |
| 5 | ENC_MISO | ENC_MISO | U1 pin 6 DO through R1 |
| 6 | ENC_CS | ENC_CS | U1 pin 8 CSN |

U1 pin 2 MODE is strapped high for the serial interface mode. U1 pin 3 OUT and pin 5 PUSH are left unused. C1 is 100 nF and is placed close to U1's supply pins. R1 is a 33 Ω 0805 series resistor on ENC_MISO. D1 is a 6 V TVS in a SOD-323 footprint, connected across +3V3 and GND as shown in the datasheet reference. The connector footprint in the schematic is the right angle SMT header `SM06B-GHS-TB`.

The upstream image establishes the net names and connector order. JST's drawing identifies the side-entry six-position header; verify the PCB footprint orientation against the header's pin 1 mark before fabrication. The MT6701 datasheet calls the read interface SSI and defines pin 6 as DO, pin 7 as CLK, and pin 8 as CSN.

References: [NOVOSENSE MT6701 datasheet](https://www.novosns.com/enfiles/MT6701_Rev.1.8.pdf), [JST GH series drawing](https://jst.de/file/download/952/gh-connector), [JLCPCB part C3003196](https://jlcpcb.com/partdetail/NOVOSENSE-MT6701CT_STDR/C3003196).

## PCB layout

The PCB outline is a 14.00 × 8.50 mm rectangle with no mounting holes. Its opposite corners are (156.50, 117.75) mm and (170.50, 126.25) mm in KiCad coordinates. The midpoint is (163.50, 122.00) mm, identical to the nominal center of U1's SOP-8 package. The center is 7.00 mm from either side edge and 4.25 mm from either end. The [MT6701 datasheet](https://www.novosns.com/enfiles/MT6701_Rev.1.8.pdf#page=3) locates the sensing center at the package center.

Ground pours on both copper layers are joined by twelve vias. The SCK and MISO signal vias sit outside the U1 package outline. Removing the routed ground tracks and then removing any single ground via in a test copy leaves all ground pads connected after a zone refill.

The [archived v1.0 fabrication files and DRC report](releases/v1.0/) describe the earlier outline with mounting holes.
