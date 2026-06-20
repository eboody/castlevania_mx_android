// this is just documentation
// set variable definition foe_uses_jump_hints = true
// to make skeletons use any colFoeJump hints placed in the room
// default is false which is uses normal jumping (good for horizontal gaps)
foe_uses_jump_hints = true; ////REVIEW force use for everyone, it works better

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
if (foe_uses_jump_hints) {
	ai_nodes = [
	    MX_AI.IDLE,
	    MX_AI.MOVE,
	    MX_AI.THROW,
	    MX_AI.JUMP,
	    MX_AI.MOVE,
	    MX_AI.MOVE,
	    MX_AI.JUMP,
	    MX_AI.THROW,
	    MX_AI.MOVE,
	    MX_AI.MOVE,
	];
} else {
	ai_nodes = [
	    MX_AI.IDLE,
	    MX_AI.MOVE,
	    MX_AI.THROW,
	    MX_AI.JUMP,
	    MX_AI.THROW,
	    MX_AI.MOVE,
	    MX_AI.JUMP,
	    MX_AI.THROW,
	    MX_AI.MOVE,
	    MX_AI.THROW,
	];
}

event_inherited();

spawn_gibs = objGibsBone;
hp = 8;

mx_col_init();

yspeed_accel = 0.2;
eyesight = 240;
stop_point = 0;
idle_delay = mx_time_seconds(0.25);
move_maxspeed = 1.5;
move_speed = 0.15;
move_speed_accel = 0.25; // was 0.75
move_duration = mx_time_seconds(1);
move_frequency = round(mx_time_seconds(0.33));
pace_distance_min = 64;
pace_distance_max = 192;
cooldown_jump = mx_time_seconds(3);
jump_delay = mx_time_seconds(0.25);
ai_cooldown_jump = 0;

// how many bones this skeleton has thrown
throw_bones_self = 0;

// on EASY only throw one bone at a time
throw_bones_max = 1;

if (MX_DIFFICULTY.NORMAL <= scope.mx_state_difficulty) {
	throw_bones_max = 2;
}

if (MX_DIFFICULTY.HARD <= scope.mx_state_difficulty) {
	throw_bones_max = 3;
}