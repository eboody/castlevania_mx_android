// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
    MX_AI.IDLE,
    MX_AI.JUMP,
    MX_AI.DROP,
    MX_AI.ATTACK,
    MX_AI.MOVE,
    MX_AI.ATTACK,
    MX_AI.MOVE,
    MX_AI.THROW,
    MX_AI.MOVE,
    MX_AI.ATTACK,
];

// to make each instance perform different behaviour
// on the second one set a different sequence
if (2 == instance_number(objBossMummyMX)) {
	ai_nodes = [
	    MX_AI.IDLE,
	    MX_AI.ATTACK,
	    MX_AI.MOVE,
	    MX_AI.ATTACK,
		MX_AI.JUMP,
	    MX_AI.DROP,
	    MX_AI.MOVE,
	    MX_AI.MOVE,
	    MX_AI.ATTACK,
		MX_AI.THROW,
	];
}

// restart pool for random behaviour mid-sequence reset
// repeated behaviours to increase the frequency
// always excludes MX_AI.JUMP, MX_AI.DROP which must
// be triggered "together"
// we need this to make both mummies do different things
// and not be "in-sync"
ai_restart_pool = [
    MX_AI.IDLE,
    MX_AI.ATTACK, MX_AI.ATTACK, MX_AI.ATTACK,
    MX_AI.MOVE, MX_AI.MOVE, MX_AI.MOVE,
    MX_AI.THROW,
];

event_inherited();

foe_goes_oob = true;
hp = 100;

mx_col_init();

// spawns jumping upwards
yspeed = -2;
yspeed_accel = 0.2;
walkspeed = 1;

dest_x = 0;
dest_y = 0;
idle_duration = mx_time_seconds(1);
move_duration = mx_time_seconds(2);
move_accel = 0.1;
attack_duration = mx_time_seconds(1.25);
attack_sfx_frame = round(mx_time_seconds(0.167));
jump_x_min = 1248 + 8;
jump_x_max = 1568 - 8;
jump_y = -64;
jump_teleport_frequency = 4;
jump_wrap_counter = 0;
drop_y = -64;
drop_sfx_frame = round(mx_time_seconds(1));
drop_deploy_frame = round(mx_time_seconds(1));
drop_duration = mx_time_seconds(1);
drop_wrap_counter = 0;
throw_start = mx_time_seconds(0.5);
throw_end = mx_time_seconds(3);
throw_end_image = mx_time_seconds(3.5);
throw_duration = mx_time_seconds(4);

// on EASY only throw some projectiles (per second)
throw_wrappings_max = 20;

if (MX_DIFFICULTY.NORMAL <= scope.mx_state_difficulty) {
	throw_wrappings_max = 10;
}

if (MX_DIFFICULTY.HARD <= scope.mx_state_difficulty) {
	throw_wrappings_max = 6;
}

// show boss bar
scope.mx_state_boss_name = "Mummy Men";

total_boss_hp = 0;

with (objBossMummyMX) {
	other.total_boss_hp += hp;
}

scope.mx_state_boss_hp_max = total_boss_hp;
scope.mx_state_boss_hp = total_boss_hp;