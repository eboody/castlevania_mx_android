event_inherited();

foe_goes_oob = true;

mx_col_init();

yspeed_accel = 0.2;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

// fly in an arc
yspeed = -4;
xspeed = image_xscale * 2;

mx_audio_play_sfx(sndWeaponKnife);