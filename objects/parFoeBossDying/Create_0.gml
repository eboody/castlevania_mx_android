scope = global; // reduce variable lookup

// override on each boss
boss_death_knel = sndBossDie0;

// this should only be different for Dracula
orb_exit_type = objExitOrb;

// death knel (repeats)
alarm[0] = 1;

// create explosion & treasure (repeats)
alarm[1] = mx_time_seconds(0.25);

// create exit orb
alarm[2] = mx_time_seconds(4);