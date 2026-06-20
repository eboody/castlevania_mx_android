// because this will only have two behaviours
// there's no need for AI think nodes

event_inherited();

spawn_gibs = objGibsBloodGoo;

mx_col_init();

yspeed_accel = 0.2;
walkspeed = 2;
is_ready = false;

// make sure it does not spawn inside a wall
if (24 > x) {
	x = 24;
}
		
if (336 < x) {
	x = 336;
}