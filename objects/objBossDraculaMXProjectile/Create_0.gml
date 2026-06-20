event_inherited();

// aim at Simon, move very slowly
move_towards_point(parPlayer.x, parPlayer.y, 1);

// transform sprite to aim at target
image_angle = direction;

// this will store motion vector to resume from pause
xspeed = hspeed;
yspeed = vspeed;

// make the ghostly skull always appear chin-down
if (90 < image_angle && 270 > image_angle) {
	image_yscale = -image_yscale;
}

foe_trails = true;
foe_trails_timer = 16; // frames, depends on foe's animation speed

// spawn trails on next frame
alarm[0] = 1;

mx_audio_play_sfx(sndMeteorDash);