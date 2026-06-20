scope = global; // reduce variable lookup

layer_flash = undefined;
layer_light_sprites = undefined;
flash_duration = 10; // in frames
flash_running = 0;
thunder_chance = 100; // 1 in 100 every frame
thunder_delay = mx_time_seconds(4); // minimum seconds of time between thunders
thunder_running = thunder_delay; // first thunder has to wait a bit

if (do_flash) {
	var layer_flash_id = layer_get_id(layer_flash_name);
	
	layer_flash = layer_background_get_id(layer_flash_id);
	
	if (0 < string_length(layer_light_name)) {
		var layer_light_id = layer_get_id(layer_light_name);
	
		layer_light_sprites = layer_get_all_elements(layer_light_id);
	
		for (var light_index = 0; light_index < array_length(layer_light_sprites); ++light_index) {
			// "hide" the light
			layer_sprite_alpha(layer_light_sprites[light_index], 0);
		}
	}
}