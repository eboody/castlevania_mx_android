scope = global; // reduce variable lookup

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.CHARGE,
	MX_AI.IDLE,
	MX_AI.CHARGE,
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
	MX_AI.CHARGE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
];

event_inherited();

hp = 75;

mx_col_init();

dest_x = 0;
dest_y = 0;
attack_frequency = 6; // frames
bound_left = room_width - 384 + 16;
bound_right = room_width - 16;
bound_top = 0 + 16;
bound_bottom = room_height - 16;

// show boss bar
scope.mx_state_boss_name = "Phantom Bat";
scope.mx_state_boss_hp_max = hp;
scope.mx_state_boss_hp = hp;