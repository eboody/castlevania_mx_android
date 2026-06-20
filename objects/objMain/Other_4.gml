// 20:9 build with 16:9 menus/cinematics: keep the application surface 480x216,
// but use 384-wide UI/cameras outside actual stage rooms so side bars remain.
if (surface_exists(application_surface)) {
	surface_resize(application_surface, 480, 216);
}
display_set_gui_size(480, 216);
var __mx_room_name = room_get_name(room);
if (string_starts_with(__mx_room_name, "rmStage") && rmStage_NULL != room) {
	scope.mx_ui_video_width_min = 480;
	scope.mx_ui_video_height_min = 216;
} else {
	scope.mx_ui_video_width_min = 384;
	scope.mx_ui_video_height_min = 216;
}

// automatically set the game to shop mode if we go into the shop
if (rmShop == room) {
	scope.mx_state_run_mode = MX_RUN_MODE.SHOP;
		
	// there's only ONE state change
	return;
}

// automatically set the game to codex mode if we go into the status / bestiary screens
if (rmStatus == room || rmCodex == room || rmTutorial1 == room || rmTutorial2 == room) {
	scope.mx_state_run_mode = MX_RUN_MODE.CODEX;
		
	// there's only ONE state change
	return;
}

// automatically set the game to running if we opened a gameplay room
// all gameplay rooms must start with "rmStage"
if (string_starts_with(room_get_name(room), "rmStage")) {
	scope.mx_state_run_mode = MX_RUN_MODE.RUNNING;
	
	// burn run_time to current save
	mx_savefile_burn_state();
	
	audio_resume_all();
		
	#region SKYBOX
	// use any skybox that stage may have
	skybox_background = layer_background_get_id("sky");
	
	// having a layer called sky is not enough
	// a sprite must be defined, instead of colour, effect, etc.
	if (noone != skybox_background) {
		skybox_sprite = layer_background_get_sprite(skybox_background);
		
		if (skybox_sprite) {
			// this might seem counterintuitive but for this
			// to work properly, we need to set the layer invisible
			layer_set_visible("sky", false);
		}
	}
	#endregion
	
	#region PARALLAX SCROLLING
	// but never reset if we came from the status / bestiary
	if (!room_persistent) {
		// will store the previous camera position so we know the delta
		camera_previous_x = camera_get_view_x(view_camera);
		camera_previous_y = camera_get_view_y(view_camera);
	
		// reset from any previous room
		parallax_layers = [];
	
		// we could have used a classic for loop but since this event
		// runs once performance is not critical here (famous last words?)
		array_foreach(layer_get_all(), function(layer_id) {
			var current_layer_name = layer_get_name(layer_id);
		
			// ignore all other layers
			if (!string_starts_with(current_layer_name, "parallax")) {
				return;
			}

			// fetch offset values set from the room editor
			var layer_offset_x = layer_get_x(layer_id);
			var layer_offset_y = layer_get_y(layer_id);

			// determine "speed" (unknown values become 0)
			switch (layer_offset_x) {
				case 1: layer_offset_x = parallax_weight_x_slow; break
				case 2: layer_offset_x = parallax_weight_x_common; break
				default: layer_offset_x = 0; break;
			}
	
			switch (layer_offset_y) {
				case 1: layer_offset_y = parallax_weight_y_slow; break
				case 2: layer_offset_y = parallax_weight_y_common; break
				default: layer_offset_y = 0; break;
			}
	
			// if both offsets are 0, parallax is completely OFF
			// and the layer will move normally
			if (0 == layer_offset_x && 0 == layer_offset_y) {
				return;
			}
	
			// store the parallax weights for this particular layer
			array_push(parallax_layers, {
				layer_id: layer_id,
				x: layer_offset_x,
				y: layer_offset_y,
				x_frac: 0,
				y_frac: 0,
			});
	
			// set layer offsets to 0 so there's no misalignment
			// visual artefacts before scrolling happens
			layer_x(layer_id, 0);
			layer_y(layer_id, 0);
		});
	
		// we only need to do this once per room
		parallax_count = array_length(parallax_layers);
	}
	#endregion

	// make sure the new room is not set as persistent
	// which will be the case if we came from the status / bestiary
	room_persistent = false;

	// there's only ONE state change
	return;
}

// if we get this far, then we're in the main menu, intro, transition or ending
scope.mx_state_run_mode = MX_RUN_MODE.STOPPED;