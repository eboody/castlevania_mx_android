// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.FETCH,
	MX_AI.AIM,
	MX_AI.DROP,
];

event_inherited();

foe_goes_oob = true;

mx_col_init();

eyesight = 256;

// eagles and harpies share the same behaviour
// the only differences are the sprites and one
// drops hunchbacks while the other drops gremlins
sprite_chill = sprFoeEagle;
sprite_get = sprFoeEagle;
sprite_position = sprFoeEagleWithHunchback;
sprite_drop1 = sprFoeEagleWithHunchback;
sprite_drop2 = sprFoeEagle;
drop_foe = objFoeHunchback;
drop_foe_max = 6; // maximum number of live enemies at any given time
move_maxspeed = 2;
move_speed = 0.1;