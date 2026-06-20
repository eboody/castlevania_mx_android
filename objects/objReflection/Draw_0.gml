// surfaces are "volatile" and can go away on window unfocus
if (!surface_exists(surface_mirror)) {
	surface_mirror = surface_create(surface_width, surface_height);
}

// reflection is a screen-space effect
// we use these to find the relative coordinates on the surface
var cam_x = camera_get_view_x(view_camera);
var cam_y = camera_get_view_y(view_camera);

// we want to capture what the surface "is looking towards"
var reflect_xs = x;
var reflect_ys = y;
var reflect_ws = surface_width;
var reflect_hs = surface_height;

if (mirror_vertical) {
	// vertical mirroring follows the horizontal camera exactly
	reflect_xs = bbox_left - cam_x;
	
	if (1 == mirror_direction) {
		// we will reflect what is "above" the top edge
		reflect_ys = bbox_top - cam_y - surface_height;
	} else {
		//TODO MX does not use horizontal or ceiling mirrors (this is untested)
		// we will reflect what is "below" the bottom edge
		reflect_ys = bbox_bottom - cam_y + surface_height;
	}
} else {
	// horizontal mirroring follows the vertical camera exactly
	reflect_ys = bbox_top - cam_y;
	
	if (1 == mirror_direction) {
		//TODO MX does not use horizontal or ceiling mirrors so this is left empty
	} else {
		//TODO MX does not use horizontal or ceiling mirrors so this is left empty
	}
}

// store a "screenshot" of the current view
// for the area the mirror "is looking towards"
surface_copy_part(surface_mirror, 0, 0, application_surface, reflect_xs, reflect_ys, reflect_ws, reflect_hs);

// overlay a visual "surface" onto the screenshot
if (mirror_sheen) {
	// we don't need to clear it, with draw_clear_alpha()
	// because the entire surface is always filled before this
	surface_set_target(surface_mirror);
	
	// this can be controlled in the editor
	draw_set_colour(image_blend);
	draw_set_alpha(image_alpha); // 0.3 is a good value
	
	if (mirror_vertical) {
		if (1 == mirror_direction) {
			// sheen will be on the top part but we draw
			// on the bottom because this will be inverted
			draw_rectangle(0, surface_height, surface_width, surface_height - 8, false);
		} else {
			//TODO MX does not use horizontal or ceiling mirrors (this is untested)
			// sheen will be on the bottom part but we draw
			// on the top because this will be inverted
			draw_rectangle(0, surface_height + 8, surface_width, surface_height, false);
		}
	} else {
		//TODO MX does not use horizontal or ceiling mirrors so this is left empty
	}
	
	// reset back to defaults
	surface_reset_target();
	draw_set_colour(c_white);
	draw_set_alpha(1);
}

// draw the reflection but inverted and with slight translucency
//draw_surface_ext(surface_mirror, x, y + (surface_height * 2), 1, -1, 0, c_white, image_alpha); // 0.65 is a good value
if (mirror_vertical) {
	if (1 == mirror_direction) {
		draw_surface_ext(surface_mirror, x, y + surface_height, 1, -1, 0, c_white, image_alpha); // 0.65 is a good value
	} else {
		//TODO MX does not use horizontal or ceiling mirrors so this is left empty
	}
} else {
	//TODO MX does not use horizontal or ceiling mirrors so this is left empty
}