scope = global; // reduce variable lookup

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.ATTACK,
	MX_AI.MOVE,
];

event_inherited();

hp = 160;
////DEBUG
//hp = 3;

// prevent damage stacking
foe_is_damaged = false;

// Dracula is the only enemy that deals double damage
// but his Ghost does not
damage = 2;

mx_col_init();

// dracula will appear on these spots (x-axis)
position_left = 64;
position_left_centre = 144;
position_right_centre = 256;
position_right = 320;

attack_frequency = round(mx_time_seconds(0.65));
attack_cooldown = mx_time_seconds(2);

disappear_duration = mx_time_seconds(3);
disappear_fade_duration = mx_time_seconds(2);
appear_duration = mx_time_seconds(1);

move_maxspeed = 4;
move_speed = 1;
dest_x = 0;

foe_is_fading = true;
fade_timer = 0;

foe_trails = false;
foe_trails_timer = 3; // frames, depends on foe's animation speed

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

// you don't belong in the world!
with (instance_create_depth(x, y, depth, objPopupText)) {
	text_value = "Have at you!";
	text_colour = c_white;
	text_background = cRed;
}

// show boss bar
scope.mx_state_boss_name = "The Count";
scope.mx_state_boss_hp_max = hp;
scope.mx_state_boss_hp = hp;