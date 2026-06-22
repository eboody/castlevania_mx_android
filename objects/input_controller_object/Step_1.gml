mx_virtual_gamepad_update();
if (instance_exists(objTouchControls)) {
	with (objTouchControls) {
		mx_touch_controls_update_manual();
	}
}
__input_system_tick();