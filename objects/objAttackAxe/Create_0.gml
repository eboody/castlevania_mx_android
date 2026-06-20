event_inherited();

damage = 7;

// facing the same way as the player
hspeed = 2 * parPlayer.facing;
image_xscale = parPlayer.facing;
vspeed = -6;

paused_hspeed = 0;
paused_vspeed = 0;

mx_audio_play_sfx(sndWeaponAxe);