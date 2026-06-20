/// @desc animate banner
if (stage_banner_fade) {
	stage_scale_y -= stage_banner_scale_speed;
	
	if (0 >= stage_scale_y) {
		instance_destroy();
	}
} else {
	if (stage_scale_y < stage_banner_scale_full_height) {
		stage_scale_y += stage_banner_scale_speed;
	}
}