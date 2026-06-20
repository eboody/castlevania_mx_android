// this object must be added to rmMain, on a layer uniquely named "main".
// the room must the the HOME room and the instance of this object
// must be called "mx_game_state" and must be set as "persistent".
//	never use Creation Code, instead always use Create events.
//	this should be the ONLY persistent object in the entire game.

scope = global; // reduce variable lookup

// this will store ticks running and will increase run_time every second
// as long as the game is NOT in MX_RUN_MODE.STOPPED
game_run_time_ticks = 0;

#region PAUSE MINI-MENU BOX
// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the pause menu is on the centre of the screen
menu_options_spacer = 16;
menu_options_x = scope.mx_ui_video_width_min / 2;
menu_options_y = (scope.mx_ui_video_height_min / 2) - 32;
menu_options = [
	"Resume",
	"Bestiary",
	"Status",
	"Tutorial",
	"Quit to Title",
]; // every item MUST have a corresponding Alarm to trigger
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number

menu_options_box_width = 128;
menu_options_box_height = 88; // was 72 when there was no tutorial
menu_options_box_x = menu_options_x - (menu_options_box_width / 2);
menu_options_box_y = menu_options_y;
#endregion

#region PLAYER STATUS BAR (ALSO BOSS BAR AND TIMER)
// all these coordinates are relative to origin (top-left of screen - not room)
game_gui_base_x = 5;
game_gui_base_y = 5;
game_gui_subweapon_index = 0;
game_gui_subweapon_x = 5;
game_gui_subweapon_y = 5;
game_gui_hp_size = 0; // index
game_gui_healthbar_size = 0; // index, according to upgrades purchased
game_gui_healthbar_x = 45;
game_gui_healthbar_y = 14;
game_gui_hearts_text = "";
game_gui_hearts_text_x = game_gui_base_x + 58;
game_gui_hearts_text_y = game_gui_base_y + 19;

// boss
game_gui_bossbar_size = 0; // in pixels
game_gui_bossbar_x = 373;
game_gui_bossbar_y = 14;
game_gui_bossbar_height = 6;
game_gui_bossbar_text = "";
game_gui_bossbar_text_x = 379;
game_gui_bossbar_text_y = 5;

// timer
game_gui_run_time_text = mx_string_format_time(scope.mx_state_run_time, "{0}");
game_gui_run_time_text_x = 379;
game_gui_run_time_text_y = 5;
#endregion

#region SKYBOX
// 1) must be on a layer called "sky"
// 2) layer must have a sprite defined
// 3) this sprite should be 384 x 108
// 4) layer should be hidden in the editor
skybox_background = noone;
skybox_sprite = noone;
#endregion

#region PARALLAX SCROLLING
// setup any parallax layers that might exist
//	name must start with "parallax" and:
//	the layer offset X, Y values determine parallax axis and "speed":
//		offset X = move horizontally
//		offset Y = move vertically
//	offset values mean:
//		0 = parallax is OFF on that axis (layer will move as any other layer)
//		1 = slow (5% normal)
//		2 = common (25% normal)
//	any other value default to 0 (zero)
parallax_count = 0; // will store the number of parallax layers in use

// type of parallax calculation to use
// 0 = simplest
// 1 = relative
// 2 = delta (int)
// 3 = delta (frac)
parallax_calc_type = 0;

// parallax layer scrolling default speeds (depends on layer offsets)
// 1
parallax_weight_x_slow = 0.15;
parallax_weight_y_slow = 0.01;
// 2
parallax_weight_x_common = 0.25;
parallax_weight_y_common = 0.05;

// will store the previous camera position so we know the delta
camera_previous_x = 0;
camera_previous_y = 0;

// will store all parallax layers, if any
parallax_layers = [];
#endregion

// prepare
mx_gfx_colours_fill();

// the following will kick-off the "game" by showing the first proper screen.
room_goto_next();