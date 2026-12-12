# Roly-poly

KiCad project: [Roly-poly.kicad_pro](Roly-poly.kicad_pro).

## Harness pin mapping

| JST GH SM06 pin | Main PCB label | Breakout net | MT6701 connection |
| --- | --- | --- | --- |
| 1 | +3V3 | +3V3 | U1 pin 1 VDD |
| 2 | GND | GND | U1 pin 4 GND |
| 3 | ENC_SCK | ENC_SCK | U1 pin 7 CLK |
| 4 | ENC_MOSI | unused | No MOSI input exists in SSI mode |
| 5 | ENC_MISO | ENC_MISO | U1 pin 6 DO |
| 6 | ENC_CS | ENC_CS | U1 pin 8 CSN |

U1 pin 2 MODE is strapped high for the serial interface mode. U1 pin 3 OUT and pin 5 PUSH are left unused. C1 is 100 nF and is placed close to U1's supply pins. D1 is a 6 V TVS in a SOD-323 footprint, connected across +3V3 and GND as shown in the datasheet reference. The connector footprint in the schematic is the right angle SMT header `SM06B-GHS-TB`.

The upstream image establishes the net names and connector order. JST's drawing identifies the side-entry six-position header; verify the PCB footprint orientation against the header's pin 1 mark before fabrication. The MT6701 datasheet calls the read interface SSI and defines pin 6 as DO, pin 7 as CLK, and pin 8 as CSN.

References: [NOVOSENSE MT6701 datasheet](https://www.novosns.com/enfiles/MT6701_Rev.1.8.pdf), [JST GH series drawing](https://jst.de/file/download/952/gh-connector), [JLCPCB part C3003196](https://jlcpcb.com/partdetail/NOVOSENSE-MT6701CT_STDR/C3003196).

## PCB layout

The board has a 26.6 x 26.5 mm rounded five-sided outline with its lower corners tapered inward to a 10.7 mm connector-side base. U1 geometric center is at KiCad board coordinate (163.5, 113.6) mm, exactly at the centroid of three 3.2 mm non-plated M3 clearance holes at (163.5, 103.2077), (154.5, 118.7962), and (172.5, 118.7962) mm. These holes form an 18 mm equilateral pattern. The JST GH side-entry connector is along the lower edge; the connector-side board edge is at y=125.5 mm, leaving 1.0 mm between the edge and the outer edge of its mounting pads. The outline retains clearance around the mounting holes and routed connector. The repository Hexapod logo is on B.SilkS, enlarged and centered, and as a smaller filled white silhouette on F.SilkS, to the left of the top mounting hole. The front silkscreen also reads `HEX4 ENCODER V1.0` and `Nov. 2026`.

Both SCK vias are 0.8 mm diameter with 0.4 mm drills. They are routed clear of SMT pads; a geometry check found no via/SMD pad overlap. Pin 4 (ENC_MOSI) remains unconnected because the MT6701 SSI read interface has no MOSI input.

The [supplied v1.0 fabrication files and DRC report](releases/v1.0/) are archived with their original filenames.

The MT6701 sensing center is at the geometric center of its SOP-8 package (KiCad board coordinate x=163.5 mm, y=113.6 mm), coincident with the centroid of the mounting-hole centers. Align the magnet to this point; the datasheet recommends a 0.5–2.0 mm sensor-to-magnet gap and limits offset to 0.3 mm. Before fabrication, confirm the three-hole pattern and connector clearance against the joint CAD/mechanical design. The mounting hole locations are an initial proposal because the motor/joint bolt pattern was not provided.
