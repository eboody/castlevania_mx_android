// if the text is not yet set, there's no point drawing
if (0 < string_length(text_value)) {
	draw_set_halign(fa_center);
	draw_set_font(text_font);

	// draw on integer positions to improve font rendering
	mx_gfx_draw_text_outline(round(x) + offset_x, round(y) + offset_y, text_background, text_colour, text_value);
}