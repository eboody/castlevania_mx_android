/// @desc melt down & raise again
// perform animation only once (lock-in last frame)
if (MX_AI.PATROL == ai_now) {
	image_index = sprite_get_number(sprite_index) - 1;
	image_speed = 0;
	
	mx_ai_next();
}

if (MX_AI.IDLE == ai_now && 0 < ai_counter) {
	image_index = sprite_get_number(sprite_index) - 1;
	image_speed = 0;

	goo_timer = 0;	
	
	mx_ai_next();
}