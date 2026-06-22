if (os_type != os_android)
{
	instance_destroy();
	exit;
}

depth = -199;
is_touch = false;

function mx_touch_controls_active()
{
	return (variable_global_exists("mx_virtual_gamepad_active") && global.mx_virtual_gamepad_active);
}

function draw_touch_button(subimg, bIsActive, _x, _y)
{
	if (bIsActive)
		draw_set_alpha(1.0);
	else
		draw_set_alpha(0.5);
	
	draw_sprite(sprTouchButtons, subimg, _x, _y);
}

function draw_touch_dpad()
{
	var _oldalpha = draw_get_alpha();
	
	draw_set_alpha(0.5);
	draw_sprite(sprTouchDPad, 0, pos_dpad_x1, pos_dpad_y1);
	
	draw_set_alpha(1.0);
	
	if (input_check("up") || global.mx_touch_up)
		draw_sprite(sprTouchDPad, 1, pos_dpad_x1, pos_dpad_y1);
	if (input_check("down") || global.mx_touch_down)
		draw_sprite(sprTouchDPad, 2, pos_dpad_x1, pos_dpad_y1);
	if (input_check("left") || global.mx_touch_left)
		draw_sprite(sprTouchDPad, 3, pos_dpad_x1, pos_dpad_y1);
	if (input_check("right") || global.mx_touch_right)
		draw_sprite(sprTouchDPad, 4, pos_dpad_x1, pos_dpad_y1);
		
	draw_set_alpha(_oldalpha);
}

function draw_touch_start_select()
{
	var _oldalpha = draw_get_alpha();
	
	if (input_check("map") || global.mx_touch_map)
		draw_set_alpha(1.0);
	else
		draw_set_alpha(0.5);
	draw_sprite(sprTouchStartSelect, 0, pos_map_x1 + 7, pos_map_y1);
	
	if (input_check("pause") || global.mx_touch_pause)
		draw_set_alpha(1.0);
	else
		draw_set_alpha(0.5);
	draw_sprite(sprTouchStartSelect, 1, pos_pause_x1 + 7, pos_pause_y1);
	
	draw_set_alpha(_oldalpha);
}

function draw_touch_items_generic()
{
	var _oldalpha = draw_get_alpha();
	
	// ReVamped visual order/positions, mapped to MX verbs:
	// A=south/jump, B=east/subweapon, X=west/attack, Y=north/subpower.
	// SELECT and START handle map/pause, so the shoulder sprites stay as
	// shoulder-style gameplay buttons instead of being used as menu buttons.
	draw_touch_button(0, input_check("jump") || global.mx_touch_jump, pos_accept_x, pos_accept_y);
	draw_touch_button(1, input_check("subweapon") || global.mx_touch_subweapon, pos_cancel_x, pos_cancel_y);
	draw_touch_button(2, input_check("attack") || global.mx_touch_attack, pos_attack_x, pos_attack_y);
	draw_touch_button(3, input_check("subpower") || global.mx_touch_subpower, pos_subpower_x, pos_subpower_y);
	draw_touch_button(4, input_check("aimlock") || global.mx_touch_aimlock, pos_l_button_x, pos_l_button_y);
	draw_touch_button(5, input_check("aimlock") || global.mx_touch_aimlock, pos_r_button_x, pos_r_button_y);
	
	draw_set_alpha(_oldalpha);
}

// Treat the bottom of the GUI as a reference point, as in ReVamped.
var _right = display_get_gui_width();
var _bottom = display_get_gui_height();

touch_button_scale = 1.5;
var layout_touch_button_radius = 24;
touch_button_radius = 36;
var button_spacing = 4;
var button_edge_offset = 10;
pos_accept_x = _right - layout_touch_button_radius - button_edge_offset;
pos_accept_y = _bottom - layout_touch_button_radius - button_edge_offset;
pos_cancel_x = pos_accept_x - layout_touch_button_radius * 2 - button_spacing;
pos_cancel_y = pos_accept_y;
pos_attack_x = pos_accept_x;
pos_attack_y = pos_accept_y - layout_touch_button_radius * 2 - button_spacing;
pos_subpower_x = pos_cancel_x;
pos_subpower_y = pos_cancel_y - layout_touch_button_radius * 2 - button_spacing;
pos_r_button_x = pos_attack_x;
pos_r_button_y = pos_attack_y - layout_touch_button_radius * 2 - button_spacing;
pos_l_button_x = pos_r_button_x - layout_touch_button_radius * 2 - button_spacing;
pos_l_button_y = pos_r_button_y;

size_dpad_x = 128;
size_dpad_y = 128;

pos_dpad_x = 10;
pos_dpad_y = 8;

pos_dpad_x1 = pos_dpad_x;
pos_dpad_y1 = _bottom - size_dpad_y - pos_dpad_y;
pos_dpad_x2 = pos_dpad_x1 + size_dpad_x;
pos_dpad_y2 = pos_dpad_y1 + size_dpad_y;

pos_pause_x1 = _right / 2 + 10;
pos_pause_y1 = 0;
pos_pause_x2 = _right / 2 + 10 + 64;
pos_pause_y2 = 32;

pos_map_x1 = _right / 2 - 64 - 10;
pos_map_y1 = 0;
pos_map_x2 = _right / 2 - 10;
pos_map_y2 = 32;


mx_touch_dpad_center_x = pos_dpad_x1 + (size_dpad_x / 2);
mx_touch_dpad_center_y = pos_dpad_y1 + (size_dpad_y / 2);
mx_touch_dpad_deadzone = 8;

function mx_touch_reset_manual_states()
{
	if (!variable_global_exists("mx_touch_left")) {
		global.mx_touch_left = false;
		global.mx_touch_right = false;
		global.mx_touch_up = false;
		global.mx_touch_down = false;
		global.mx_touch_jump = false;
		global.mx_touch_attack = false;
		global.mx_touch_subweapon = false;
		global.mx_touch_subpower = false;
		global.mx_touch_aimlock = false;
		global.mx_touch_map = false;
		global.mx_touch_pause = false;
		global.mx_touch_prev_left = false;
		global.mx_touch_prev_right = false;
		global.mx_touch_prev_up = false;
		global.mx_touch_prev_down = false;
		global.mx_touch_prev_jump = false;
		global.mx_touch_prev_attack = false;
		global.mx_touch_prev_subweapon = false;
		global.mx_touch_prev_subpower = false;
		global.mx_touch_prev_aimlock = false;
		global.mx_touch_prev_map = false;
		global.mx_touch_prev_pause = false;
	}

	global.mx_touch_prev_left = global.mx_touch_left;
	global.mx_touch_prev_right = global.mx_touch_right;
	global.mx_touch_prev_up = global.mx_touch_up;
	global.mx_touch_prev_down = global.mx_touch_down;
	global.mx_touch_prev_jump = global.mx_touch_jump;
	global.mx_touch_prev_attack = global.mx_touch_attack;
	global.mx_touch_prev_subweapon = global.mx_touch_subweapon;
	global.mx_touch_prev_subpower = global.mx_touch_subpower;
	global.mx_touch_prev_aimlock = global.mx_touch_aimlock;
	global.mx_touch_prev_map = global.mx_touch_map;
	global.mx_touch_prev_pause = global.mx_touch_pause;

	global.mx_touch_left = false;
	global.mx_touch_right = false;
	global.mx_touch_up = false;
	global.mx_touch_down = false;
	global.mx_touch_jump = false;
	global.mx_touch_attack = false;
	global.mx_touch_subweapon = false;
	global.mx_touch_subpower = false;
	global.mx_touch_aimlock = false;
	global.mx_touch_map = false;
	global.mx_touch_pause = false;
}

function mx_touch_register_press_haptics()
{
	var __pressed = false;
	__pressed = __pressed || (global.mx_touch_left && !global.mx_touch_prev_left);
	__pressed = __pressed || (global.mx_touch_right && !global.mx_touch_prev_right);
	__pressed = __pressed || (global.mx_touch_up && !global.mx_touch_prev_up);
	__pressed = __pressed || (global.mx_touch_down && !global.mx_touch_prev_down);
	__pressed = __pressed || (global.mx_touch_jump && !global.mx_touch_prev_jump);
	__pressed = __pressed || (global.mx_touch_attack && !global.mx_touch_prev_attack);
	__pressed = __pressed || (global.mx_touch_subweapon && !global.mx_touch_prev_subweapon);
	__pressed = __pressed || (global.mx_touch_subpower && !global.mx_touch_prev_subpower);
	__pressed = __pressed || (global.mx_touch_aimlock && !global.mx_touch_prev_aimlock);
	__pressed = __pressed || (global.mx_touch_map && !global.mx_touch_prev_map);
	__pressed = __pressed || (global.mx_touch_pause && !global.mx_touch_prev_pause);

	if (__pressed) {
		// Phone haptics are handled safely in Android DemoGLSurfaceView.java.
		// Do not call GML device_vibrate() here; it crashes this runner.
	}
}

function mx_touch_point_in_circle(_x, _y, _cx, _cy, _r)
{
	return point_distance(_x, _y, _cx, _cy) <= _r;
}

function mx_touch_scan_point(_tx, _ty)
{
	if (point_in_rectangle(_tx, _ty, pos_dpad_x1, pos_dpad_y1, pos_dpad_x2, pos_dpad_y2)) {
		var __dx = _tx - mx_touch_dpad_center_x;
		var __dy = _ty - mx_touch_dpad_center_y;
		var __cell = size_dpad_x / 3;
		var __local_x = _tx - pos_dpad_x1;
		var __local_y = _ty - pos_dpad_y1;

		// ReVamped-like behavior: directional button areas work as direct
		// presses, while dragging/swiping away from center also registers.
		if (__local_y < __cell || __dy < -mx_touch_dpad_deadzone) global.mx_touch_up = true;
		if (__local_y > size_dpad_y - __cell || __dy > mx_touch_dpad_deadzone) global.mx_touch_down = true;
		if (__local_x < __cell || __dx < -mx_touch_dpad_deadzone) global.mx_touch_left = true;
		if (__local_x > size_dpad_x - __cell || __dx > mx_touch_dpad_deadzone) global.mx_touch_right = true;
	}

	if (mx_touch_point_in_circle(_tx, _ty, pos_accept_x, pos_accept_y, touch_button_radius)) global.mx_touch_jump = true;
	if (mx_touch_point_in_circle(_tx, _ty, pos_cancel_x, pos_cancel_y, touch_button_radius)) global.mx_touch_subweapon = true;
	if (mx_touch_point_in_circle(_tx, _ty, pos_attack_x, pos_attack_y, touch_button_radius)) global.mx_touch_attack = true;
	if (mx_touch_point_in_circle(_tx, _ty, pos_subpower_x, pos_subpower_y, touch_button_radius)) global.mx_touch_subpower = true;
	if (mx_touch_point_in_circle(_tx, _ty, pos_l_button_x, pos_l_button_y, touch_button_radius)) global.mx_touch_aimlock = true;
	if (mx_touch_point_in_circle(_tx, _ty, pos_r_button_x, pos_r_button_y, touch_button_radius)) global.mx_touch_aimlock = true;
	if (point_in_rectangle(_tx, _ty, pos_map_x1, pos_map_y1, pos_map_x2, pos_map_y2)) global.mx_touch_map = true;
	if (point_in_rectangle(_tx, _ty, pos_pause_x1, pos_pause_y1, pos_pause_x2, pos_pause_y2)) global.mx_touch_pause = true;
}

function mx_touch_controls_update_manual()
{
	mx_touch_reset_manual_states();
	if (!mx_touch_controls_active()) {
		return;
	}

	for (var __device = 0; __device < 8; ++__device) {
		if (device_mouse_check_button(__device, mb_left)) {
			mx_touch_scan_point(device_mouse_x_to_gui(__device), device_mouse_y_to_gui(__device));
		}
	}

	mx_touch_register_press_haptics();
}

mx_touch_reset_manual_states();

// Touch controls are intentionally manual-scanner only. Do not create
// input_virtual buttons here: combining input_virtual_create() with the manual
// scanner makes edge-triggered verbs fire twice (D-pad, START, face buttons).
global.mx_virtual_gamepad_controls = [];
