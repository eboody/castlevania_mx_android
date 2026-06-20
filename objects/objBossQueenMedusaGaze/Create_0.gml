event_inherited();

foe_goes_oob = true;

move_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 4 : 6;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;