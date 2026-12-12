# Hex4 electronics

These boards are independent designs. Each can be used in a separate project with compatible power, signals, and firmware for its interfaces.

## Weevil · Three-motor BLDC controller

[Open Weevil in KiCad](Weevil/Weevil.kicad_pro)

- **Motor drive.** An STM32G474QET6 controls three three-phase BLDC stages designed for field-oriented control (FOC). Each stage uses a DRV8323S gate driver and six external CSD19532Q5B MOSFETs. The MCU configures the drivers over SPI and reads their shared fault signal.
- **Current and voltage sensing.** Three low-side shunts per motor feed the gate driver's integrated current-sense amplifiers, giving the MCU nine analog current signals. A separate voltage divider and filter let the MCU measure the DC bus voltage.
- **Temperature monitoring.** Each motor channel has a two-pin input for an external NTC thermistor. A fourth NTC input can monitor another point, such as the controller heatsink or enclosure. Firmware reads these channels through the MCU's ADCs.
- **Encoder feedback.** Six 3.3 V encoder headers provide two connections per motor. They share clock and data lines, with a separate chip select for each encoder. The interface exposes SCK, MOSI, and MISO.
- **Fan control.** Four independently PWM-controlled 12 V fan ports share a common PWM frequency. Each three-pin header uses the board's custom pinout of 12 V, PWM, and ground.
- **Communications and service.** A TCAN1042 CAN FD transceiver provides a non-isolated bus interface with jumper-selectable 120 Ω termination. The board also provides SWD for programming and debugging, a 3.3 V UART header, four DIP switch inputs, and activity LED and addressable LED connections.
- **Power.** A fused DC input supplies the motor stages. Two LMR36520 buck converters generate 12 V for fans and 5 V for auxiliary circuitry, and a TLV75533 regulator generates 3.3 V for logic and analog sensing. The v0.2 design assumes a 36 V-class, 10-series battery with 30–42 V normal operation. Continuous motor current and cooling are pending hardware validation. The design provides a connection for an external regeneration clamp.

## Roly-poly · Magnetic angle encoder

[Open Roly-poly in KiCad](Roly-poly/Roly-poly.kicad_pro) · [Pinout and mounting details](Roly-poly/README.md)

- **Position sensing.** An MT6701 reads the absolute angle of a rotating magnet for applications such as joint or shaft position feedback.
- **Host interface.** A side-entry six-pin JST GH connector carries 3.3 V power, ground, and the SSI signals. A compatible host supplies the clock and chip select, and Roly-poly returns angle data on its serial output. Pin 4 is unconnected.
- **Mechanical mounting.** The 26.6 × 26.5 mm board has three M3 clearance holes on an 18 mm equilateral pattern centered on the sensor, providing a reference for aligning the magnet.

## Mantis · Main controller board

[Open Mantis in KiCad](Mantis/Mantis.kicad_pro)

Mantis is the planned main control board. Its KiCad project contains a blank schematic and PCB.

## Editing and fabrication files

Open a board's `.kicad_pro` from its project folder to edit it. Keep fabrication packages under that board's `releases/<revision>/` directory.

### Fabrication snapshots

Generate the files in Fabrication Toolkit and wait for the export to finish. Leave **Archive name** blank so the plugin names the ZIP after the board. From that board's folder, run `.\Save-FabricationRelease.ps1` in PowerShell. It copies the current Gerber ZIP, BOM, placement file, designators, and IPC netlist from `production/` into the board's next numbered folder under `releases/` (`v1.0`, `v2.0`, and so on). The numbers identify export snapshots. Check DRC, schematic-to-PCB consistency, and assembly part assignments before ordering.

Weevil's `v1.0` captures its initial export. With the copper zones refilled, KiCad reported 11 silkscreen warnings, zero board DRC errors, and zero unconnected pads. The separate schematic parity check found six resistor value mismatches (R116–R121). The exported BOM has no LCSC part assignments.
