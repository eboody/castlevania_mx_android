function mx_touch_state(_name) {
	return variable_global_exists(_name) && variable_global_get(_name);
};

function mx_touch_pressed(_name, _prev_name) {
	return mx_touch_state(_name) && !mx_touch_state(_prev_name);
};

function mx_touch_released(_name, _prev_name) {
	return !mx_touch_state(_name) && mx_touch_state(_prev_name);
};

function mx_touch_manual_active() {
	return os_type == os_android && variable_global_exists("mx_virtual_gamepad_active") && global.mx_virtual_gamepad_active;
};

/** ---------------------------------------------------------------------------
* fill all possible input verbs the user might have triggered.
* this should be called as late as possible in Update(), just before needed to
* minimise input lag.
*
* verbs are defined in __input_config_verbs
*/
function mx_input_read() {
	var __manual_touch = mx_touch_manual_active();
	// menu navigation
	kLeftTap = (__manual_touch)? mx_touch_pressed("mx_touch_left", "mx_touch_prev_left") : input_check_pressed("left");
	kRightTap = (__manual_touch)? mx_touch_pressed("mx_touch_right", "mx_touch_prev_right") : input_check_pressed("right");
	kUpTap = (__manual_touch)? mx_touch_pressed("mx_touch_up", "mx_touch_prev_up") : input_check_pressed("up");
	kDownTap = (__manual_touch)? mx_touch_pressed("mx_touch_down", "mx_touch_prev_down") : input_check_pressed("down");

	// menu actions. The Android virtual gamepad intentionally uses the same
	// lower face buttons for gameplay and menus, like a physical controller.
	kAccept = (__manual_touch)? mx_touch_pressed("mx_touch_jump", "mx_touch_prev_jump") : (input_check_pressed("accept") || input_check_pressed("jump"));
	kCancel = (__manual_touch)? mx_touch_pressed("mx_touch_subweapon", "mx_touch_prev_subweapon") : (input_check_pressed("cancel") || input_check_pressed("subweapon"));

	// gameplay movement
	kLeft = (__manual_touch)? mx_touch_state("mx_touch_left") : input_check("left");
	kRight = (__manual_touch)? mx_touch_state("mx_touch_right") : input_check("right");
	kUp = (__manual_touch)? mx_touch_state("mx_touch_up") : input_check("up");
	kDown = (__manual_touch)? mx_touch_state("mx_touch_down") : input_check("down");

	// gameplay actions
	kAttack = (__manual_touch)? mx_touch_pressed("mx_touch_attack", "mx_touch_prev_attack") : input_check_pressed("attack"); kAttackHold = (__manual_touch)? mx_touch_state("mx_touch_attack") : input_check("attack");
	kJump = (__manual_touch)? mx_touch_pressed("mx_touch_jump", "mx_touch_prev_jump") : input_check_pressed("jump");	kJumpRelease = (__manual_touch)? mx_touch_released("mx_touch_jump", "mx_touch_prev_jump") : input_check_released("jump");
	kSubweapon = (__manual_touch)? mx_touch_pressed("mx_touch_subweapon", "mx_touch_prev_subweapon") : input_check_pressed("subweapon");
	kSubpower = (__manual_touch)? mx_touch_pressed("mx_touch_subpower", "mx_touch_prev_subpower") : input_check_pressed("subpower");

	// gameplay modifiers
	kAimLock = (__manual_touch)? mx_touch_state("mx_touch_aimlock") : input_check("aimlock");
	kPause = (__manual_touch)? mx_touch_pressed("mx_touch_pause", "mx_touch_prev_pause") : input_check_pressed("pause"); kPauseHold = (__manual_touch)? mx_touch_state("mx_touch_pause") : input_check("pause");
	kMap = (__manual_touch)? mx_touch_pressed("mx_touch_map", "mx_touch_prev_map") : input_check_pressed("map");
};

function mx_input_get_gamepad_glyph(verb_icon_string) {
	var output = {
		sprite: noone,
		index: 0,
	};

	if (!input_source_using(INPUT_GAMEPAD)) {
		return undefined;
	}

	var icon_string_split = string_split(verb_icon_string, ",", true);

	// try to get the corresponding glyph
	// must be in the format: [sprWhatever,15]
	if (2 == array_length(icon_string_split)) {
		var icon_string_icon = icon_string_split[0];
		var icon_string_index = icon_string_split[1];

		if (string_starts_with(icon_string_icon, "[") && string_ends_with(icon_string_index, "]")) {
			icon_string_icon = string_trim_start(icon_string_icon, ["["]);
			icon_string_index = string_trim_end(icon_string_index, ["]"]);

			// this requires the corresponding asset to be loaded
			// put it in a layer, make it invisible
			output.sprite = asset_get_index(icon_string_icon);
			output.index = real(icon_string_index);
		}
	}

	return output;
};

function mx_rumble_reset_default_settings() {
	var scope = global; // reduce variable lookup

	scope.mx_settings_input_volume_rumble = 0.8;
};

function mx_rumble_left(duration, custom_volume = undefined) {
	mx_rumble(-1.0, duration, custom_volume);
};

function mx_rumble_right(duration, custom_volume = undefined) {
	mx_rumble(1.0, duration, custom_volume);
};

function mx_rumble(pan, duration, custom_volume = undefined) {
	var set_volume = global.mx_settings_input_volume_rumble;

	// play sound at a set volume
	if (undefined != custom_volume) {
		// but respect user's rumble volume setting if it is lower
		if (custom_volume < set_volume) {
			set_volume = custom_volume;
		}
	}

	if (0 < set_volume) {
		input_vibrate_constant(set_volume, pan, duration);
	}
};

function mx_virtual_gamepad_create() {
	if (variable_global_exists("mx_virtual_gamepad_created") && global.mx_virtual_gamepad_created) {
		if (os_type == os_android && !instance_exists(objTouchControls)) {
			instance_create_depth(0, 0, -199, objTouchControls);
		}
		return;
	}

	global.mx_virtual_gamepad_created = true;
	global.mx_virtual_gamepad_active = false;
	global.mx_virtual_gamepad_was_gamepad_connected = undefined;
	global.mx_virtual_gamepad_enumerate_tick = 0;
	global.mx_virtual_gamepad_controls = [];

	if (os_type == os_android && !instance_exists(objTouchControls)) {
		instance_create_depth(0, 0, -199, objTouchControls);
	}
}

function mx_virtual_gamepad_set_active(_active) {
	mx_virtual_gamepad_create();

	if (global.mx_virtual_gamepad_active == _active) {
		return;
	}

	global.mx_virtual_gamepad_active = _active;

	if (variable_global_exists("mx_virtual_gamepad_controls")) {
		for (var __i = 0; __i < array_length(global.mx_virtual_gamepad_controls); ++__i) {
			global.mx_virtual_gamepad_controls[__i].active(_active);
		}
	}

	if (_active) {
		input_profile_reset_bindings("touch");
		input_source_set(INPUT_TOUCH, 0, false);
		input_profile_set("touch");
	} else {
		var __assigned = false;
		for (var __g = 0; __g < INPUT_MAX_GAMEPADS; ++__g) {
			if (input_gamepad_is_connected(__g)) {
				input_source_set(INPUT_GAMEPAD[__g], 0, true);
				__assigned = true;
				break;
			}
		}

		if (!__assigned) {
			input_source_set(all, 0, true);
		}
	}
}

function mx_virtual_gamepad_update() {
	if (os_type != os_android) {
		mx_virtual_gamepad_set_active(false);
		return;
	}

	mx_virtual_gamepad_create();

	// Match the ReVamped optimized behavior: refresh GameMaker's Android
	// gamepad list at runtime so late-paired Bluetooth controllers are seen.
	++global.mx_virtual_gamepad_enumerate_tick;
	if (global.mx_virtual_gamepad_enumerate_tick >= 60) {
		global.mx_virtual_gamepad_enumerate_tick = 0;
		gamepad_enumerate();
	}

	var __gamepad_connected = input_gamepad_is_any_connected();
	mx_virtual_gamepad_set_active(!__gamepad_connected);
	global.mx_virtual_gamepad_was_gamepad_connected = __gamepad_connected;
}
