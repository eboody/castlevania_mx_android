scope = global; // reduce variable lookup

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE, // CHILL
	MX_AI.MOVE, // SWOOP
	MX_AI.IDLE, // CHILL
	MX_AI.MOVE, // DASH
	MX_AI.IDLE, // CHILL
	MX_AI.ATTACK, // THROW
	MX_AI.IDLE, // CHILL
	MX_AI.ATTACK, // SWIRL
	MX_AI.IDLE, // CHILL
	MX_AI.ATTACK, // GUILLO
	MX_AI.IDLE, // CHILL
	MX_AI.ATTACK, // DOWNPOUR
	MX_AI.MOVE, // SWOOP
];

event_inherited();

foe_goes_oob = true;
hp = 350;

mx_col_init();

// becomes more aggressive, attacks last longer
// once it drops below this hp threshold
hp_phase1 = 150;

// the reaper will move to these coordinates
dest_x = 0;
dest_y = 0;

// the reaper will gravitate towards these spots (x-axis)
position_left = 32;
position_centre = 192;
position_right = 352;

// 0 RIGHT
// 90 UP
// 180 LEFT
// 270 DOWN
sickle_direction = 0;

idle_move_duration = mx_time_seconds(1);
idle_duration = mx_time_seconds(2);
idle_speed = 0.1;
idle_maxspeed = 2;
idle_threshold = 64;

move_move_duration = mx_time_seconds(1);
move_duration = mx_time_seconds(2);
move_maxspeed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 2 : 3;
move_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 0.15 : 0.2;

guillotine_down = false;
guillotine_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 0.1 : 0.2;

// MORE turns in lower difficulties because it helps
// with pattern recognition and gives more punish opportunities
dash_maxturns = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 3 : 2;
dash_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 12 : 16;
dash_turn_distance = 256;
dash_telegraph_distance = 16;

rain_move_duration = mx_time_seconds(1);
rain_duration = mx_time_seconds(4);
rain_frequency = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 5 : 4; // frames
rain_quantity = 24;
rain_maxspeed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 2 : 3;
rain_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 0.1 : 0.15;
rain_sickle_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 3 : 4;
rain_empty_spacing = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 64 : 48;
rain_empty_centre = 0;

swirl_move_duration = mx_time_seconds(MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 1 : 0.5);
swirl_duration = mx_time_seconds(2);
swirl_speed = 0.1;
swirl_maxspeed = 2;
swirl_frequency = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 4 : 3; // frames
swirl_sickle_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 3 : 4;

scythe_pull_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 0 : 1;

foe_trails = true;
foe_trails_timer = 3; // frames, depends on foe's animation speed

// spawn trails on next frame
alarm[0] = 1;

// show boss bar
scope.mx_state_boss_name = "Grim Reaper";
scope.mx_state_boss_hp_max = hp;
scope.mx_state_boss_hp = hp;