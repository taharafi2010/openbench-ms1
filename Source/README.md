# Source files

Open the `.scad` files in OpenSCAD (a recent development build with the Manifold backend is much faster). Set `MODE` at the top to choose a part.

The condenser needs the **roof** feature: switch it on under Preferences > Features, or add `--enable=roof` on the command line.

| Folder | What it makes |
|---|---|
| `flexure_stage` | Flexure body, gears, Z foot, objective holder, slide block, clips and tools. `ofm` is the modified OpenFlexure library |
| `condenser` | All condenser parts |
| `phone_head` | Phone deck, shell, floor, keys, switch plates, focus wheel, optics insert and eyepiece tower |
| `bolted_joint` | Adds the six-bolt joint to the chassis, shell, optics insert and tower. `base` holds those parts before the joint is added |
| `enclosure` | Meshes of the deck lid, crown, riser plate, accent band, keel insert and neck light tube |

The bolted joint's positions, hole sizes and bolt length are named values at the top of `ms1_bolted_joint.scad`.
