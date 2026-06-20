scope = global; // reduce variable lookup

thrown_object_index = 0;
flash = 0;

mx_col_init();
mx_gfx_palette_init();

// throw it upwards
yspeed_accel = 0.2;
yspeed = -3;

// toss it backwards
xspeed = -parPlayer.facing * 3;

// replace with real pickup after some time
// allowing the player to noclip through
alarm[0] = mx_time_seconds(2);