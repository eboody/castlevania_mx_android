event_inherited();

foe_goes_oob = true;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

mx_col_init();

xspeed = 3 * image_xscale;

mx_audio_play_sfx(sndWeaponAxe);