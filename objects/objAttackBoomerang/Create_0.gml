event_inherited();

damage = 6;

// fx
alarm[0] = 3;
alarm[1] = 5;

// facing the same way as the player
hspeed = 6 * parPlayer.facing;
image_xscale = parPlayer.facing;

paused_hspeed = 0;
paused_speed = 0;

mx_audio_play_sfx(sndWeaponBoomerang);