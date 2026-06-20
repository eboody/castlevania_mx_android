event_inherited();

// aim at Simon, move very slowly
move_towards_point(parPlayer.x, parPlayer.y, 1);

// transform sprite to aim at target
image_angle = direction;

// this will store motion vector to resume from pause
xspeed = hspeed;
yspeed = vspeed;

mx_audio_play_sfx(sndMeteorDash);