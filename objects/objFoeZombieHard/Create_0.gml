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
	MX_AI.CHARGE, // NES Hard chases for longer
	MX_AI.CHARGE, // NES Hard chases for longer
	MX_AI.PATROL,
];

event_inherited();

hp = 7;

sCharge = sprFoeZombieHardCharge;
sGoo = sprFoeZombieHardGoo;
sSpawn = sprFoeZombieHardSpawn;
sMelt = sprFoeZombieHardMelt;
sWalk = sprFoeZombieHard;