cooldown = 0;

// setting noone in the editor makes GameMaker revert to object default :roll-eyes:
if (noone != spawn_object && parNULL == spawn_object) {
	spawn_object = noone;
}

// setting noone in the editor makes GameMaker revert to object default :roll-eyes:
if (noone != spawn_debris && parNULL == spawn_debris) {
	spawn_debris = noone;
}

// there's no point existing if neither have been set
if (noone == spawn_object && noone == spawn_debris) {
	instance_destroy();
}