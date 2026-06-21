/// @desc Runtime aspect-ratio helpers for Android aspect builds.
/// The authored game/menu canvas is 384x216. Gameplay can use the selected
/// target width directly; non-gameplay rooms use fit rules so menus/cinematics
/// stay visible in both wider and narrower aspect ratios.

function mx_aspect_count() {
	return 5;
};

function mx_aspect_default_index() {
	// Current patched base build is the 20:9 variant; keep that as default so
	// existing installs behave like the current castlevania_mx.20x9.apk.
	return 0;
};

function mx_aspect_normalize_index(aspect_index) {
	var output = floor(aspect_index);
	var count = mx_aspect_count();
	
	while (0 > output) {
		output += count;
	}
	
	while (count <= output) {
		output -= count;
	}
	
	return output;
};

function mx_aspect_get(aspect_index = undefined) {
	var scope = global;
	
	if (is_undefined(aspect_index)) {
		aspect_index = scope.mx_settings_video_aspect;
	}
	
	aspect_index = mx_aspect_normalize_index(aspect_index);
	
	switch (aspect_index) {
		case 0: return { index: 0, label: "20:9", slug: "20x9", width: 480, height: 216 };
		case 1: return { index: 1, label: "16:9", slug: "16x9", width: 384, height: 216 };
		case 2: return { index: 2, label: "4:3",  slug: "4x3",  width: 288, height: 216 };
		case 3: return { index: 3, label: "3:2",  slug: "3x2",  width: 324, height: 216 };
		case 4: return { index: 4, label: "1:1",  slug: "1x1",  width: 216, height: 216 };
	}
	
	return { index: 1, label: "16:9", slug: "16x9", width: 384, height: 216 };
};

function mx_aspect_get_label(aspect_index = undefined) {
	return mx_aspect_get(aspect_index).label;
};

function mx_aspect_apply_surface(aspect = undefined) {
	if (is_undefined(aspect)) {
		aspect = mx_aspect_get();
	}
	
	if (surface_exists(application_surface)) {
		if (surface_get_width(application_surface) != aspect.width || surface_get_height(application_surface) != aspect.height) {
			surface_resize(application_surface, aspect.width, aspect.height);
		}
	}
	
	display_set_gui_size(aspect.width, aspect.height);
};

function mx_aspect_is_actual_stage() {
	return string_starts_with(room_get_name(room), "rmStage") && rmStage_NULL != room;
};

function mx_aspect_get_camera_config(actual_stage = undefined, aspect = undefined) {
	if (is_undefined(aspect)) {
		aspect = mx_aspect_get();
	}
	
	if (is_undefined(actual_stage)) {
		actual_stage = mx_aspect_is_actual_stage();
	}
	
	if (actual_stage) {
		return {
			view_w: aspect.width,
			view_h: aspect.height,
			port_w: aspect.width,
			port_h: aspect.height,
			xview: 0,
			yview: 0,
		};
	}
	
	// Non-gameplay content is authored for 384x216. Wider aspect modes center it
	// in a wider camera; narrower modes preserve the full width and use a taller
	// camera scaled into the narrower port.
	if (aspect.width >= 384) {
		return {
			view_w: aspect.width,
			view_h: aspect.height,
			port_w: aspect.width,
			port_h: aspect.height,
			xview: (384 - aspect.width) / 2,
			yview: 0,
		};
	}
	
	var nonstage_view_h = (384 * aspect.height) div aspect.width;
	
	return {
		view_w: 384,
		view_h: nonstage_view_h,
		port_w: aspect.width,
		port_h: aspect.height,
		xview: 0,
		yview: (aspect.height - nonstage_view_h) / 2,
	};
};

function mx_aspect_apply_camera(view_cam, actual_stage = undefined, aspect = undefined) {
	if (is_undefined(aspect)) {
		aspect = mx_aspect_get();
	}
	
	var camera_config = mx_aspect_get_camera_config(actual_stage, aspect);
	
	camera_set_view_size(view_cam, camera_config.view_w, camera_config.view_h);
	view_set_wport(view_cam, camera_config.port_w);
	view_set_hport(view_cam, camera_config.port_h);
	view_set_xport(view_cam, 0);
	view_set_yport(view_cam, 0);
	camera_set_view_pos(view_cam, camera_config.xview, camera_config.yview);
	
	return camera_config;
};

function mx_aspect_apply_room_globals() {
	var aspect = mx_aspect_get();
	var actual_stage = mx_aspect_is_actual_stage();
	
	mx_aspect_apply_surface(aspect);
	
	global.mx_ui_video_width_min = actual_stage ? aspect.width : 384;
	global.mx_ui_video_height_min = 216;
	
	return { aspect: aspect, actual_stage: actual_stage };
};

function mx_aspect_draw_black_bars() {
	// Gameplay rooms intentionally use the full selected camera. Bars are only
	// for menu/cinematic/non-gameplay fit modes where the authored canvas is
	// still 384x216 inside a wider/taller camera.
	if (mx_aspect_is_actual_stage()) {
		return;
	}
	
	var aspect = mx_aspect_get();
	var camera_config = mx_aspect_get_camera_config(false, aspect);
	var view_left = camera_config.xview;
	var view_top = camera_config.yview;
	var view_right = view_left + camera_config.view_w;
	var view_bottom = view_top + camera_config.view_h;
	
	var old_colour = draw_get_colour();
	var old_alpha = draw_get_alpha();
	
	draw_set_colour(c_black);
	draw_set_alpha(1);
	
	// Wider-than-16:9 non-gameplay: cover the side pillars outside x=0..384.
	if (0 > view_left) {
		draw_rectangle(view_left, view_top, 0, view_bottom, false);
	}
	
	if (384 < view_right) {
		draw_rectangle(384, view_top, view_right, view_bottom, false);
	}
	
	// Narrower-than-16:9 non-gameplay: cover the top/bottom bands outside y=0..216.
	if (0 > view_top) {
		draw_rectangle(0, view_top, 384, 0, false);
	}
	
	if (216 < view_bottom) {
		draw_rectangle(0, 216, 384, view_bottom, false);
	}
	
	draw_set_alpha(old_alpha);
	draw_set_colour(old_colour);
};
