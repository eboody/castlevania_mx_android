scope = global; // reduce variable lookup

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.JUMP,
	MX_AI.JUMP,
	MX_AI.ATTACK,
	MX_AI.JUMP,
	MX_AI.ATTACK,
];

event_inherited();

hp = 200;
////DEBUG
//hp = 20;

// prevent damage stacking
foe_is_damaged = false;

// Dracula is the only enemy that deals double damage
// but his Ghost does not

mx_col_init();

// heavy boy
yspeed_accel = 0.3;
jump_done = false;
jump_delay = mx_time_seconds(1);
attack_delay = mx_time_seconds(1);
attack_duration = mx_time_seconds(4);
attack_frequency = round(mx_time_seconds(0.75));
attack_tolerance = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 32 : 16; // narrower on HARD
flame_floor = 192;

foe_trails = false;
foe_trails_timer = 8; // frames, depends on foe's animation speed

// show boss bar
scope.mx_state_boss_name = "Dracula's Curse";
scope.mx_state_boss_hp_max = hp;
scope.mx_state_boss_hp = hp;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

// what is a man? a miserable little pile of secrets
mx_audio_play_sfx(sndBossRoar4);