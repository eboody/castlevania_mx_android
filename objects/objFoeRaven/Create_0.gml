// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.AIM,
	MX_AI.ATTACK,
];

event_inherited();

foe_goes_oob = true;

mx_col_init();
	
eyesight = 160;
// on EASY and NORMAL fly slower
fly_speed_max = 1;
fly_speed = 0.1;
fly_delay = mx_time_seconds(0.75);
fly_duration = mx_time_seconds(2);
aim_duration = mx_time_seconds(1);
dest_x = 0;
dest_y = 0;

if (MX_DIFFICULTY.HARD <= scope.mx_state_difficulty) {
	fly_speed_max = 2;
	fly_speed = 0.25;
}