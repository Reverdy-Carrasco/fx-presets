# Give your effect presets

**You may have nothing to do.** An effect of a pack ([open-field, level 8](https://github.com/LaP0573/open-field/blob/main/docs/level-8.md)) already has presets: fx presets saves and loads its four knobs. You don't need to ask us, to be listed here, or to credit anyone.

Join if your effect keeps something else:

| Your effect | Without joining | Once joined |
|---|---|---|
| Four knobs or fewer | Presets keep everything | Not needed |
| Knobs, and a mode, a pattern or a switch of its own | Presets keep the knobs only | Presets keep all of it |
| More values than its knobs' | No presets: hold on `T3` left to you | Presets |
| A layer | No presets: hold on `T3` left to you | Presets |

![RIPPLE, an effect from another pack, in the list with its three presets](images/other-pack.png)

*RIPPLE, the example of this guide.*

If fx presets is not on the unit, nothing changes: your pack runs as before.

## 1. Copy the file

Copy [`fx_presets.h`](../examples/fx-presets/fx_presets.h) next to your sources. Its licence is 0BSD: use it, change it and share it freely, with no notice to keep.

Your `recipe.json` stays the same. Don't add `fx presets` to `works_with`: the link is optional and made when the unit starts.

## 2. Write the two functions, and join

Here is an example, for an effect with a mode beside its knobs. The whole pack is in [`examples/ripple`](../examples/ripple).

```cpp
#include "fx_presets.h"

static unsigned mode[17];                                               // what the effect keeps beside its knobs, by place

struct Preset { unsigned version, mode; };

static int my_save(unsigned place, void* out, unsigned room) {
    if (place > 16u || room < sizeof(Preset)) return 0;
    Preset* p = (Preset*)out;
    p->version = 1;
    p->mode = mode[place];
    return sizeof(Preset);                                              // the bytes written; 0 or less: nothing to save
}

static int my_load(unsigned place, const void* data, unsigned bytes) {
    const Preset* p = (const Preset*)data;
    if (place > 16u || bytes != sizeof(Preset) || p->version != 1u) return 0;   // not a preset of ours
    if (p->mode > 3u) return 0;
    mode[place] = p->mode;                                              // one word: the sound may run at any moment
    return 1;                                                           // taken
}

static const FxPresets my_presets = { sizeof(FxPresets), "ripple", my_save, my_load };
```

Then, at the top of your card's frame function:

```cpp
static int joined;
if (!joined) { joined = 1; fx_presets_join(&my_presets); }
```

That's all. Replace `ripple` with the `name` of your effect's ask in `recipe.json` (not its label). The knobs are saved for you: give only the rest.

## 3. Try it

1. Put `base.pack`, `fx presets.pack` and your pack on the unit, or in the [op1emu](https://github.com/atticusmas/op1emu) emulator.
2. Choose your effect and hold `T3` for two seconds: the popup says SAVED.
3. Change your settings, then press `SHIFT` + `T3`. The preset you just saved is highlighted: turn the ochre knob left. Your changed settings are still there.
4. Turn it right: the saved settings come back. Turn it left again: your changed settings return.

If this doesn't work, check that `fx_presets_join` returns 1. It returns 0 when fx presets is absent, when the table is incomplete, when the name is one of the unit's own or already joined, or when 16 effects have joined.

## The rules

- **`place`** is where the effect plays: 0 to 7 for the synth slots, 8 to 15 for the drum slots, 16 for the master. All of them see the same presets.
- **Join at your first frame.** The presets on the disk are read just after it.
- **Your effect is on the place already** when `load` is called, its knobs set. Set your own values there, nothing else.
- **A layer has no knobs of its own.** The unit's effect under it is left alone: save what you need of it yourself.
- **Thread.** Both functions run on the display thread, one at a time, never inside your own frame function. Your process and key functions can run meanwhile: share single words, or use `op1f_mask` for a short time.
- **`save` must change nothing.** It is also called when the list opens, to keep the current settings. Those bytes may then go back to `load`.
- **`load` can be called often**, once for each preset the knob passes, and while the sound plays.
- **Check before you change anything.** Files can be damaged or come from another version. Return 0 and leave your settings as they were.
- **The buffer is not yours** after you return. Copy what you keep.
- **Size:** 4,096 bytes at most for a preset.
- **Keep reading your old versions.** Start with a version number, so later releases can still open earlier presets.
- **Keep your effect's name, and the effect it rides.** The presets are filed under the first, and their knobs only make sense on the second.
- `my_presets` and its name stay in place while the unit runs: make them constant.

## Where presets go

`user/pf/fx-presets/<name>/`, with a space in the name written `_`. A joined effect has `.bin` files: a header of 36 bytes with the knobs, then exactly the bytes you gave. The others have `.json` files. The limits are 99 presets for each effect, and 400 in all.

Presets saved before you joined are `.json` files: they no longer show once you have joined.
