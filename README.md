# 16x16-Vedic-Multiplier-KSA
# 16×16 High-Speed Vedic Multiplier using Kogge-Stone Adders

Complete RTL-to-GDSII ASIC implementation of a 16×16 *Urdhva Tiryagbhyam* Vedic multiplier utilizing hierarchical Kogge-Stone parallel-prefix adders (`ksa_8`, `ksa_16`, `ksa_32`) on a 45nm (`gpdk045`) standard-cell process.

## Key Implementation Metrics (45nm GPDK045, `slow.lib`)
- **Functional Verification:** 10,006 vectors verified (6 directed boundary cases + 10,000 full-range random 16-bit pairs) with 0 mismatches
- **Standard Cell Count:** 1,587 cells (`4,608.7 µm²` total cell area)
- **Die / Core Dimensions:** `102.0 × 100.5 µm` die | `82.0 × 80.4 µm` core (`~70%` utilization)
- **Timing & Power:** `7.52 ns` critical path (`b[1] → p[31]`) | `378.8 µW` total power
- **Routing:** 1,624 nets routed across Metal1–Metal9

## Repository Contents
- `vedic_16x16.v`, `vedic_blocks.v`, `adders.v` — Hierarchical Verilog RTL
- `vedic_16x16_tb.v` — Self-checking testbench (10,006 test vectors)
- `vedic_16x16_netlist.v`, `vedic_16x16_post_route.v` — Genus synthesized & Innovus post-route netlists
- `vedic_16x16.gds`, `vedic_16x16.def` — Final physical layout & floorplan files
- `post_route_area.txt`, `delay_report.txt`, `power_report.txt` — Cadence QoR reports
- `vedic_16x16_VLSI_Project_Report.pdf` & `Vedic_Multiplier_16x16.pptx` — Project report and presentation deck
