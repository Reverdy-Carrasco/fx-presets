// ripple: the example of docs/for-pack-authors.md. An effect with two knobs and a mode of its own, kept in its presets.
// The sound goes through unchanged: what matters here is the data.
#include "build_r6e_card.h"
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
    op1f_log(3, "op1f/ripple.cpp", 34, "mode %i on place %i", (int)p->mode, (int)place);
    return 1;                                                           // taken
}

static const FxPresets my_presets = { sizeof(FxPresets), "ripple", my_save, my_load };

extern "C" void ripple_frame(const Op1fFrame* now) OP1F_NAMED("ripple_frame");
extern "C" void ripple_frame(const Op1fFrame*) {
    static int joined;
    if (!joined) { joined = 1; fx_presets_join(&my_presets); }
}
extern "C" void ripple_process(const Op1fEffectBlock* now) OP1F_NAMED("ripple_process");
extern "C" void ripple_process(const Op1fEffectBlock*) {}
