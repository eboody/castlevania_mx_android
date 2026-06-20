// laying in wait
image_speed = 0;

// this will be re-activated when the boss wakes up
instance_deactivate_object(colBossArena);

// this will be re-activated when the boss dies
instance_deactivate_object(objExitOrb);

// metal gate
boss_gate = layer_sprite_get_id("level_uniques", "stage9_gate");

layer_sprite_alpha(boss_gate, 0);

// will shake before opening
coffin_awake = false;
coffin_shake = mx_time_seconds(2);