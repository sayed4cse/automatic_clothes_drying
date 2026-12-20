# Automatic Clothes Drying System Using Arduino UNO

[![CI](https://github.com/YOUR-USERNAME/automatic-clothes-drying-arduino-uno/actions/workflows/ci.yml/badge.svg)](https://github.com/YOUR-USERNAME/automatic-clothes-drying-arduino-uno/actions/workflows/ci.yml)

Low-cost, rain-triggered clothes rack: an **Arduino UNO** reads an analog **rain sensor** (YL-83) and drives a **servo motor** that moves the rack to the retracted position (0°) when rain is sensed and back to the exposed position (90°) when it is dry. This repository contains the IEEE-format paper and everything needed to reproduce its figures, code and simulation results.

> **Status:** prototype and software-in-the-loop simulation. The paper has **no hardware measurements yet**; `data/Experiment_Data_Sheet.xlsx` is the template for them. All timing and noise results in the paper are simulations of the firmware and are labeled as such.

## Contents

| Folder | What is inside |
|--------|----------------|
| `paper/` | IEEE paper (`.docx` and `.pdf`, 4 pages, 10 references) |
| `firmware/` | Arduino sketch `clothes_drying/clothes_drying.ino` (Listing 1) and a simulation-only hysteresis variant |
| `simulation/` | Virtual-clock simulation of the firmware (C++ mock of the Arduino API, Makefile, stored results) |
| `figures/` | Figures 1–5 (PNG, ≥ 400 dpi, 3.4 in wide) with Python scripts and the source photo |
| `docs/` | Diagram sources (Mermaid, PlantUML), simulation method, figure index, review report, changelog |
| `literature/` | Literature matrix of the 10 cited papers (XLSX, CSV), BibTeX, verification notes |
| `hardware/` | Bill of materials (BDT and USD) and wiring table |
| `data/` | Experiment data sheet for the hardware trials (to be filled with measured values) |
| `tests/` | Checks that the simulation reproduces the numbers quoted in the paper |

## Quick start

**Firmware (Arduino IDE or `arduino-cli`)**
1. Open `firmware/clothes_drying/clothes_drying.ino` (library: *Servo*, bundled with the IDE), select *Arduino UNO*, upload.
2. Wire as in `hardware/wiring.md`: sensor **AO → A0**, servo **signal → D9**, shared 5 V and GND. Serial monitor: 9600 baud.

**Simulation (no hardware, needs `g++` and Python 3)**
```bash
make sim      # builds and runs the three simulations, writes simulation/results_*.txt
make test     # checks the numbers against the paper
```

**Figures (needs `pip install -r figures/scripts/requirements.txt`)**
```bash
make figures  # regenerates figures/fig1..fig5 PNGs
```

## Key results (simulation of the firmware, not hardware measurements)

| Quantity | Value |
|----------|-------|
| Full 90° movement (91 servo writes × 10 ms) | 0.90 s |
| Rain onset → rack at 0° (min / mean / max) | 0.90 / 1.16 / 1.40 s |
| Worst case (brief rain reading, then dry) | 2.31 s |
| Logic vs. Eq. (1) over all 1024 ADC values | 0 mismatches |
| Reading alternating around the threshold, single threshold | 43 reversals/min, servo moving ~65 % of the time |
| Gaussian noise σ = 5 / 10 / 20 counts, single threshold vs. ±25 hysteresis | 31.7 / 31.8 / 31.8 vs. 0.00 / 0.65 / 10.6 reversals/min |

Hardware cost of the prototype: **960 BDT ≈ US$7.66** (1 USD = 125.40 BDT) — see `hardware/bill_of_materials.csv`.

## Known open points
* Hardware trials (accuracy, response time, false triggers) are still to be done: use `data/Experiment_Data_Sheet.xlsx`.
* Power source: the bill of materials lists a 9 V battery, the prototype photograph shows a two-cell 18650 holder — confirm and align.
* Servo pin: the firmware uses **D9** (an older Fritzing drawing showed D8).
* The sketch was transcribed from the author's source document: verify it against the sketch on the real board.

## How to cite
See `CITATION.cff` (GitHub shows a *Cite this repository* button). Update the paper reference once it is published.

## License
* Code (`firmware/`, `simulation/`, `figures/scripts/`, `tests/`): **MIT** (see `LICENSE`).
* Paper, figures, literature matrix and other documents: © 2026 Md. Abu Sayed, all rights reserved until a publication agreement is in place.

## Publishing this repository on GitHub
```bash
git init && git add . && git commit -m "Initial commit: paper, firmware, simulation, figures"
gh repo create automatic-clothes-drying-arduino-uno --public --source=. --push      # or create it on github.com and: git remote add origin ... && git push -u origin main
```
Then replace `YOUR-USERNAME` in the badge above.

---

## বাংলায় সারসংক্ষেপ
Arduino UNO, বৃষ্টি-সেন্সর (YL-83) ও servo দিয়ে তৈরি স্বয়ংক্রিয় কাপড় শুকানোর সিস্টেম: বৃষ্টি শনাক্ত হলে rack ০°-তে সরে যায়, না হলে ৯০°-তে থাকে। এই রিপোজিটরিতে আছে IEEE পেপার (DOCX ও PDF), Arduino কোড, কোডের সিমুলেশন, সব ফিগার ও তাদের স্ক্রিপ্ট, ডায়াগ্রামের সোর্স, ১০টি রেফারেন্সের ম্যাট্রিক্স, বিল অফ ম্যাটেরিয়ালস, ওয়্যারিং এবং হার্ডওয়্যার পরীক্ষার ডেটা শিট। পেপারের সময় ও নয়েজ ফলাফল **সিমুলেশন**, হার্ডওয়্যার পরিমাপ নয়। হার্ডওয়্যার পরিমাপের জন্য `data/Experiment_Data_Sheet.xlsx` ভরুন। বিস্তারিত সিদ্ধান্ত ও অবশিষ্ট কাজ `docs/REVIEW_REPORT.md`-এ।
