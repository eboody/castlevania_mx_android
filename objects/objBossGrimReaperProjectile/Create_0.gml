event_inherited();

foe_goes_oob = true;

// make sickles appear white
i_frames = mx_time_seconds(0.25);

// this must be set by spawner
direction_init = 0;
speed_init = 0;

// make all sickles appear slightly different
image_index = random(3);

mx_audio_play_sfx(sndWeaponKnife);