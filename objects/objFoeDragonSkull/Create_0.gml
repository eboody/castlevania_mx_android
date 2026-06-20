// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.AIM,
	MX_AI.ATTACK,
	MX_AI.AIM,
	MX_AI.ATTACK,
	MX_AI.AIM,
];

event_inherited();

spawn_gibs = objGibsBone;
spawn_gibs_height = 0;
hp = 24;

mx_col_init();

yspeed_accel = 0.2;
fallspeed = 4;
eyesight = irandom_range(160, 320);
startled_timer = 0;
startled_duration = mx_time_seconds(1);
patrol_turn_frequency = mx_time_seconds(2);
stare_duration = irandom_range(mx_time_seconds(1), mx_time_seconds(2));
attack_aim_duration = mx_time_seconds(0.5);
attack_duration = mx_time_seconds(1);
flame_eyesight = 40;
flame_eyesight_y = 32;

// reduce dragonskulls projectiles to 2 on EASY and NORMAL
frequency = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 10 : 20;

// stacking dragonskulls face opposite directions
is_stacked = false;

// dragonskulls do not use flame attack on EASY
use_flame = MX_DIFFICULTY.NORMAL <= scope.mx_state_difficulty;

image_xscale = 0 == foe_facing ? 1 : foe_facing;

// animation is manually handled
image_speed = 0;