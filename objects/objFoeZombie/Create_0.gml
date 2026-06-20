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
	MX_AI.PATROL,
];

event_inherited();

spawn_gibs = objGibsBloodGoo;
hp = 3;

mx_col_init();

yspeed_accel = 0.2;
move_accel = 0.1;
eyesight = 176;
turn_instance = 0.1 + random(0.5);
goo_timer = 0;
goo_duration = mx_time_seconds(1);
appear_duration = mx_time_seconds(1.5);
move_duration = mx_time_seconds(1.5);
charge_duration = mx_time_seconds(3);
charge_maxspeed = 1.5;

// sprites (so that objFoeZombieHard can override)
sCharge = sprFoeZombieCharge;
sGoo = sprFoeZombieGoo;
sSpawn = sprFoeZombieSpawn;
sMelt = sprFoeZombieMelt;
sWalk = sprFoeZombie;