if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

/// @desc random droplets across the active camera
// 20:9/aspect builds widen the gameplay camera beyond the original 384px view.
// The old player-centered range (parPlayer.x +/- 192) only covered that original
// width, leaving the newly visible side areas without rain. Spawn from the live
// camera bounds instead, with a small buffer because drops move diagonally.
var fx_cam = view_camera[0];
var fx_cam_x = camera_get_view_x(fx_cam);
var fx_cam_y = camera_get_view_y(fx_cam);
var fx_cam_w = camera_get_view_width(fx_cam);
var fx_cam_h = camera_get_view_height(fx_cam);
var fx_spawn_pad_x = 64;
var fx_spawn_pad_y = 32;

repeat (fx_part_num) {
	fx_part_x = irandom_range(fx_cam_x - fx_spawn_pad_x, fx_cam_x + fx_cam_w + fx_spawn_pad_x);
	fx_part_y = irandom_range(fx_cam_y - 200, fx_cam_y + fx_cam_h + fx_spawn_pad_y);
	
	// make it rain
	part_particles_create(fx_system, fx_part_x, fx_part_y, fx_part, 5);
}