/// @desc CHEAT skip stage
if (!scope.mx_debug_cheats_enable) {
	return;
}

// on the last stage there is no skipping Dracula, good luck!
if (18 == scope.mx_state_stage) {
	// show cheat activation message
	with (instance_create_depth(x, y, 0, objPopupText)) {
		text_value = "Cannot skip Dracula!";
	}
	
	return;
}

switch (scope.mx_state_stage) {
	// boss stages skip to the shop
	case 3:
	case 6:
	case 9:
	case 12:
	case 15:
	case 17: room_goto(rmShop); break;
		
	// for normal stages, move on to the next one
	default: room_goto_next();
}