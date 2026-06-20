draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fntHUD);
draw_text_ext(x, y, string_text_contents, string_text_separation, string_text_width);

if (string_text_exit_draw) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fntMessage);
	draw_text(string_text_exit_x, string_text_exit_y, string_text_exit);
}