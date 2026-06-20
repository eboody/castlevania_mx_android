// laying in wait
image_speed = 0;

// and invisible
visible = false;

// this will be re-activated when the boss wakes up
instance_deactivate_object(colBossArena);

// this will be re-activated when the boss dies
instance_deactivate_object(objExitOrb);

// phase 2 effects
layer_set_visible("boss_filter_red", false);
layer_set_visible("boss_filter_zoom_lines", false);

// Dracula will fade in
fadein_timer = 0;