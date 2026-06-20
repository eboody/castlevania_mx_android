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
	MX_AI.MOVE,
	MX_AI.AIM,
	MX_AI.ATTACK,
	MX_AI.ATTACK,
];

event_inherited();

spawn_gibs = objGibsBoneBroken;
hp = 40;

mx_col_init();

fully_deployed = false;
spine_parts_max = spine_parts;
spine_delay = mx_time_seconds(0.15);
death_delay = mx_time_seconds(0.25);
move_amplitude = 16;
move_to = ystart;
move_delay = mx_time_seconds(0.25);
move_duration = mx_time_seconds(3);
projectile_aim_duration = mx_time_seconds(1);
projectile_duration = mx_time_seconds(3);
projectile_delay = mx_time_seconds(0.5);
projectile_frequency = round(mx_time_seconds(0.065)); // 4 frames

// animation is manually controlled
image_speed = 0;
image_index = 0;