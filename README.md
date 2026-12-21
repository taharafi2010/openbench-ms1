# Open Bench MS1

A 3D-printed microscope that uses an iPhone 18 Pro as its camera and screen.

**Website:** [openbenchlab.org](https://openbenchlab.org/) · [MS1 page](https://openbenchlab.org/ms1/)

![Open Bench MS1 microscope](images/hero.png)

| | |
|---|---|
| ![Phone screen showing a specimen](images/phone.png) | ![Slide on the stage](images/specimen.png) |
| ![Side view](images/side.png) | ![Top view](images/top.png) |

## At a glance

| | |
|---|---|
| **Objective** | Plan 20×/0.40, RMS thread |
| **Eyepiece** | WF10×/20 |
| **Light** | LED grid with a 5-position aperture wheel |
| **Stage travel** | ±4.3 mm on each axis |
| **Focus travel** | ±2 mm |
| **Size** | 218 × 271 × 180 mm |
| **Printing** | PLA, no supports, 256 × 256 mm bed |

## Build one

1. Get the parts in [PARTS_LIST.txt](PARTS_LIST.txt).
2. Print the [white plates](3MF/1_White) and the [black plates](3MF/2_Black).
3. Follow [INSTRUCTION_MANUAL.pdf](INSTRUCTION_MANUAL.pdf).

## Files

| Path | What it is |
|---|---|
| [`INSTRUCTION_MANUAL.pdf`](INSTRUCTION_MANUAL.pdf) | How to print it and put it together |
| [`PARTS_LIST.txt`](PARTS_LIST.txt) | Everything to buy and print, with sizes |
| [`Electronics/MS1_wiring.pdf`](Electronics/MS1_wiring.pdf) | Wiring diagram, connection list and electronic parts |
| [`Electronics`](Electronics) | The same schematic for KiCad 8 or later |
| [`3MF/1_White`](3MF/1_White) | 6 plates in white PLA |
| [`3MF/2_Black`](3MF/2_Black) | 5 plates in matte black PLA |
| [`3MF/3_Single_parts`](3MF/3_Single_parts) | Every part as its own file |
| [`Source`](Source) | Editable CAD files |

## Cite it

Taha Rafi, *Open Bench MS1*, Zenodo. DOI: [10.5281/zenodo.25167192](https://doi.org/10.5281/zenodo.25167192)

## Licence

[CERN-OHL-S-2.0](LICENSE.txt). You can build, change, share and sell it. If you pass on a changed version, or products made from it, share your source under the same licence and keep the [notices](NOTICE.md). Anything you sell or give away must also show `github.com/taharafi2010/openbench-ms1` on the product itself.

## Credits

The moving stage is based on the [OpenFlexure Microscope](https://openflexure.org). The MS1 is not made or endorsed by the OpenFlexure project.
