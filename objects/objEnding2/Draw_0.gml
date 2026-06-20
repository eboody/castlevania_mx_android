// prevent overrun
// yes, this is a lot more than draw operations
// but this is not gameplay, there should not be
// any performance issues with this code
if (items_text_contents_last >= item_position) {
	if (item_fading_in) {
		++fade_counter;
		
		if (0 == fade_counter % item_fade_frames) {
			image_alpha += item_fade_speed;
		}
		
		if (1 <= image_alpha) {
			image_alpha = 1;
			fade_counter = 0;
			item_fading_in = false;
		}
	}
	
	if (item_fading_out) {
		++fade_counter;
		
		if (0 == fade_counter % item_fade_frames) {
			image_alpha -= item_fade_speed;
		}
		
		if (0 >= image_alpha) {
			image_alpha = 0;
			fade_counter = 0;
			item_fading_out = false;
		}
	}
	
	if (0 < image_alpha) {
		// fade the text appropriately
		draw_set_alpha(image_alpha);
		
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(fntHUD);

		mx_gfx_draw_text_outline(x, y, c_black, cRed, items_text_contents[item_position]);
		
		// reset so that everything else draws normally
		draw_set_alpha(1);
	}
}