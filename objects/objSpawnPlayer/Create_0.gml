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
// Dynamic aspect build: actual stage rooms use the selected gameplay aspect;
// cinematic/menu rooms that spawn the player use the non-gameplay fit/center rule.
var __mx_actual_stage = mx_aspect_is_actual_stage();
var __mx_aspect = mx_aspect_get();
mx_aspect_apply_surface(__mx_aspect);
var __mx_camera_config = mx_aspect_apply_camera(view_camera, __mx_actual_stage, __mx_aspect);
scope.mx_ui_video_width_min = (__mx_actual_stage ? __mx_aspect.width : 384);
scope.mx_ui_video_height_min = 216;

// buffer zone to follow, keeps player in the centre
camera_margin_x = __mx_camera_config.view_w / 2;
camera_margin_y = __mx_camera_config.view_h / 2;

// point at target, with reasonable margin when scrolling
camera_set_view_target(view_camera, player_spawned);
camera_set_view_border(view_camera, camera_margin_x, camera_margin_y);

// snap to target's position
camera_set_view_speed(view_camera, -1, -1);
#endregion

// fade in
instance_create_depth(x, y, 0, objFadeIn);