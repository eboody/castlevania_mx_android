// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.FETCH,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.ATTACK,
	MX_AI.DROP,
];

event_inherited();

hp = 4;

mx_col_init();

yspeed_accel = 0.2;
jump_vspeed = 10;
jumped = false;
emerge_duration = mx_time_seconds(1) + irandom(60);
emerge_distance = 48;
swim_counter = 0;
swim_dir = 1;
swim_turn_frequency = mx_time_seconds(1);
swim_speed = 0.05;
dive_duration = mx_time_seconds(1);
wander_duration = mx_time_seconds(2);
wander_end_duration = mx_time_seconds(3);
wander_xspeed = 0.8;
wander_accel = 0.2;
shoot_aim_duration = mx_time_seconds(1);
shoot_duration = mx_time_seconds(2);
shoot_recoil = 3;
dest_x = 0;
dest_y = 0;
idle_eyesight_x = 200;
idle_eyesight_y = 150;
respawn_delay = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? mx_time_seconds(1.5) : mx_time_seconds(1);

// if spawning out of water then start moving right away
if (!place_meeting(x, y, parWater)) {
	ai_step = 2;
	
	ai_now = ai_nodes[ai_step];
}