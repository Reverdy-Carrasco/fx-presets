# How it works

The unit shows its effects and its sounds with the same browser: rows in blue, each with a list in ochre. For the effects, the firmware leaves the ochre list empty. This pack fills it.

It changes five places of the firmware. The loader checks each place before changing it. Addresses are for the stock `os.ldr` 1.7.3, SHA-256 `d134eb1ac7ad88e8370d988329cd5d7419f016005b1d269034f9cf7166fad0ec`.

| Address | What the pack does there |
|---|---|
| `0x8c0d6312`, `0x8c0b7596`, `0x8c0ba740` | Opens the list of effects, synth, drum and master: gives the browser the rows with their presets |
| `0x8c0bfb08` | Confirms a name: renames our file instead of a sound |
| `0x8fc63e1c` | Draws the SAVING popup: lays the unit's own FX badge in the place of a sound's |

Source: `fx_presets.cpp`, `fx_presets.s`.

- **Keys and knobs in the list.** No place is changed for them. The browser's controller is one object, made once. At the first list, the pack gives it a copy of its table of functions, with three of ours in it. They pass on every list that is not our own.
- **Beside lfo presets and sequencer presets.** No place is shared.
- **The badge** comes from the picture of the unit's own LFO OFF and FX OFF notices, `lfo_popup.svg`. The pack draws that one part, and changes nothing in the picture.
- **The data.** A preset is the effect's name and its eight settings, as the firmware writes them in a sound's file (`fx_type`, `fx_params`).
- **An effect of another pack** keeps its four knobs in the same settings, on the unit's effect it rides. The preset also names that effect (`fx_rides`): the numbers only make sense there.
- **Loading.** The settings stay in memory. They go onto the sound or the master on the key thread.
- **A pack's effect on the master.** The base writes its start values at the frame after the pick, so the pack writes the preset again for four frames.
- **Damaged files.** The firmware's JSON reader stops the unit when a value has an unexpected type, so the pack reads its files itself. Values are held within the knobs' limits.
- **T3 held.** On an effect's page, the pack holds the key press back and gives it to the firmware on release, unless the popup has shown.
- **Threads.** The browser runs on the key thread. Files, joined effects and the popup belong to the display thread.
- **Other packs** join through one optional name, `op1f_fx_presets_join`. See [the guide for pack authors](for-pack-authors.md).
