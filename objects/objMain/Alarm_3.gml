/// @desc tutorial
// make current stage room persistent
room_persistent = true;

// we'll return here
scope.mx_state_goto = room;

// burn run_time to current save
mx_savefile_burn_state();

room_goto(rmTutorial1);