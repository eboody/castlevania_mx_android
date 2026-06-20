event_inherited();

foe_goes_oob = true;

mx_col_init();

// aim at player
move_towards_point(parPlayer.x, parPlayer.y, 3);
xspeed = hspeed;
yspeed = vspeed;
speed = 0;

mx_audio_play_sfx(sndMeteorDash);

// appear on top of spawner
depth = -1;