/** --- Castlevania MX --------------------------------------------------------
 * Fan-made in 2026 for Castlevania's 40th Anniversary
 * @author Mordenkainen
 *
 * see the castlevania_mx_source.txt file for more information.
 */

#region MAIN()
// ----------------------------------------------------------------------------
// this acts as "Main" because the code is executed on the global scope so it's
// automatically executed when the application starts, before any room logic.
// ----------------------------------------------------------------------------
mx_main_globals();
mx_main_savefiles();
mx_main_audio();
mx_main_video();
mx_main_input();
mx_main_debug();
// ----------------------------------------------------------------------------
// the Main room will now automagically start so nothing special is required.
#endregion

#region MAIN FUNCTIONS
/** ---------------------------------------------------------------------------
* define and initialise all global constants and variables so that subsequent
* code can always read from, or write values to, these without having to check
* whether they've been defined.
*/
function mx_main_globals() {
	var scope = global; // reduce variable lookup

	// constants
	// values which are not supposed to change during execution
	// ------------------------------------------------------------------------
	// release name displayed on the title screen
	// if you'd like to use this code please name your fan-game something else.
	scope.mx_app_name = "MX";

	// version number displayed on the title screen (yy.MM.dd date format)
	scope.mx_app_version = "26.06.10";
	// Pssst... are you worried about a 2.1K disaster? Keep calm, live longer.
	// If you're a programmer in 2099 looking at this: hello from the past!
	// I hope you're being paid handsomely for "fixing" this; you're welcome!
	// P.S. if you are not a human then riddle me this:
	//	Jeffries always lies
	//	signed, Jeffries

	// filename.extension for the different savefiles
	scope.mx_savefile_settings = "settings.sav"; // where settings, controls and tweaks will be stored
	scope.mx_savefile_records = "records.sav"; // where best runs will be recorded
	scope.mx_savefile_save0 = "slot1.sav"; // first slot
	scope.mx_savefile_save1 = "slot2.sav"; // second slot
	scope.mx_savefile_save2 = "slot3.sav"; // third slot

	// changes when in "debug" i.e. not necessarily GameMaker Debug (F6)
	//DEBUG turn all off for final build
	scope.mx_debug_cheats_enable = false;
	scope.mx_debug_konami_code = false;
	scope.mx_debug_show_debug_overlay = false;
	scope.mx_debug_mute_bgm = false;
	scope.mx_debug_video_scale = false;
	scope.mx_debug_video_fullscreen = false;
	scope.mx_debug_slot_warp = false; // will be auto-true if any variables below are filled with something that isn't NOONE
	
	scope.mx_debug_slot0_start_room = noone;
	//scope.mx_debug_slot0_start_room = rmStage0_Garden;
	//scope.mx_debug_slot0_start_room = rmStage1_Entrance;
	//scope.mx_debug_slot0_start_room = rmStage2_Cellar;
	//scope.mx_debug_slot0_start_room = rmStage3_Boss;
	//scope.mx_debug_slot0_start_room = rmStage4_Barracks;
	//scope.mx_debug_slot0_start_room = rmStage5_Treasure;
	//scope.mx_debug_slot0_start_room = rmStage6_Boss;
	//scope.mx_debug_slot0_start_room = rmStage7_Ruins;
	//scope.mx_debug_slot0_start_room = rmStage8_Ramparts;
	//scope.mx_debug_slot0_start_room = rmStage9_Boss;
	
	scope.mx_debug_slot1_start_room = noone;
	//scope.mx_debug_slot1_start_room = rmStage10_Catacombs;
	//scope.mx_debug_slot1_start_room = rmStage11_Courtyard;
	//scope.mx_debug_slot1_start_room = rmStage12_Boss;
	//scope.mx_debug_slot1_start_room = rmStage13_Dungeon;
	//scope.mx_debug_slot1_start_room = rmStage14_Sorrow;
	//scope.mx_debug_slot1_start_room = rmStage15_Boss;
	//scope.mx_debug_slot1_start_room = rmStage16_Bridge;
	//scope.mx_debug_slot1_start_room = rmStage17_Clock;
	//scope.mx_debug_slot1_start_room = rmStage18_Boss;
	
	scope.mx_debug_slot2_start_room = noone;
	//scope.mx_debug_slot2_start_room = rmTutorial1;
	//scope.mx_debug_slot2_start_room = rmCodex;
	//scope.mx_debug_slot2_start_room = rmStatus;
	//scope.mx_debug_slot2_start_room = rmTransition;
	//scope.mx_debug_slot2_start_room = rmShop;
	//scope.mx_debug_slot2_start_room = rmIntro1;
	//scope.mx_debug_slot2_start_room = rmEnding1;
	//scope.mx_debug_slot2_start_room = rmCutsceneFall;
	//scope.mx_debug_slot2_start_room = rmWorkInProgress;

	// ui definitions
	// although 480x270 would have been pixel perfect for fullscreen 1080p with
	// a x4 integer scale, the original art is authored at 400x224 resolution.
	// so instead, go down to 384x216 which is a perfect x5 integer scale.
	// stage rooms can have any size but the cam/viewport must be set to this:
	scope.mx_ui_video_width_min = 384;
	scope.mx_ui_video_height_min = 216;
	scope.mx_ui_video_scale_min = 2; // minimum window scaling allowed (no point letting the window go smaller than this)
	scope.mx_ui_video_scale_max = 8; // maximum window scaling allowed (4K integer scaling)
	scope.mx_ui_text_separation = 16; // spacing between lines of text
	scope.mx_ui_text_width_max = 300; // break lines of text on this width
	
	// performance limits
	// these ended up being unnecessary for performance reasons because GM is
	// not slow and the only other time where they are tripped is when there's
	// a bug in the spawner, in which case we have bigger problems.
	scope.mx_perf_max_debris = 64; // increased from 32 for the "Frankenstein" fight
	scope.mx_perf_max_hearts = 64; // increased from 32 for the Grim Reaper fight
	scope.mx_perf_max_popups = 8;
	scope.mx_perf_max_trails_foe = 8;
	scope.mx_perf_max_trails_player = 8;
	
	// defaults before loading existing savefile
	scope.mx_settings_video_fullscreen = false;
	scope.mx_settings_video_scale = scope.mx_ui_video_scale_min;
	scope.mx_settings_video_aspect = mx_aspect_default_index();
	scope.mx_settings_audio_volume_bgm = 0.8;
	scope.mx_settings_audio_volume_sfx = 0.8;
	scope.mx_settings_input_volume_rumble = 0.8;
	scope.mx_settings_tweak_show_damage_numbers = false;
	scope.mx_settings_tweak_show_hearts_warning = false;
	scope.mx_settings_tweak_show_run_time = false;
	scope.mx_settings_tweak_skip_warning_legal = false;
	scope.mx_settings_tweak_skip_shop_dialogue = false;
	scope.mx_settings_tweak_skip_stage_transition = false;
	scope.mx_settings_tweak_skip_intro_ending = false;
	scope.mx_settings_tweak_auto_climb = false;
	scope.mx_settings_bindings = input_system_export(false, false); // fetch the current bindings in the plug-in
	
	// defaults for gameplay
	scope.mx_game_hp_start = 10;
	scope.mx_game_upgrade_hp1 = 13;
	scope.mx_game_upgrade_hp2 = 16; // which is also the hp_max
	scope.mx_game_hp_max = scope.mx_game_upgrade_hp2;
	scope.mx_game_hearts_max = 99;
	scope.mx_game_whip0_damage = 6;
	scope.mx_game_whip1_damage = 8;
	scope.mx_game_whip2_damage = 10;
	scope.mx_game_gold_fraction_death = 0.1; // % of gold lost when respawning in same stage (EASY or NORMAL)
	scope.mx_game_falldamage_fraction = 48; // after reaching terminal velocity, lose 1 hp for every of this fallen
	scope.mx_game_attack_heart_cost_dagger = 1;
	scope.mx_game_attack_heart_cost_axe = 2;
	scope.mx_game_attack_heart_cost_holywater = 3;
	scope.mx_game_attack_heart_cost_boomerang = 4;
	scope.mx_game_attack_heart_cost_stopwatch = 5;
	scope.mx_game_defence_heart_cost_dagger = 1;
	scope.mx_game_defence_heart_cost_axe = 2;
	scope.mx_game_defence_heart_cost_holywater = 3;
	scope.mx_game_defence_heart_cost_boomerang = 4;
	scope.mx_game_defence_heart_cost_stopwatch = 5;
	
	// state
	// gameplay values that constantly change during gameplay
	// some of which will be used to refresh savefile.
	// ------------------------------------------------------------------------
	scope.mx_state_slot = 0; // which slot to load from/save to
	scope.mx_state_hp = scope.mx_game_hp_start;
	scope.mx_state_hearts = 0;
	scope.mx_state_run_mode = MX_RUN_MODE.STOPPED;
	scope.mx_state_goto = rmStage0_Garden; // after intermission / pause, which room to go to
	scope.mx_state_boss_hp = 0; // health bar of current boss
	scope.mx_state_boss_hp_max = 0; // max health bar of current boss
	scope.mx_state_boss_name = ""; // name of current boss, if not empty will draw the boss's health bar
	scope.mx_state_bgm_playing = noone; // keeps track of the current BGM for the stopwatch to resume

	// read from/stored into savefile
	// note: there is no point in storing hit points and hearts here because
	// saves only happen at the Shop so savegame hp is always one of these:
	//	global.mx_game_upgrade_hp2
	//	global.mx_game_upgrade_hp1
	//	global.mx_game_hp_start
	// depending on which upgrades have been purchased, and hearts is always
	// zero, unless on EASY where they start at 30.
	scope.mx_state_started = false;
	scope.mx_state_run_time = 0;
	scope.mx_state_gold = 0;
	scope.mx_state_name = "Normal";
	scope.mx_state_difficulty = MX_DIFFICULTY.NORMAL;
	scope.mx_state_stage = 0;
	scope.mx_state_subweapon = 0;
	scope.mx_state_upgrade_hp1 = false;
	scope.mx_state_upgrade_hp2 = false;
	scope.mx_state_upgrade_whip1 = false;
	scope.mx_state_upgrade_whip2 = false;
	scope.mx_state_upgrade_shot1 = false;
	scope.mx_state_upgrade_shot2 = false;
	scope.mx_state_bestiary = [0,];
	
	// savefiles
	// data structures & default values for a first run and before loading from
	// settings, records and slots.
	// ------------------------------------------------------------------------
	scope.mx_settings = mx_default_settings();
	scope.mx_records = mx_default_records();
	scope.mx_slot = mx_default_slot();
};

/** ---------------------------------------------------------------------------
* make sure all (settings, records, slots) savefiles exist, whether we are on
* the first run or the user has manually deleted some so that subsequent code
* can always load from, or save to, these without having to check whether
* they've been created.
*/
function mx_main_savefiles() {
	var scope = global; // reduce variable lookup
	
	if (!file_exists(scope.mx_savefile_settings)) {
		// because we're saving for the first time we don't need to reload it
		mx_savefile_save_settings();
	} else {
		// load the existing settings.
		mx_savefile_load_settings();
	}

	if (!file_exists(scope.mx_savefile_records)) {
		// because we're saving for the first time we don't need to reload it
		mx_savefile_save_records();
	} else {
		// load the existing records.
		mx_savefile_load_records();
	}

	// all slots share the same structure
	if (!file_exists(scope.mx_savefile_save0)) {
		mx_savefile_save_slot(0);
	}

	if (!file_exists(scope.mx_savefile_save1)) {
		mx_savefile_save_slot(1);
	}

	if (!file_exists(scope.mx_savefile_save2)) {
		mx_savefile_save_slot(2);
	}
};

/** ---------------------------------------------------------------------------
* initialise audio to the current settings, especially the song loop timings.
*/
function mx_main_audio() {
	var scope = global; // reduce variable lookup
	
	// initialise all song loop timings
	////REVIEW maybe add loop timings for bgmFinalFight?
	audio_sound_loop_start(bgmStage17, 0);
	audio_sound_loop_end(bgmStage17, 110.880);
	
	// these are unchanged from RV
	audio_sound_loop_start(bgmCastlevania, 7.444);
	audio_sound_loop_end(bgmCastlevania, 47.794);

	audio_sound_loop_start(bgmUnderground, 0.163);
	audio_sound_loop_end(bgmUnderground, 18.434);

	audio_sound_loop_start(bgmHeartOfFire, 7.504);
	audio_sound_loop_end(bgmHeartOfFire, 141.901);

	audio_sound_loop_start(bgmNothingToLose, 0.025);
	audio_sound_loop_end(bgmNothingToLose, 140.840);

	audio_sound_loop_start(bgmStalker, 0.026);
	audio_sound_loop_end(bgmStalker, 145.123);

	audio_sound_loop_start(bgmOutOfTime, 0.00);
	audio_sound_loop_end(bgmOutOfTime, 70.493);

	audio_sound_loop_start(bgmVampireKiller, 0.025);
	audio_sound_loop_end(bgmVampireKiller, 134.445);

	audio_sound_loop_start(bgmWalkingOnTheEdge, 6.425);
	audio_sound_loop_end(bgmWalkingOnTheEdge, 172.863);

	audio_sound_loop_start(bgmWickedChild, 22.696);
	audio_sound_loop_end(bgmWickedChild, 113.391);
};

/** ---------------------------------------------------------------------------
* initialise video to the current settings, especially the window size
* and type before anything is shown.
*/
function mx_main_video() {
	var scope = global; // reduce variable lookup

	// because there's no 3D we can disable depth buffers for a tiny optimisation
	// https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Drawing/Surfaces/surface_depth_disable.htm
	surface_depth_disable(true);

	mx_gfx_reset_window();
	mx_gfx_reset_scribble();
	mx_gfx_palette_set_shader();
};

/** ---------------------------------------------------------------------------
* initialise input to the current settings.
*/
function mx_main_input() {
	var scope = global; // reduce variable lookup
	
	// this ended up not being needed but leaving it empty
	// just in case the need arises in a patch
};

/** ---------------------------------------------------------------------------
* perform any changes according to global.mx_debug* definitions.
*/
function mx_main_debug() {
	var scope = global; // reduce variable lookup
	
	show_debug_overlay(scope.mx_debug_show_debug_overlay);
	
	if (scope.mx_debug_mute_bgm) {
		scope.mx_settings_audio_volume_bgm = 0;
	}
	
	if (scope.mx_debug_video_scale) {
		scope.mx_settings_video_scale = 3;
		
		window_set_size(scope.mx_ui_video_width_min * scope.mx_settings_video_scale, scope.mx_ui_video_height_min * scope.mx_settings_video_scale);
	}
	
	if (scope.mx_debug_video_fullscreen) {
		window_enable_borderless_fullscreen(scope.mx_debug_video_fullscreen); // must be called before window_set_fullscreen()
		window_set_fullscreen(scope.mx_debug_video_fullscreen);
	}
	
	scope.mx_debug_slot_warp = noone != scope.mx_debug_slot0_start_room || noone != scope.mx_debug_slot1_start_room || noone != scope.mx_debug_slot2_start_room;
};
#endregion

#region HELPERS
// ----------------------------------------------------------------------------
// define helper methods that don't have a dedicated script.
// ----------------------------------------------------------------------------

function mx_default_slot() {
	var output = {
		// a value of false means this save slot is empty
		started: false,
		
		// total amount of time; this is never reverted on death & reload
		run_time: 0,

		// current gold
		gold: 0,
		
		// the slot's difficulty name
		name: "Normal",

		// the slot's difficulty
		difficulty: MX_DIFFICULTY.NORMAL,

		// points to the current stage
		// not necessarily where the player will spawn on a reload
		stage: 0,

		// current sub-weapon / defensive power
		// 0 points to a dummy sub-weapon that does nothing
		subweapon: 0,

		// which upgrades have been purchased at the Shop
		upgrade_hp1: false,
		upgrade_hp2: false,
		upgrade_whip1: false,
		upgrade_whip2: false,
		upgrade_shot1: false,
		upgrade_shot2: false,

		// fill with indices of foes that player has encountered so they
		// become visible and selectable in the bestiary screen
		// this is updated on death & reload
		// always filled with at least [0,] which is Simon's entry
		bestiary: [0,],
	};
	
	return output;
};

function mx_default_settings() {
	var scope = global; // reduce variable lookup
	
	var output = {
		video_fullscreen: false,
		video_scale: scope.mx_ui_video_scale_min,
		video_aspect: mx_aspect_default_index(),
		audio_volume_bgm: 0.8,
		audio_volume_sfx: 0.8,
		input_volume_rumble: 0.8,

		// tweaks
		// --------------------------------------------------------------------
		tweak_show_damage_numbers: false,
		tweak_show_hearts_warning: false,
		tweak_show_run_time: false,
		tweak_skip_warning_legal: false,
		tweak_skip_shop_dialogue: false,
		tweak_skip_stage_transition: false,
		tweak_skip_intro_ending: false,
		tweak_auto_climb: false,
		
		// controls & menus
		// --------------------------------------------------------------------
		bindings: input_system_export(false, false), // fetch the current bindings in the plug-in
	};
	
	return output;
};

function mx_default_records() {
	var output = {
		easy_run_time: 0,
		easy_gold: 0,
		easy_timestamp: "",
		
		normal_run_time: 0,
		normal_gold: 0,
		normal_timestamp: "",
		
		hard_run_time: 0,
		hard_gold: 0,
		hard_timestamp: "",
		
		nes_run_time: 0,
		nes_gold: 0,
		nes_timestamp: "",
	};
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns a length of time in seconds, taking into account the set framerate.
*/
function mx_time_seconds(seconds = 1) {
	return game_get_speed(gamespeed_fps) * seconds;
};

/** ---------------------------------------------------------------------------
* advances the enemy's ai behaviour to the next in the sequence of think nodes.
*/
function mx_ai_next(force_behaviour = undefined, restart_to_pool = undefined) {
	// reset behaviour counter
	ai_counter = 0;
	
	// if the entity has animation, a change in behaviour always resets it
	image_index = 0;
	
	// override defined sequence
	if (!is_undefined(force_behaviour)) {
		ai_now = force_behaviour;
		
		// because the node step is not advanced here
		// the next normal call will resume previous behaviour change
		return;
	}
	
	// advance to the next think node
	++ai_step;
	
	// make sure we wrap around to the start of the behaviour queue
	if (ai_step > array_length(ai_nodes) - 1) {
		// or directly to any custom step if defined
		if (!is_undefined(restart_to_pool)) {
			var chance_next_behaviour = irandom(array_length(restart_to_pool) - 1);
			
			ai_now = restart_to_pool[chance_next_behaviour];
			
			return;
		}
		
		ai_step = ai_restart_to;
	}
	
	// set the new behaviour according to the sequence
	ai_now = ai_nodes[ai_step];
};
#endregion

#region CONSTS (enums)
// ----------------------------------------------------------------------------
// define all CONSTS (enums)
// these could be put elsewhere but since they are also declared on the global
// scope, we'll keep it all here to minimise the amount of "loose" code.
// ----------------------------------------------------------------------------

enum MX_AI {
	// these are the generic behaviours common to most enemies
	IDLE = 0,
	MOVE,
	ATTACK,
	
	// these more descriptive behaviour names are specific to some enemies
	// or when the generic names are not enough
	PATROL,
	FETCH,
	AIM,
	DROP,
	JUMP,
	CHARGE,
	THROW,
	POUND,
	FLAME,
};

enum MX_DIFFICULTY {
	// similar to 1993's Famicom easy mode:
	//	start game and every new area with 30 hearts
	//	no knockback on hit
	//	bosses take twice as much damage
	// also:
	//	on death, restart from current stage losing a bit of gold and some hearts
	//	shop prices are cheaper
	EASY = 0,
		
	// this is the recommended difficulty mode
	NORMAL,
		
	// similar to the 1986's "Second Quest"
	//	stages have more enemies
	//	stronger enemies appear in earlier stages
	// also:
	//	enemies never drop pork chops
	//	shop prices are more expensive
	//	on death, always restart from last save
	HARD,
	
	// same as HARD, also:
	//	no defensive sub-weapon powers
	//	no 8-way whip or aim-lock
	//	never deal critical hits
	NES,
};

enum MX_RUN_MODE {
	// pauses the run_time and health bar is invisible (and everything else
	// drawn by objGame for that matter). This only changes when the player
	// spawns and is used for anything before the intro, game select, load,
	// every area transition and anything after defeating the main boss:
	// ending & credits.
	STOPPED = 0,
		
	// normal gameplay, draw health bar, boss bar, make enemies move, etc.
	// run_time is running
	RUNNING,
		
	// show mini-menu "Resume / Bestiary / Status / Quit" overlay.
	// run_time is running
	PAUSED,
		
	// player is looking at Bestiary / Status screens.
	// run_time is running
	CODEX,
		
	// player is looking at end-of-stage Shop screen.
	// run_time is running
	SHOP,
	
	// after touching the last orb, we stop the run_time from increasing
	// but we want to keep drawing the health bar, etc. for the extra drama
	ENDGAME,
};
#endregion