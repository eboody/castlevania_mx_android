/** ---------------------------------------------------------------------------
* fill colours with predetermined values.
* these could almost be globals.
*/
function mx_gfx_colours_fill() {
	cRed = make_colour_rgb(219, 44, 1);
	cYellow = make_colour_rgb(242, 191, 63);
	cBlue = make_colour_rgb(0, 116, 237);
	cGreen = make_colour_rgb(0, 169, 2);
};

function mx_gfx_draw_text_outline(text_x, text_y, out_colour, text_colour, text_contents) {
	// store the currently set colour to restore later
	var storedcolor = draw_get_colour();

	// save some processing by storing operations needed more than once
	var text_x_minus1 = text_x - 1;
	var text_x_plus1 = text_x + 1;
	var text_y_minus1 = text_y - 1;
	var text_y_plus1 = text_y + 1;

	// draw outline
	draw_set_color(out_colour);

	draw_text_scribble(text_x_minus1, text_y, text_contents);
	draw_text_scribble(text_x_minus1, text_y_minus1, text_contents);
	draw_text_scribble(text_x_minus1, text_y_plus1, text_contents);
	draw_text_scribble(text_x, text_y_minus1, text_contents);
	draw_text_scribble(text_x, text_y_plus1, text_contents);
	draw_text_scribble(text_x_minus1, text_y, text_contents);
	draw_text_scribble(text_x_plus1, text_y, text_contents);
	draw_text_scribble(text_x_plus1, text_y_plus1, text_contents);
	draw_text_scribble(text_x_plus1, text_y_minus1, text_contents);

	// draw main text
	draw_set_colour(text_colour);
	draw_text_scribble(text_x, text_y, text_contents);

	// restore the previously set colour
	draw_set_colour(storedcolor);
}

function mx_gfx_draw_sprite_rotation(use_origin = false) {
	var transf_x = 0;
	var transf_y = 0;
	
	if (!use_origin) {
		// we can't move the origin because of collision detection
		// so let's find the centre of the block when it rotates
		// we have to start from no transformations
		var half_width = sprite_get_width(sprite_index) / 2;
		var half_height = sprite_get_height(sprite_index) / 2;
	
		// find where the rotation positions the "origin"
		transf_x = (half_width - lengthdir_x(half_width, image_angle));
		transf_y = (half_height - lengthdir_y(half_height, image_angle - 90));

		// but every 1/4 (90deg) rotation, width versus height is inverted
		transf_x -= (half_height - lengthdir_y(half_height, image_angle)) - half_height;
		transf_y -= (half_width - lengthdir_x(half_width, image_angle - 90)) - half_width;
	}

	// draw the sprite with the applied rotation transformation
	draw_sprite_ext(sprite_index, image_index, x + transf_x, y + transf_y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
};

function mx_gfx_draw_sprite_palette(palette_target, palette_index) {
	// draw normally
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
	
	// draw with the chosen palette
	pal_swap_set(palette_target, palette_index, 0);  
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
	
	// return to normal
	pal_swap_reset();
};

function mx_gfx_reset_window() {
	var scope = global; // reduce variable lookup
	
	if (scope.mx_settings_video_fullscreen) {
		// must be called before window_set_fullscreen()
		window_enable_borderless_fullscreen(scope.mx_settings_video_fullscreen);
		window_set_fullscreen(scope.mx_settings_video_fullscreen);
	} else {
		window_set_fullscreen(scope.mx_settings_video_fullscreen);
		var __mx_aspect = mx_aspect_get();
		window_set_size(__mx_aspect.width * scope.mx_settings_video_scale, __mx_aspect.height * scope.mx_settings_video_scale);
		
		// must be last to properly place after a change to fullscreen OFF
		window_center();
	}
};

function mx_gfx_reset_default_settings() {
	var scope = global; // reduce variable lookup
	
	scope.mx_settings_video_fullscreen = true;
	scope.mx_settings_video_scale = 2;
};

function mx_gfx_reset_scribble() {
	// increase separation between each line for better readability
	// https://www.jujuadams.com/Scribble/#/latest/fonts?id=scribble_glyph_setfontname-character-property-value-relative
	scribble_glyph_set("fntHUD", all, SCRIBBLE_GLYPH.FONT_HEIGHT, global.mx_ui_text_separation);
};

/** ---------------------------------------------------------------------------
* get the size of the camera viewport (width and height) as well as its room
* coordinates as a rectangle (top, right, bottom, left).
*/
function mx_gfx_get_viewport(view_index = 0) {
	var output = {
		w  : 0, // width
		h  : 0, // height
		top : 0, // y-coord
		right : 0, // x-coord
		bottom : 0, // y-coord
		left : 0, // x-coord
	};
	
	var cam = view_camera[view_index];
	
	output.w = camera_get_view_width(cam);
	output.h = camera_get_view_height(cam);
	output.left = camera_get_view_x(cam);
	output.top = camera_get_view_y(cam);
	output.right = output.left + output.w;
	output.bottom = output.top + output.h;
	
	return output;
};

#region PALETTE WRAPPERS
/** ---------------------------------------------------------------------------
* any entity that swaps palettes must call this on creation.
*/
function mx_gfx_palette_init() {
	reset_palette();
};

/** ---------------------------------------------------------------------------
* wrapper methods for dealing with palette swaps.
*/
function mx_gfx_palette_set_shader() {
	pal_swap_init_system(shd_pal_swapper);
};
#endregion