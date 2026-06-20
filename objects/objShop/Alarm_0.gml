/// @desc save & goto transition
// advance to the next stage
scope.mx_state_stage += 1;

// save game (new stage, any gold removed, any upgrade given)
mx_savefile_save_state();

// show the map transition screen
room_goto_next();