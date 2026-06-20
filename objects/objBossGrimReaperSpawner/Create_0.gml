// laying in wait
image_speed = 0;

// this will be re-activated when the boss wakes up
instance_deactivate_object(colBossArena);

// this will be re-activated when the boss dies
instance_deactivate_object(objExitOrb);

// grim reaper will phase in
appear_timer = 0;