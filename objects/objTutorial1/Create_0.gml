scope = global; // reduce variable lookup

menu_text = @"Tutorial (1 / 2) »";
menu_options_spacer = 16;

tutorial_text1 = @"Pickup hearts to power your subweapon's

         attack and defence";
tutorial_text1_x = menu_options_spacer;
tutorial_text1_y = 48;

tutorial_text2 = @"After defeating a boss, you may";
tutorial_text2_x = menu_options_spacer;
tutorial_text2_y = 96;

tutorial_text3 = @"purchase one upgrade from the Shop:";
tutorial_text3_x = menu_options_spacer;
tutorial_text3_y = tutorial_text2_y + menu_options_spacer;

tutorial_text4 = @"Improves your whip's damage and reach";
tutorial_text4_x = 56 + menu_options_spacer;
tutorial_text4_y = 140;

tutorial_text5 = @"Increases your max health";
tutorial_text5_x = 56 + menu_options_spacer;
tutorial_text5_y = 164;

tutorial_text6 = @"Throw more subweapon attacks";
tutorial_text6_x = 56 + menu_options_spacer;
tutorial_text6_y = 188;

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);