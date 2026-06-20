event_inherited();

damage = 3;
i_frames = 2;

// facing the same way as the player
hspeed = 9 * parPlayer.facing;
image_xscale = parPlayer.facing;

paused_hspeed = 0;

mx_audio_play_sfx(sndWeaponKnife);