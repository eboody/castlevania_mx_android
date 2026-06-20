target = noone;
wait_counter = mx_time_seconds(wait_seconds);

// just in case it's not defined
if (1 > string_length(target_unique_name)) {
	instance_destroy();
}

// make sure the target is spawned before the trigger
// why is there no instance_find_by_name() :roll-eyes:
// this will loop throughout all objects
////REVIEW replace "unique_name" with "unique_id"
with (parPickup) {
	// but we're looking for a specific one
	if (variable_instance_get(self, "unique_name") == other.target_unique_name) {
		other.target = self;
		
		break;
	}
	
	if (variable_instance_get(self, "unique_id") == other.target_unique_name) {
		other.target = self;
		
		break;
	}
}

// just in case we don't find it
if (noone == target) {
	instance_destroy();
}

// hide it
instance_deactivate_object(target);