scope = global; // reduce variable lookup

// draw on top of everything, including foreground
// ordinarily this would use Draw GUI but I don't want
// to spread GUI rendering all over the place.
depth = -999;

// pop-up
vspeed = -4;

// position offsets
offset_x = 0;
offset_y = 0;

// text to push to screen
text_value = "";
text_colour = c_white;
text_background = c_black;
text_font = fntCritical;

// never allow more than this on a single room
if (scope.mx_perf_max_popups < instance_number(object_index)) {
	instance_destroy();
}

// prepare
mx_gfx_colours_fill();