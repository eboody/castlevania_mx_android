// there's no need for AI think nodes

event_inherited();

foe_goes_oob = true;
speed_lead = 1.5;
speed_flee = 3;
lead_x = 32; // aim this distance in front of player
flee_x = 64; // cull when this distance out-of-bounds 

// face towards the player only at start
// because they will flypast the player at some point
image_xscale = parPlayer.x < x ? -1 : 1;