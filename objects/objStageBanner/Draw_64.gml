draw_set_valign(fa_middle);

// background for the banner
draw_set_halign(fa_center);
draw_sprite_ext(self.sprite_index, 0, stage_banner_x, stage_banner_y, stage_scale_x, stage_scale_y, 0, c_white, 1);

// only draw the text once the banner is sufficiently tall
if (stage_banner_scale_full_height <= stage_scale_y) {
	draw_set_font(fntHUD);
	mx_gfx_draw_text_outline(text_x, text_y, text_outline_colour, text_fill_colour, stage_banner);
}