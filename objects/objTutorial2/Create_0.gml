scope = global; // reduce variable lookup

menu_text = @"Tutorial (2 / 2) »";
menu_options_spacer = 16;

tutorial_text1 = @"Perform higher / longer jumps by holding:";
tutorial_text1_x = menu_options_spacer;
tutorial_text1_y = 48;

if (scope.mx_settings_tweak_auto_climb) {
	tutorial_text2 = @"Prevent auto-climbing staircases by pressing:";
} else {
	tutorial_text2 = @"Start climbing staircases by pressing:";
}

tutorial_text2_x = menu_options_spacer;
tutorial_text2_y = 112;

tutorial_text3 = @"Drop down from stairs with:";
tutorial_text3_x = menu_options_spacer;
tutorial_text3_y = 174;

tutorial_action_up1_x = tutorial_text1_x + 128;
tutorial_action_up1_y = tutorial_text1_y + 16;

tutorial_action_jump1_x = tutorial_text1_x + 128;
tutorial_action_jump1_y = tutorial_text1_y + 16;

tutorial_action_jump2_x = tutorial_text3_x + 128;
tutorial_action_jump2_y = tutorial_text3_y + 16;

tutorial_action_down1_x = tutorial_action_jump2_x + 32;
tutorial_action_down1_y = tutorial_action_jump2_y;

tutorial_action_down2_x = tutorial_text2_x + 128;
tutorial_action_down2_y = tutorial_text2_y + 16;

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);