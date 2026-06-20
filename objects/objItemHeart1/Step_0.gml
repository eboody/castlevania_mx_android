/// @desc fall in a wave pattern
event_inherited();

// while falling, horizontally move back & forth
if (0 < yspeed) {
	xspeed = cos(y / 8) * dir;
}

// stop "skip-slide" when it hits the ground	
if (mx_col_on_ground()) {
	xspeed = 0;
	yspeed = 0;
}