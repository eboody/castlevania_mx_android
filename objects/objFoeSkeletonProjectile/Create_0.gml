event_inherited();

foe_goes_oob = true;
hp = 2; // a single dagger won't be enough

mx_col_init();

yspeed_accel = 0.2;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

// thrown over to rain on Simon
yspeed = -5;
xspeed = image_xscale * random_range(0.5, 3);

mx_audio_play_sfx(sndWeaponKnife);