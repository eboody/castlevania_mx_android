// laying in wait
image_speed = 0;

// this will be re-activated when the boss wakes up
instance_deactivate_object(colBossArena);

// this will be re-activated when the boss dies
instance_deactivate_object(objExitOrb);

// metal gate
boss_gate = layer_sprite_get_id("level_uniques", "stage12_gate");

layer_sprite_alpha(boss_gate, 0);