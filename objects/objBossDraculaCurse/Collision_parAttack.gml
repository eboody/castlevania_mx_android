// can only be hurt once until it moves
if (!foe_is_damaged) {
	event_inherited();
	
	// spawn column of flame
	if (other.object_index == objAttackWhip) {
		foe_is_damaged = true;
	
		mx_ai_next(MX_AI.FLAME);
		
		return;
	}
	
	// jump away in horror and spawn shockwaves	
	if (other.object_index == objAttackHolyWater) {
		foe_is_damaged = true;
		
		mx_ai_next(MX_AI.POUND);
		
		return;
	}
}