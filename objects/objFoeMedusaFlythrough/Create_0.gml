event_inherited();

foe_goes_oob = true;
flee_x = 64; // cull when this distance out-of-view 
topspeed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 1.75 : 2;

// face towards where the player is facing
image_xscale = -parPlayer.facing;
	
// spawn on the side the player is moving towards
// just outside the view
var viewport = mx_gfx_get_viewport();

if (0 > image_xscale) {
	x = viewport.right + 16;
} else {
	x = viewport.left - 16;
}
	
// spawn at the height of the player
// with a slight variance
y = round(parPlayer.y) + irandom_range(-16, 16);
	
// the wave's root will be this
ystart = y;