// ----------------------------------------------------------------------------
// load from file (new game screen, mx_savefile_load_state()):
//	"slot1.sav" => global.mx_slot => global.mx_state
//
// during gameplay
//	read from global.mx_state
//	write to global.mx_state
//
// every second (as long as MX_RUN_MODE.STOPPED != scope.mx_state_run_mode)
//	++global.mx_state_run_time;
//
// on death / quit / pause / new stage
//	global.mx_state_run_time => global.mx_slot_run_time => "slot1.sav"
//
// save to file (area transition)
//	global.mx_state => global.mx_slot => "slot1.sav"
//
// ----------------------------------------------------------------------------

/**
 * load from file (new game screen, continue):
 *	"slot1.sav" => global.mx_slot => global.mx_state
 */
function mx_savefile_load_state(slot_index) {
	var scope = global; // reduce variable lookup
	
	////DEBUG
	//show_debug_message("mx_savefile_load_state(slot_index)=" + string(slot_index));
	
	mx_savefile_load_slot(slot_index);
	
	// if started is false, we're talking about a brand new game
	////REVIEW do we need to reset all these to defaults? For instance when dying on a slot0 save, going to the NewGame screen and starting a new slot?
	if (scope.mx_slot.started) {
		scope.mx_state_run_time = scope.mx_slot.run_time;
		scope.mx_state_gold = scope.mx_slot.gold;
		scope.mx_state_name = scope.mx_slot.name;
		scope.mx_state_difficulty = scope.mx_slot.difficulty;
		scope.mx_state_stage = scope.mx_slot.stage;
		scope.mx_state_subweapon = scope.mx_slot.subweapon;
		scope.mx_state_upgrade_hp1 = scope.mx_slot.upgrade_hp1;
		scope.mx_state_upgrade_hp2 = scope.mx_slot.upgrade_hp2;
		scope.mx_state_upgrade_whip1 = scope.mx_slot.upgrade_whip1;
		scope.mx_state_upgrade_whip2 = scope.mx_slot.upgrade_whip2;
		scope.mx_state_upgrade_shot1 = scope.mx_slot.upgrade_shot1;
		scope.mx_state_upgrade_shot2 = scope.mx_slot.upgrade_shot2;
		scope.mx_state_bestiary = scope.mx_slot.bestiary;

		if (scope.mx_state_upgrade_hp2) {
			scope.mx_state_hp = scope.mx_game_upgrade_hp2;
		} else {
			if (scope.mx_state_upgrade_hp1) {
				scope.mx_state_hp = scope.mx_game_upgrade_hp1;
			} else {
				scope.mx_state_hp = scope.mx_game_hp_start;
			}
		}
		
		scope.mx_state_hearts = 0;
		
		if (MX_DIFFICULTY.EASY == scope.mx_state_difficulty) {
			scope.mx_state_hearts = 30;
		}
	}
}

/** ---------------------------------------------------------------------------
* save to file (shop)
*	global.mx_state => global.mx_slot => "slot1.sav"
*/
function mx_savefile_save_state() {
	var scope = global; // reduce variable lookup
	
	scope.mx_slot = mx_savefile_get_slot_from_state();
	
	////DEBUG
	//show_debug_message("mx_savefile_save_state() mx_state_slot=" + string(scope.mx_state_slot));
	
	mx_savefile_save_slot(scope.mx_state_slot);
};

/** ---------------------------------------------------------------------------
* overwrite save with run_time as well as bestiary
* call on death and stage load
*/
function mx_savefile_burn_state() {
	var scope = global; // reduce variable lookup
	
	////DEBUG
	//show_debug_message("mx_savefile_burn_state() mx_state_slot=" + string(scope.mx_state_slot));
	
	// load current save
	mx_savefile_load_slot(scope.mx_state_slot);
	
	scope.mx_slot.run_time = scope.mx_state_run_time;
	scope.mx_slot.bestiary = scope.mx_state_bestiary;
	
	////DEBUG
	//show_debug_message("mx_savefile_burn_state() mx_state_slot=" + string(scope.mx_state_slot));
	
	// write current save with the burnt values
	mx_savefile_save_slot(scope.mx_state_slot);
};

/** ---------------------------------------------------------------------------
* saves given slot to the respective file
*	global.mx_slot => "slot1.sav"
*/
function mx_savefile_save_slot(slot_index) {
	var scope = global; // reduce variable lookup
	var savefile_slot = "";
	
	switch (slot_index) {
		case 0: savefile_slot = scope.mx_savefile_save0; break;
		case 1: savefile_slot = scope.mx_savefile_save1; break;
		case 2: savefile_slot = scope.mx_savefile_save2; break;
	}
	
	if (0 < string_length(savefile_slot)) {
		mx_savefile_json_save(savefile_slot, scope.mx_slot);
	}
};

/** ---------------------------------------------------------------------------
* loads given slot from the respective file
*	"slot1.sav" => global.mx_slot
*/
function mx_savefile_load_slot(slot_index) {
	var scope = global; // reduce variable lookup
	var savefile_slot = "";
	
	switch (slot_index) {
		case 0: savefile_slot = scope.mx_savefile_save0; break;
		case 1: savefile_slot = scope.mx_savefile_save1; break;
		case 2: savefile_slot = scope.mx_savefile_save2; break;
	}

	scope.mx_slot = mx_savefile_json_load(savefile_slot);
  
    // if you didn't read a valid gamedata, use the default data instead
    // NOTE: for reading gamedata you might want to add some extra validation
    // to prevent crashes from readable but invalid JSON, e.g. `{ "lorem": "lol", "ipsum": "rofl" }`
    // instead of `{ "some_list": [...], "other_list": [...], "yet_another_list": [...] }`
    if (!is_struct(scope.mx_slot)) {
        scope.mx_slot = mx_default_slot();
    } else {
		////REVIEW make sure all used properties exist even if this savefile is from an older version
		// this would catch situations where the save file loaded but not all expected properties are found
	}
	
	if (scope.mx_slot.run_time) {
		scope.mx_slot.started = true;
	}
	
	scope.mx_state_slot = slot_index;
	
	////DEBUG
	//show_debug_message("mx_savefile_load_slot(slot_index=" + string(slot_index));
	//show_debug_message("mx_savefile_load_slot() mx_state_slot=" + string(scope.mx_state_slot));
};

/** ---------------------------------------------------------------------------
* load the existing slots. This does not load the actual save game for each
* slot; instead this merely loads a summary of the state of each of the slots.
*/
function mx_savefile_get_slots() {
	var scope = global; // reduce variable lookup
	
	// 3 save slots being returned, this will be filled out below
	var output = [
		undefined, undefined, undefined
	];

	// load each slot in turn and store it for returning later
	for (var slot_index = 0; slot_index < 3; ++slot_index) {
		mx_savefile_load_slot(slot_index);
		
		output[slot_index] = scope.mx_slot;
	}
	
	// reset the slot that was used above
	scope.mx_slot = mx_default_slot();

	return output;
};

/** ---------------------------------------------------------------------------
* converts the current state (global.mx_state) into a temporary slot.
* this is used for the Status, Shop and Transition screens.
*/
function mx_savefile_get_slot_from_state() {
	var scope = global; // reduce variable lookup

	var output = {
		started: scope.mx_state_started,
		run_time: scope.mx_state_run_time,
		gold: scope.mx_state_gold,
		name: scope.mx_state_name,
		difficulty: scope.mx_state_difficulty,
		stage: scope.mx_state_stage,
		subweapon: scope.mx_state_subweapon,
		upgrade_hp1: scope.mx_state_upgrade_hp1,
		upgrade_hp2: scope.mx_state_upgrade_hp2,
		upgrade_whip1: scope.mx_state_upgrade_whip1,
		upgrade_whip2: scope.mx_state_upgrade_whip2,
		upgrade_shot1: scope.mx_state_upgrade_shot1,
		upgrade_shot2: scope.mx_state_upgrade_shot2,
		bestiary: scope.mx_state_bestiary,
	};
	
	return output;
};

#region SETTINGS / RECORDS
/** ---------------------------------------------------------------------------
* saves all global.mx_settings into its own structure and then to file.
*/
function mx_savefile_save_settings() {
	var scope = global; // reduce variable lookup
	
	scope.mx_settings.video_fullscreen				= scope.mx_settings_video_fullscreen;
	scope.mx_settings.video_scale					= scope.mx_settings_video_scale;
	scope.mx_settings.video_aspect					= scope.mx_settings_video_aspect;
	scope.mx_settings.audio_volume_bgm				= scope.mx_settings_audio_volume_bgm;
	scope.mx_settings.audio_volume_sfx				= scope.mx_settings_audio_volume_sfx;
	scope.mx_settings.input_volume_rumble			= scope.mx_settings_input_volume_rumble;
	scope.mx_settings.tweak_show_damage_numbers		= scope.mx_settings_tweak_show_damage_numbers;
	scope.mx_settings.tweak_show_hearts_warning		= scope.mx_settings_tweak_show_hearts_warning;
	scope.mx_settings.tweak_show_run_time			= scope.mx_settings_tweak_show_run_time;
	scope.mx_settings.tweak_skip_warning_legal		= scope.mx_settings_tweak_skip_warning_legal;
	scope.mx_settings.tweak_skip_shop_dialogue		= scope.mx_settings_tweak_skip_shop_dialogue;
	scope.mx_settings.tweak_skip_stage_transition	= scope.mx_settings_tweak_skip_stage_transition;
	scope.mx_settings.tweak_skip_intro_ending		= scope.mx_settings_tweak_skip_intro_ending;
	scope.mx_settings.tweak_auto_climb		        = scope.mx_settings_tweak_auto_climb;
	
	// fetch the current bindings in the plug-in
	scope.mx_settings_bindings = input_system_export(false, false);
	scope.mx_settings.bindings = scope.mx_settings_bindings;
	
	mx_savefile_json_save(scope.mx_savefile_settings, scope.mx_settings);
};

/** ---------------------------------------------------------------------------
* loads settings from file and into global.mx_settings.
*/
function mx_savefile_load_settings() {
	var scope = global; // reduce variable lookup
	
	scope.mx_settings = mx_savefile_json_load(scope.mx_savefile_settings);
  
    // if you didn't read a valid gamedata, use the default data instead
    // NOTE: for reading gamedata you might want to add some extra validation
    // to prevent crashes from readable but invalid JSON, e.g. `{ "lorem": "lol", "ipsum": "rofl" }`
    // instead of `{ "some_list": [...], "other_list": [...], "yet_another_list": [...] }`
    if (!is_struct(scope.mx_settings)) {
        scope.mx_settings = mx_default_settings();
    } else {
		////REVIEW make sure all used properties exist even if this savefile is from an older version
		// this would catch situations where the save file loaded but not all expected properties are found
		// added in 26.03.18 BETA, default value is FALSE
		if (!variable_instance_exists(scope.mx_settings, "tweak_auto_climb")) {
			scope.mx_settings.tweak_auto_climb = false;
		}
		
		// added in aspect-ratio build, default to current 20:9 behavior
		if (!variable_instance_exists(scope.mx_settings, "video_aspect")) {
			scope.mx_settings.video_aspect = mx_aspect_default_index();
		}
	}
	
	scope.mx_settings_video_fullscreen				= scope.mx_settings.video_fullscreen;
	scope.mx_settings_video_scale					= scope.mx_settings.video_scale;
	scope.mx_settings_video_aspect					= mx_aspect_normalize_index(scope.mx_settings.video_aspect);
	scope.mx_settings_audio_volume_bgm				= scope.mx_settings.audio_volume_bgm;
	scope.mx_settings_audio_volume_sfx				= scope.mx_settings.audio_volume_sfx;
	scope.mx_settings_input_volume_rumble			= scope.mx_settings.input_volume_rumble;
	scope.mx_settings_tweak_show_damage_numbers		= scope.mx_settings.tweak_show_damage_numbers;
	scope.mx_settings_tweak_show_hearts_warning		= scope.mx_settings.tweak_show_hearts_warning;
	scope.mx_settings_tweak_show_run_time			= scope.mx_settings.tweak_show_run_time;
	scope.mx_settings_tweak_skip_warning_legal		= scope.mx_settings.tweak_skip_warning_legal;
	scope.mx_settings_tweak_skip_shop_dialogue		= scope.mx_settings.tweak_skip_shop_dialogue;
	scope.mx_settings_tweak_skip_stage_transition	= scope.mx_settings.tweak_skip_stage_transition;
	scope.mx_settings_tweak_skip_intro_ending		= scope.mx_settings.tweak_skip_intro_ending;
	scope.mx_settings_tweak_auto_climb		        = scope.mx_settings.tweak_auto_climb;
	scope.mx_settings_bindings						= scope.mx_settings.bindings;
	
	// overwrite default plug-in bindins with the custom ones
	input_system_import(scope.mx_settings_bindings);
};

/** ---------------------------------------------------------------------------
* saves all global.mx_records into its own structure and then to file.
*/
function mx_savefile_save_records() {
	var scope = global; // reduce variable lookup
	
	mx_savefile_json_save(scope.mx_savefile_records, scope.mx_records);
};

/** ---------------------------------------------------------------------------
* loads records from file and into global.mx_records.
*/
function mx_savefile_load_records() {
	var scope = global; // reduce variable lookup
	
	scope.mx_records = mx_savefile_json_load(scope.mx_savefile_records);
  
    // if you didn't read a valid gamedata, use the default data instead
    // NOTE: for reading gamedata you might want to add some extra validation
    // to prevent crashes from readable but invalid JSON, e.g. `{ "lorem": "lol", "ipsum": "rofl" }`
    // instead of `{ "some_list": [...], "other_list": [...], "yet_another_list": [...] }`
    if (!is_struct(scope.mx_records)) {
        scope.mx_records = mx_default_records();
    } else {
		////REVIEW make sure all used properties exist even if this savefile is from an older version
		// this would catch situations where the save file loaded but not all expected properties are found
	}
};
#endregion

#region JSON / FILE
// ----------------------------------------------------------------------------
// low-level functions, NEVER call these from outside this script.
// thanks to Alice.83 (forum.gamemaker.io) for perfectly explaining the current
// best practices to saving and loading game data.
// these four functions are taking directly from their explanation.
// ----------------------------------------------------------------------------

/// @description Loads a given JSON file into a GML value (struct/array/string/real).
/// @param {string} filename        The path of the JSON file to load.
function mx_savefile_json_load(_filename) {
    var _json_content = mx_savefile_file_read_all_text(_filename);
	
    if (is_undefined(_json_content)) {
        return undefined;
	}
  
    try {
        return json_parse(_json_content);
    } catch (_) {
        // if the file content isn't a valid JSON, prevent crash and return undefined instead
        return undefined;
    }
};

/// @description Saves a given GML value (struct/array/string/real) into a JSON file.
/// @param {string} filename        The path of the JSON file to save.
/// @param {any} value                The value to save as a JSON file.
function mx_savefile_json_save(_filename, _value) {
    var _json_content = json_stringify(_value);
	
    mx_savefile_file_write_all_text(_filename, _json_content);
};

/// @description Reads entire content of a given file as a string, or returns undefined if the file doesn't exist.
/// @param {string} filename        The path of the file to read the content of.
function mx_savefile_file_read_all_text(_filename) {
    if (!file_exists(_filename)) {
        return undefined;
    }
  
    var _buffer = buffer_load(_filename);
    var _result = buffer_read(_buffer, buffer_string);
    
	buffer_delete(_buffer);
	
    return _result;
};

/// @description Creates or overwrites a given file with the given string content.
/// @param {string} filename        The path of the file to create/overwrite.
/// @param {string} content            The content to create/overwrite the file with.
function mx_savefile_file_write_all_text(_filename, _content) {
    var _buffer = buffer_create(string_length(_content), buffer_grow, 1);
	
    buffer_write(_buffer, buffer_string, _content);
    buffer_save(_buffer, _filename);
    buffer_delete(_buffer);
};
#endregion