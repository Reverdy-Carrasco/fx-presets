# fx presets

An [open-field](https://github.com/LaP0573/open-field) pack for the OP-1 Field (OS 1.7.3): save, load and rename presets for every effect, the way the unit does it for its sounds.

| Hold T3 to save | SHIFT + T3 to load |
|---|---|
| ![The unit's own popup says SAVED, with the unit's own FX badge](docs/images/saved.png) | ![The list of effects in blue, with the presets of DELAY in ochre](docs/images/list.png) |

*Captured in the op1emu emulator.*

**You make an effect for open-field?** Its four knobs already have presets, with nothing to do. If it keeps more than that, one file is enough: see [the guide for pack authors](docs/for-pack-authors.md).

## Use

| To | Do this |
|---|---|
| **Save** | Hold T3 for two seconds |
| **Open the list** | SHIFT + T3 (for the master: from the effect's page in the mixer) |
| **Choose an effect** | Blue knob |
| **Load a preset** | Ochre knob: each preset loads as you reach it |
| **Get your settings back** | Ochre knob, left past the first preset |
| **Rename** | T1 |
| **Delete** | T4, then T4 again to confirm |

![Renaming a preset, with the unit's own editor](docs/images/rename.png)

- It works with every effect of the unit's list, on synth sounds, drum sounds and the master. All of them share the same presets.
- The list opens on the preset that is playing, after a restart too.
- A new preset is named after the date, like the unit's sounds: year, day of the year, number.

**Your settings are kept only while the list is open.** If you moved to another effect, turning left gives that effect's first settings instead. Save yours before you try presets if you want to keep them.

## Install

The pack was built and tested with the `base.pack` of open-field commit `f30430a`.

1. Copy [`out/fx presets.pack`](out/fx%20presets.pack) into `user/pk/`.
2. Restart the unit.

If the unit does not start, hold `Help` at boot to disable all packs, then delete the file.

## With other packs

- **Effects from other packs** have presets too: the pack saves their four knobs.
- **Not kept:** a mode or a pattern that a pack stores elsewhere, unless its author has joined.
- **No presets until their author joins:** effects with more settings than their four knobs (FLITTER, for example).
- **TRAIN**, from the fx train pack, keeps its own saved trains and its own hold on T3.
- [lfo presets](https://github.com/Reverdy-Carrasco/lfo-presets) and [sequencer presets](https://github.com/Reverdy-Carrasco/sequencer-presets) do the same for the LFOs and the sequencers. The three work together.

## State

**Version 2, 29 December 2026: first public release. Validated on a real OP-1 Field**, after tests in the [op1emu](https://github.com/atticusmas/op1emu) emulator.

Checked in the emulator:

- presets of every effect in the unit's list load exactly as they are in their files;
- the same for twelve effects of other packs;
- presets are still there after a restart, renamed or deleted ones included;
- a damaged file, or one from another effect, is left out, and values out of range are brought back to the knobs' limits;
- presets load while notes are held;
- the unit's own sounds still save as stock;
- it runs with 24 other packs together;
- an effect from another pack, joined with the guide's own example.

## Limits

- 99 presets for each effect, 400 in all.
- On an effect's page, a short press on T3 acts when you release the key, so that holding it does not switch the effect off.
- If a pack moves its effect to another of the unit's effects, its older presets no longer show. The files stay.

Presets are files in `user/pf/fx-presets/`. They stay there if you remove the pack.

## How it works

See [`docs/how-it-works.md`](docs/how-it-works.md).

## Build

In an open-field checkout with the open-xy toolchain, copy `examples/fx-presets/` into its `examples/`, then:

```bash
python3 -I tools/table_build.py --profile examples/fx-presets/profile.json --all
python3 -I tools/pack_build.py card \
    --recipe examples/fx-presets/recipe.json \
    --out examples/fx-presets/fx_presets_card.s
python3 -I tools/pack_build.py build3 \
    --recipe examples/fx-presets/recipe.json \
    --profile examples/fx-presets/profile.json \
    --out "out/fx presets.pack"
```

Built with open-field commit `f30430a` and open-xy commit `f10f6bd`.

No firmware binary is in this repository.

## License

MIT, see [LICENSE](LICENSE). By Reverdy-Carrasco, on top of [open-field](https://github.com/LaP0573/open-field). `fx_presets.h`, the file made to be copied into other packs, is 0BSD: no credit needed.
