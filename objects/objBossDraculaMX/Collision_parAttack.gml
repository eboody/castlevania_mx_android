/// @desc only vulnerable when attacking
if (MX_AI.ATTACK != ai_now) {
	return;
}

// can only be hurt once until it moves
if (!foe_is_damaged) {
	foe_is_damaged = true;
	
	event_inherited();
	
	// force flee
	mx_ai_next(MX_AI.MOVE);
}