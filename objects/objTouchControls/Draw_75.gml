if (!is_touch)
	exit;

var _oldcolor = draw_get_color();
var _oldalpha = draw_get_alpha();

draw_set_color(c_white);

draw_touch_dpad();
draw_touch_items_generic();
draw_touch_start_select();

draw_set_color(_oldcolor);
draw_set_alpha(_oldalpha);
