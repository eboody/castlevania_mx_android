// laying in wait
image_speed = 0;

// and invisible
visible = false;

// Dracula's Ghost will fade in
fadein_timer = mx_time_seconds(5.8);
lightning_frequency = round(mx_time_seconds(0.85));

// the fanfare only paused the BGM
audio_stop_all();

// prepare for the final fight
mx_audio_play_bgm(bgmFinalFight);

// will move the layer through until it's all visible
zoom_lines_depth = 1200;
layer_depth("boss_filter_zoom_lines", zoom_lines_depth);
layer_set_visible("boss_filter_zoom_lines", true);
layer_set_visible("boss_filter_distort", true);