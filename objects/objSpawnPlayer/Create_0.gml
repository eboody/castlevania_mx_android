scope = global; // reduce variable lookup

// set the current stage
scope.mx_state_stage = stage_index;

// display any unique area banner
if (0 < string_length(stage_banner) && noone != stage_banner_type) {
	instance_create_depth(0, 0, 0, stage_banner_type, { stage_banner: stage_banner });
}

// any BGM will stop the current BGM and start playing this one if different
// noone => will continue playing any existing bgm, if any
if (noone != stage_bgm) {
	if (!audio_is_playing(stage_bgm)) {
		audio_stop_all();
			
		mx_audio_play_bgm(stage_bgm);
	}
}

// any SFX to play right after spawning (i.e. door closing, etc.)
if (noone != stage_sfx) {
	mx_audio_play_sfx(stage_sfx);
}

// spawn the player object
// commented because on a specific layer makes the
// player shadowing too obvious and distracting
//var player_spawned = instance_create_layer(x, y, "gameplay", player_object);
var player_spawned = instance_create_depth(x, y, depth, player_object);

player_object.facing = player_facing;

// assign to exit (to test for touching, etc.)
var exit_stage = instance_find(objExitStage, 0);

// end of area stages do not have exit stage doors
if (exit_stage) {
	exit_stage.player_spawned = player_spawned;
}

#region CAMERA
// 20:9 build with 16:9 menus/cinematics: actual stage rooms use 480x216;
// cinematic/menu rooms that spawn the player use a 480-wide camera looking from x=-48 so 384-wide content is centered without moving the render port.
if (surface_exists(application_surface)) {
	surface_resize(application_surface, 480, 216);
}
display_set_gui_size(480, 216);
var camera_view_w = 480;
var camera_view_h = 216;
var camera_port_x = 0;
var camera_view_x = -48;
var __mx_actual_stage = string_starts_with(room_get_name(room), "rmStage") && rmStage_NULL != room;
if (__mx_actual_stage) {
	camera_view_x = 0;
}
scope.mx_ui_video_width_min = (__mx_actual_stage ? 480 : 384);
scope.mx_ui_video_height_min = camera_view_h;

// buffer zone to follow, keeps player in the centre
camera_margin_x = camera_view_w / 2;
camera_margin_y = camera_view_h / 2;

// aperture
camera_set_view_size(view_camera, camera_view_w, camera_view_h);

// FOV
view_set_wport(view_camera, camera_view_w);
view_set_hport(view_camera, camera_view_h);
view_set_xport(view_camera, camera_port_x);
view_set_yport(view_camera, 0);
camera_set_view_pos(view_camera, camera_view_x, 0);

// point at target, with reasonable margin when scrolling
camera_set_view_target(view_camera, player_spawned);
camera_set_view_border(view_camera, camera_margin_x, camera_margin_y);

// snap to target's position
camera_set_view_speed(view_camera, -1, -1);
#endregion

// fade in
instance_create_depth(x, y, 0, objFadeIn);