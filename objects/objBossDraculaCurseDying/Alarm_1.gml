/// @desc fade out layer effects
instance_create_depth(x - 24 + irandom(48), y - 16 + irandom(32), depth - 1, objFxExplosion);

// repeat
alarm[1] = 15;

zoom_lines_depth += 100;

// ignore details layers
if (600 == zoom_lines_depth || 900 == zoom_lines_depth) {
	zoom_lines_depth += 100;
}
		
layer_depth("boss_filter_zoom_lines", zoom_lines_depth);