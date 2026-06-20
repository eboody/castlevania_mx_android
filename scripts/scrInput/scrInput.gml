/** ---------------------------------------------------------------------------
* fill all possible input verbs the user might have triggered.
* this should be called as late as possible in Update(), just before needed to
* minimise input lag.
*
* verbs are defined in __input_config_verbs
*/
function mx_input_read() {
	// menu navigation
	kLeftTap = input_check_pressed("left");
	kRightTap = input_check_pressed("right");
	kUpTap = input_check_pressed("up");
	kDownTap = input_check_pressed("down");
	
	// menu actions
	kAccept = input_check_pressed("accept");
	kCancel = input_check_pressed("cancel");
	
	// gameplay movement
	kLeft = input_check("left");
	kRight = input_check("right");
	kUp = input_check("up");
	kDown = input_check("down");

	// gameplay actions
	kAttack= input_check_pressed("attack"); kAttackHold= input_check("attack");
	kJump= input_check_pressed("jump");	kJumpRelease= input_check_released("jump");
	kSubweapon = input_check_pressed("subweapon");
	kSubpower = input_check_pressed("subpower");
	
	// gameplay modifiers
	kAimLock = input_check("aimlock");
	kPause= input_check_pressed("pause"); kPauseHold= input_check("pause");
	kMap= input_check_pressed("map");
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