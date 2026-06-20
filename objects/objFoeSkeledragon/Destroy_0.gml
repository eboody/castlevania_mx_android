/// @desc trigger spine destroy
event_inherited();

with (objFoeSkeledragonSpine) {
	// but only their own spine parts
	if (parent_head_id == other.id) {
		trigger_death = true;
		
		// spine parts closest to the head go first
		trigger_countdown = other.death_delay + other.death_delay * spine_position;
	}
}