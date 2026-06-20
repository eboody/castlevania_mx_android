// where the banner will display (GUI coords)
stage_banner_x = 0;
stage_banner_y = 64;
stage_scale_x = 30;
stage_scale_y = 0;

// banner fade animation
stage_banner_fade = false;
stage_banner_scale_speed = 0.1;
stage_banner_scale_full_height = 1;
stage_banner_scale_full_height = 0.75;

// where the text will display
text_x = display_get_gui_width() / 2;
text_y = stage_banner_y + 4;
text_outline_colour = c_black;
text_fill_colour = c_white;

// fade out
alarm[0] = mx_time_seconds(4);