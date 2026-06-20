event_inherited();

foe_goes_oob = true;

mx_col_init();
	
aim_acceleration = 0.05;
aim_maxspeed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 2.25 : 2.5;
returning = false;
return_timer = mx_time_seconds(MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 2.5 : 3); // air time before returning
return_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 5 : 6; // per frame
return_grab = 24; // distance from the Grim Reaper
rotation_speed = 45; // per frame, align to 45º
rotation_speed = 22.5; // per frame, align to 45º
rotation_speed = 11.25; // per frame, align to 45º
rotation_speed = 18; // per frame, does NOT align to 45º
foe_trails = true;
foe_trails_timer = 3; // frames, depends on foe's animation speed

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

// spawn trails on next frame
alarm[0] = 1;