/// @desc exit stage
// burn run_time to current save
mx_savefile_burn_state();

// this object is never used for boss-room transitions and
// since the rooms are in sequential order we can just do this
if (noone == room_goto_custom) {
	room_goto_next();
} else {
	// this is used for the last shop before Dracula
	// because there is no boss / orb immediately prior
	room_goto(room_goto_custom);
}