event_inherited();

// this should only be different for Dracula
orb_exit_type = objExitOrbEndGame;

boss_death_knel = sndBossDie0;

layer_set_visible("boss_filter_distort", false);
layer_set_visible("boss_filter_red", false);
zoom_lines_depth = layer_get_depth("boss_filter_zoom_lines");

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;