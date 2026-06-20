/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

// show tutorial texts
draw_text(x + tutorial_text1_x, y + tutorial_text1_y, tutorial_text1);
draw_text(x + tutorial_text2_x, y + tutorial_text2_y, tutorial_text2);
draw_text(x + tutorial_text3_x, y + tutorial_text3_y, tutorial_text3);
draw_text(x + tutorial_text4_x, y + tutorial_text4_y, tutorial_text4);
draw_text(x + tutorial_text5_x, y + tutorial_text5_y, tutorial_text5);
draw_text(x + tutorial_text6_x, y + tutorial_text6_y, tutorial_text6);

