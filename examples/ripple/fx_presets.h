// fx_presets.h: presets for what your own effect keeps beside its four knobs, in the unit's list of effects.
//
// You may not need it. The pack "fx presets" shows presets beside every effect of the list: hold T3 to save, shift + T3
// to load, rename and delete. An effect of a pack (open-field, level 8) gets them with nothing to do: its four knobs are
// saved and loaded for it.
//
// Join when your effect is a layer (base 35), has more values than its knobs' (base 65), or keeps a mode, a pattern or a
// switch of its own. A layer, or an effect with more values, has no presets until it joins: its T3 held is left to your
// pack. Copy this file into your pack: no permission to ask, no credit needed, no build dependency (0BSD: use, change and
// share it freely).
//
// Nothing to do when "fx presets" is not on the unit: the name below is optional, your pack runs as before.
//
//   static int my_save(unsigned place, void* out, unsigned room) { ...; return bytes; }     // 0 or less: nothing to save
//   static int my_load(unsigned place, const void* data, unsigned bytes) { ...; return 1; } // 0: not a preset of yours
//   static const FxPresets presets = { sizeof(FxPresets), "my-fx", my_save, my_load };
//
//   // at your first frame, from your frame function:
//   if (!joined) { joined = 1; fx_presets_join(&presets); }
//
// The rules
//   - `fx` is the name in your effect's ask (recipe.json), not its label.
//   - Join at your first frame: the presets on the disk are read just after it.
//   - `place` is where it plays: 0 to 7 a synth slot, 8 to 15 a drum slot, 16 the master. All of them see the same presets.
//   - Your effect is on the place already when `load` is called, its four knobs set: set the rest there, nothing else.
//     A layer has no knobs of its own: the unit's effect under it is left alone, save what you need of it yourself.
//   - Both functions are called on the display thread, one at a time, never inside your own frame function. Your process
//     and key functions may run meanwhile: share single words, or use op1f_mask.
//   - `save` must change nothing: it is also called when the list opens, to keep the current settings. Those bytes may
//     go back to `load`.
//   - A preset is your bytes, as you wrote them, 4,096 at most. Begin with a version number of your own, so that a
//     later version of your pack can read the presets of an earlier one.
//   - `load` gets exactly what `save` gave. The buffer is not yours once you come back: copy what you keep.
//   - The table and its name stay in place while the unit runs (constant data).
#ifndef FX_PRESETS_H
#define FX_PRESETS_H

struct FxPresets {
    unsigned bytes;                                                       // sizeof(FxPresets)
    const char* fx;                                                       // your effect's name, 1 to 15 characters
    int (*save)(unsigned place, void* out, unsigned room);                 // the bytes written, 0 or less for none
    int (*load)(unsigned place, const void* data, unsigned bytes);         // not 0 when it was taken
};
enum { FX_PRESETS_ROOM = 4096 };

#ifndef FX_PRESETS_HOST
extern "C" int op1f_fx_presets_join(const FxPresets*) asm("op1f_fx_presets_join") __attribute__((weak));

// Not 0 when "fx presets" is on the unit and took your effect.
static inline int fx_presets_join(const FxPresets* mine) {
    return &op1f_fx_presets_join != 0 ? op1f_fx_presets_join(mine) : 0;
}
#endif
#endif
