/* fx presets: the calls that need the registers by hand. No instruction of the firmware is in this file. */
.text
.align 2

/* The list of effects opened, a synth sound's or a drum sound's: called over the firmware's own three instructions (the rows moved
 * into R0, the call of the browser's open, the arguments taken off the stack). R5 the rows, R1 the row to open on, R2 the
 * observer, the fourth and fifth argument on the stack. */
.global fx_presets_open_place
.type fx_presets_open_place, STT_FUNC
fx_presets_open_place:
    R0 = R5;
    [--SP] = RETS;
    SP += -20;
    R3 = [SP + 36];
    [SP + 12] = R3;
    R3 = [SP + 40];
    [SP + 16] = R3;
    CALL fx_presets_open;
    SP += 20;
    RETS = [SP++];
    SP += 20;                           /* the arguments of the firmware's call */
    RTS;
.size fx_presets_open_place, .-fx_presets_open_place

/* The same for the master: called over the one instruction before the call (the row to open on moved into R1, the fifth
 * argument stored). The open is done here, and the firmware's own call of it passed over. */
.global fx_presets_open_master_place
.type fx_presets_open_master_place, STT_FUNC
fx_presets_open_master_place:
    R1 = R5;
    [--SP] = RETS;
    SP += -20;
    R3 = 0;
    [SP + 12] = R3;
    R3 = 1;
    [SP + 16] = R3;
    CALL fx_presets_open;
    SP += 20;
    P1 = [SP++];
    P1 += 4;
    JUMP (P1);
.size fx_presets_open_master_place, .-fx_presets_open_master_place

/* The end of the save popup's draw: called over the firmware's own three instructions (the popup's object, the draw of its
 * picture, the arguments' room taken off the stack). */
.global fx_presets_draw_place
.type fx_presets_draw_place, STT_FUNC
fx_presets_draw_place:
    R0 = [SP + 0x30];
    [--SP] = RETS;
    SP += -12;
    CALL fx_presets_draw;
    SP += 12;
    RETS = [SP++];
    SP += 20;
    RTS;
.size fx_presets_draw_place, .-fx_presets_draw_place

/* The observer's functions that are the unit's own: the same function of the unit's observer, on it. */
.type fx_presets_pass_0, STT_FUNC
fx_presets_pass_0:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 0];
    JUMP (P1);
.size fx_presets_pass_0, .-fx_presets_pass_0
.type fx_presets_pass_1, STT_FUNC
fx_presets_pass_1:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 4];
    JUMP (P1);
.size fx_presets_pass_1, .-fx_presets_pass_1
.type fx_presets_pass_2, STT_FUNC
fx_presets_pass_2:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 8];
    JUMP (P1);
.size fx_presets_pass_2, .-fx_presets_pass_2
.type fx_presets_pass_3, STT_FUNC
fx_presets_pass_3:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 12];
    JUMP (P1);
.size fx_presets_pass_3, .-fx_presets_pass_3
.type fx_presets_pass_4, STT_FUNC
fx_presets_pass_4:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 16];
    JUMP (P1);
.size fx_presets_pass_4, .-fx_presets_pass_4
.type fx_presets_pass_5, STT_FUNC
fx_presets_pass_5:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 20];
    JUMP (P1);
.size fx_presets_pass_5, .-fx_presets_pass_5
.type fx_presets_pass_6, STT_FUNC
fx_presets_pass_6:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 24];
    JUMP (P1);
.size fx_presets_pass_6, .-fx_presets_pass_6
.type fx_presets_pass_7, STT_FUNC
fx_presets_pass_7:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 28];
    JUMP (P1);
.size fx_presets_pass_7, .-fx_presets_pass_7
.type fx_presets_pass_8, STT_FUNC
fx_presets_pass_8:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 32];
    JUMP (P1);
.size fx_presets_pass_8, .-fx_presets_pass_8
.type fx_presets_pass_9, STT_FUNC
fx_presets_pass_9:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 36];
    JUMP (P1);
.size fx_presets_pass_9, .-fx_presets_pass_9
.type fx_presets_pass_11, STT_FUNC
fx_presets_pass_11:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 44];
    JUMP (P1);
.size fx_presets_pass_11, .-fx_presets_pass_11
.type fx_presets_pass_12, STT_FUNC
fx_presets_pass_12:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 48];
    JUMP (P1);
.size fx_presets_pass_12, .-fx_presets_pass_12
.type fx_presets_pass_14, STT_FUNC
fx_presets_pass_14:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 56];
    JUMP (P1);
.size fx_presets_pass_14, .-fx_presets_pass_14
.type fx_presets_pass_15, STT_FUNC
fx_presets_pass_15:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 60];
    JUMP (P1);
.size fx_presets_pass_15, .-fx_presets_pass_15
.type fx_presets_pass_16, STT_FUNC
fx_presets_pass_16:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 64];
    JUMP (P1);
.size fx_presets_pass_16, .-fx_presets_pass_16
.type fx_presets_pass_17, STT_FUNC
fx_presets_pass_17:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 68];
    JUMP (P1);
.size fx_presets_pass_17, .-fx_presets_pass_17
.type fx_presets_pass_18, STT_FUNC
fx_presets_pass_18:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 72];
    JUMP (P1);
.size fx_presets_pass_18, .-fx_presets_pass_18
.type fx_presets_pass_19, STT_FUNC
fx_presets_pass_19:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 76];
    JUMP (P1);
.size fx_presets_pass_19, .-fx_presets_pass_19
.type fx_presets_pass_20, STT_FUNC
fx_presets_pass_20:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 80];
    JUMP (P1);
.size fx_presets_pass_20, .-fx_presets_pass_20
.type fx_presets_pass_21, STT_FUNC
fx_presets_pass_21:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 84];
    JUMP (P1);
.size fx_presets_pass_21, .-fx_presets_pass_21
.type fx_presets_pass_22, STT_FUNC
fx_presets_pass_22:
    P1.H = fx_presets_real;
    P1.L = fx_presets_real;
    R0 = [P1];
    P1 = R0;
    P1 = [P1];
    P1 = [P1 + 88];
    JUMP (P1);
.size fx_presets_pass_22, .-fx_presets_pass_22

.section .rodata
.balign 4
.global fx_presets_observer_table
.type fx_presets_observer_table, STT_OBJECT
fx_presets_observer_table:
    .long fx_presets_pass_0
    .long fx_presets_pass_1
    .long fx_presets_pass_2
    .long fx_presets_pass_3
    .long fx_presets_pass_4
    .long fx_presets_pass_5
    .long fx_presets_pass_6
    .long fx_presets_pass_7
    .long fx_presets_pass_8
    .long fx_presets_pass_9
    .long fx_presets_pick
    .long fx_presets_pass_11
    .long fx_presets_pass_12
    .long fx_presets_delete
    .long fx_presets_pass_14
    .long fx_presets_pass_15
    .long fx_presets_pass_16
    .long fx_presets_pass_17
    .long fx_presets_pass_18
    .long fx_presets_pass_19
    .long fx_presets_pass_20
    .long fx_presets_pass_21
    .long fx_presets_pass_22
.size fx_presets_observer_table, .-fx_presets_observer_table

/* The room: zeroed data, which the loader fills with the instructions our jump displaces and a jump back. */
.section .bss
.balign 4
.global fx_presets_name_room
.type fx_presets_name_room, STT_OBJECT
fx_presets_name_room:
    .space 16
.size fx_presets_name_room, .-fx_presets_name_room
