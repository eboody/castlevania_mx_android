// fly up and backwards
hspeed = 3; // this should be modified by the caller
vspeed = irandom_range(-5, -1);

// this will be inverted because angles are set counter-clockwise
rotation_angle = 36; // 0 => RIGHT

paused_hspeed = 0;
paused_vspeed = 0;

////REVIEW ricohet sound maybe sndTimpani?
mx_audio_play_sfx(sndGlassBreak);