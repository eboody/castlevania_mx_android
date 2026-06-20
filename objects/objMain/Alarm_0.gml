/// @desc resume
scope.mx_state_run_mode = MX_RUN_MODE.RUNNING;

// burn run_time to current save
mx_savefile_burn_state();

audio_resume_all();