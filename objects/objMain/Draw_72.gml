/// @desc skybox + parallax
// Aspect-fit cameras can expose room coordinates outside the authored 384x216
// canvas (20:9 side pillars, narrow-aspect top/bottom fit bands). GameMaker can
// leave stale pixels in those regions when the camera/surface shape changes, so
// explicitly clear the whole frame before normal room drawing fills the content.
draw_clear(c_black);

if (skybox_sprite && noone != skybox_background) {
	// 20:9/aspect builds: skybox sprites are authored at the original 384-wide view,
	// but the gameplay camera can be wider (480 for 20:9). The room's native sky
	// background layer is hidden in Room Start and redrawn here as screen-space art,
	// so draw it across the active camera width instead of at sprite native width.
	var skybox_x = camera_get_view_x(view_camera);
	var skybox_y = camera_get_view_y(view_camera);
	var skybox_w = camera_get_view_width(view_camera);
	var skybox_h = sprite_get_height(skybox_sprite);
	draw_sprite_stretched(skybox_sprite, layer_background_get_index(skybox_background), skybox_x, skybox_y, skybox_w, skybox_h);
}

if (0 < parallax_count) {
	// scrolling is always relative to the camera but this
	// does not need to be repeated for every parallax layer
	var cam_x = camera_get_view_x(view_camera);
	var cam_y = camera_get_view_y(view_camera);
	
	// calculate camera delta for this frame
	// inverted because layers move in the opposite direction
	var delta_x = -1 * (cam_x - camera_previous_x); // positive means layer will move left
	var delta_y = -1 * (cam_y - camera_previous_y); // positive means layer will move up
	
	for (var i = 0; i < parallax_count; ++i) {
		var parallax_layer = parallax_layers[i];
		var parallax_layer_id = parallax_layer.layer_id;
		var layer_scroll_x = 0;
		var layer_scroll_y = 0;
		
		// calc the layer's new position, moving "opposite" the camera's motion vector
		if (0 == parallax_calc_type) {
			layer_scroll_x = cam_x * parallax_layer.x;
			layer_scroll_y = cam_y * parallax_layer.y;
		} else {
			if (1 == parallax_calc_type) {
				layer_scroll_x = (layer_get_x(parallax_layer_id) + cam_x) * parallax_layer.x;
				layer_scroll_y = (layer_get_y(parallax_layer_id) - cam_y) * parallax_layer.y;
			} else {
				var layer_delta_x = (delta_x * parallax_layer.x);
				var layer_delta_y = (delta_y * parallax_layer.y);
				
				if (2 == parallax_calc_type) {
					layer_scroll_x = layer_get_x(parallax_layer_id) + layer_delta_x;
					layer_scroll_y = layer_get_y(parallax_layer_id) + layer_delta_y;
				} else {
					var layer_delta_x_int =	round(layer_delta_x);
					var layer_delta_y_int =	round(layer_delta_y);
					
					parallax_layer.x_frac = layer_delta_x - layer_delta_x_int;
					parallax_layer.y_frac = layer_delta_y - layer_delta_y_int;
					
					layer_scroll_x = layer_get_x(parallax_layer_id) + layer_delta_x_int;
					layer_scroll_y = layer_get_y(parallax_layer_id) + layer_delta_y_int;
				}
			}
		}
	
		// "move" layer to its new position
		layer_x(parallax_layer_id, layer_scroll_x);
		layer_y(parallax_layer_id, layer_scroll_y);
	}
	
	// store so we can compute camera delta in the next frame
	camera_previous_x = cam_x;
	camera_previous_y = cam_y;
}