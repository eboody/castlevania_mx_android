event_inherited();

fallspeed = 6;
xspeed = 2.25 * image_xscale;
yspeed = -6;

// softer arc when Simon is below
if (y < parPlayer.y) {
	yspeed = -2;
}