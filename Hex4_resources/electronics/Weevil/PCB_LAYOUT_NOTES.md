# Revision G — UNROUTED STARTING LAYOUT

This is not a routed or fabrication-ready PCB. KiCad is unavailable in the execution environment and installation failed on permissions. Native load, ERC, DRC, zone fill and routing have not been performed.

Board outline: 235 × 100 mm; shorter dimension exactly 100 mm. Four copper layers: F.Cu, In1.Cu (GND zone definition), In2.Cu and B.Cu. Nominal thickness 1.6 mm; copper weights and dielectric stackup remain assumptions requiring fabricator selection. Four 3.2 mm NPTH M3 holes, centers 5 mm from each edge; 8 mm square copper keepouts reserve screw heads.

All 246 schematic components are included with pad nets. Initial rectangle-packed placement is grouped by schematic sheet, with conservative nonoverlapping geometry bounds. It is a starting arrangement, NOT final circuit-aware placement or an optimized minimum size. There are ZERO routed tracks or vias. The ground zone is unfilled and is not an electrically completed plane.

Six former through-hole capacitors now use SMT can footprints. C1/C2 use Panasonic FK J16 standard lands (EEEFK1J471AM candidate); C106/C206/C306 use FK H13 lands (EEEFK1J221AQ candidate). Manufacturer table: https://industrial.panasonic.com/cdbs/www-data/pdf/RDE0000/ABA0000C1178.pdf. C42 uses a provisional 8 mm SMT can pattern; exact matching 100 uF/25 V component remains TBD. Part values retain capacitance/voltage intent; candidate MPNs are in footprint assignments. These cans are NOT qualified for motor ripple: published candidate ratings 1.41 A and 0.8 A at 100 kHz respectively require system ripple analysis and may need parallel capacitors.

Before routing: replace preliminary placement with tightly coupled half-bridge, gate-driver, ceramic bypass and shunt groups. Keep switching-node copper compact; route each gate and return together; use Kelvin shunt sense pairs separated from switching nodes. Keep MCU decoupling at supply pins, CAN pair together over uninterrupted ground, and NTC traces away from phase outputs. Maintain continuous ground below signals; do not split return paths. Determine power copper width, pours, parallel layers and via arrays from RMS currents, copper thickness, allowable temperature rise and cooling; 30 A peak alone is insufficient. Validate buck hot loops, MOSFET thermal spreading, LDO dissipation and motor-connector ratings.

Outstanding electrical review from earlier revisions remains applicable: regeneration clamp, inrush/reverse-polarity protection, aggregate fuse limits, and fast hardware overcurrent protection. No fabrication outputs are provided.
