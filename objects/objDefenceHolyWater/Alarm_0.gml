/// @desc end turning
////REVIEW because this is an alarm and not STEP, PAUSING the game will let this run out
// end effect for all enemies that had been turned
with (parFoe) {
	turn_undead = false;
}

instance_destroy();