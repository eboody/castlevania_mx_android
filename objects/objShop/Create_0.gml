scope = global; // reduce variable lookup

// 0 => simon walks to starting pos
// 1 => show dialogue 1
// 2 => show dialogue 2
// 3 => allow user to select upgrade or none
// 4 => simon walks offscreen
screen_mode = 0;
simon_positions = [
	64, // simon stops walking here
	128, // choose upgrade_whip
	176, // choose upgrade_hp
	224, // choose upgrade_shot
	352, // choose exit
];

// from each position, seconds to exit to the right
// these will be set to ZERO if they cannot be selected
simon_positions_timers = [
	0, // first option will not be used
	mx_time_seconds(4.5),
	mx_time_seconds(3.7),
	mx_time_seconds(2.9),
	mx_time_seconds(0.9),
];

// show text below options
string_text_positions = [
	"", // initial position
	"Whip damage",
	"Max health",
	"Weapon throws",
	"Exit",
];

string_text_exit_draw = false;
string_text_exit = "";
string_text_exit_x = 352;
string_text_exit_y = 200;

string_text_separation = 12;
string_text_width = 240; // fit the text inside the dialogue box
string_text_contents = "";
menu_options_min = 1;
menu_options_max = 4;
menu_selection = menu_options_min;
simon_object = instance_find(objTransitionSimon, 0);
dialogue_layer = layer_get_id("dialogue");

// default values
player_has_enough_gold = false;
shop_price = 0;
string_text_dialogue1 = "";
string_text_dialogue2 = "";
string_text_price = "";
string_text_dialogue2_not_enough_gold = @"It seems you have not found much gold.

Unfortunately my boons shall remain unsold.";

// any layers here will be set visible for each particular shop
// so they must all be set invisible in the editor to start with
var layer_ids_set_visible = [];

////DEBUG for testing each Shop
//scope.mx_state_stage = 3;
//scope.mx_state_stage = 6;
//scope.mx_state_stage = 9;
//scope.mx_state_stage = 12;
//scope.mx_state_stage = 15;
//scope.mx_state_stage = 17;
//scope.mx_state_gold = 10000;
//scope.mx_state_gold = 9999;

// determine shop price, dialogue, layers, etc. depending
// on the current stage (which will only advance on Shop exit).
// this is not a function because it is ever only called from here
// we only need to check for the end of area stages
switch (scope.mx_state_stage) {
	#region SHOP 1 - PHANTOM BAT
	case 3:
		// shop prices also change with difficulty
		shop_price = 1000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 1500 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 4000 : shop_price;
	
		// set appropriate dialogue for this area
		string_text_dialogue1 = @"Simon be not afraid, I'm here to aid in your raid.

Take this map of the castle grounds, so you never get turned around.";

		string_text_dialogue2 = @"The Phantom corrupted my bats, you have my deepest regards.

Choose a boon on this night, it's yours... for a price.";
		
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage3"), layer_get_id("lightshafts"));
		
		break;
	#endregion
	
	#region SHOP 2 - QUEEN MEDUSA
	case 6:
		// shop prices also change with difficulty
		shop_price = 2000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 2500 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 4000 : shop_price;

		// set appropriate dialogue for this area
		string_text_dialogue1 = @"Something never foreseen, the death of the Gorgon Queen!

But beware the medusa heads that remain, revenge they will try to claim.";

		string_text_dialogue2 = @"Despite this great victory, Dracula awaits your misery.

Choose a boon on this night, it's yours... for a price.";
	
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage6"), layer_get_id("background_stage6_bg"));

		// also remove the thunder
		instance_destroy(objThunderFlash);

		break;
	#endregion
	
	#region SHOP 3 - MUMMIES
	case 9:
		// shop prices also change with difficulty
		shop_price = 2000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 2500 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 5000 : shop_price;

		// set appropriate dialogue for this area
		//as part of your quest.
		string_text_dialogue1 = @"The honoured death are laid to rest, their souls no longer possessed.

The next ones are Igor & Frankenstein, so call upon your hallowed blood line.";
// Igor. On this quest you swore.

		string_text_dialogue2 = @"Despite this great victory, Dracula awaits your misery.

Choose a boon on this night, it's yours... for a price.";
		
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage9"), layer_get_id("background_stage9_bg"), layer_get_id("sky_stage9"));
		
		// also remove the thunder
		instance_destroy(objThunderFlash);

		break;
	#endregion
	
	#region SHOP 4 - FRANKENSTEIN
	case 12:
		// shop prices also change with difficulty
		shop_price = 2000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 2500 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 5000 : shop_price;

		// set appropriate dialogue for this area
		string_text_dialogue1 = @"The unholy pair has been slain! Let hope never wane.

But quicken your pace and steel your heart against the timekeeper, for he is The Grim Reaper.";

		string_text_dialogue2 = @"Despite this great victory, Dracula awaits your misery.

Choose a boon on this night, it's yours... for a price.";
		
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage12"));
		
		// also remove the thunder
		instance_destroy(objThunderFlash);

		break;
	#endregion
	
	#region SHOP 5 - GRIM REAPER
	case 15:
		// shop prices also change with difficulty
		shop_price = 3000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 5000 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 8000 : shop_price;

		// set appropriate dialogue for this area
		string_text_dialogue1 = @"Death reaps no longer, the living grow stronger.

While Dracula's ally shall return, this is no longer your concern.";

		string_text_dialogue2 = @"Despite this great victory, Dracula awaits your misery.

Choose a boon on this night, it's yours... for a price.";
		
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage15"), layer_get_id("background_stage15_decals"), layer_get_id("background_stage15_bg"));
		
		// also remove the thunder
		instance_destroy(objThunderFlash);

		break;
	#endregion
	
	#region SHOP 6 - BEFORE DRACULA
	case 17:
		// shop prices also change with difficulty
		shop_price = 1000;
		shop_price = MX_DIFFICULTY.NORMAL == scope.mx_state_difficulty ? 1500 : shop_price;
		shop_price = MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 8000 : shop_price;

		// set appropriate dialogue for this area
		string_text_dialogue1 = @"The Count awaits your visit, to probe your heart for a pile of secrets.

Avoid his stare, move low and aim high. The monster must perish tonight.";

		string_text_dialogue2 = @"Choose wisely this next boon, for it will be your last one.

For myself I take no fee, I offer a reduced cost for thee.";
		
		// show the respective layers/objects
		array_push(layer_ids_set_visible, layer_get_id("background_stage17"));
		
		// also remove the thunder
		instance_destroy(objThunderFlash);

		break;
	#endregion
}

// make the required layers visible
for (var i = 0, iend = array_length(layer_ids_set_visible); i < iend; ++i) {
	layer_set_visible(layer_ids_set_visible[i], true);
}

// does the player have enough gold to purchase anything?
player_has_enough_gold = shop_price <= scope.mx_state_gold;
string_text_price = player_has_enough_gold ? string_text_dialogue2 : string_text_dialogue2_not_enough_gold;
string_text_price += mx_string_format_gold_price(scope.mx_state_gold, shop_price);

// the upgrade icons will be hidden for new game or for slots which have not purchased them
// they will be moved offscreen (up) and moved back if they should be visible
// fetch upgrade icon ids and hide all of them
upgrade_icons = mx_game_status_upgrade_icons_get_reset();

// check current player upgrades
status_slot = mx_savefile_get_slot_from_state();

////DEBUG testing coming into Shop with some upgrades
//status_slot.upgrade_whip1 = true;
//status_slot.upgrade_whip2 = true;
//status_slot.upgrade_hp1 = true;
//status_slot.upgrade_hp2 = true;
//status_slot.upgrade_shot1 = true;
//status_slot.upgrade_shot2 = true;

// change the status slot so that only the first of each
// is shown, if it's not been purchased yet
// this is INVERTED from the status so TRUE means show
// the icon because the player does NOT have it
status_shop = status_slot;

// if the player cannot purchase anything, do not show them
if (player_has_enough_gold) {
	status_shop.upgrade_whip1 = !status_shop.upgrade_whip1;
	status_shop.upgrade_whip2 = !status_shop.upgrade_whip1 && !status_shop.upgrade_whip2;
	status_shop.upgrade_hp1 = !status_shop.upgrade_hp1;
	status_shop.upgrade_hp2 = !status_shop.upgrade_hp1 && !status_shop.upgrade_hp2;
	status_shop.upgrade_shot1 = !status_shop.upgrade_shot1;
	status_shop.upgrade_shot2 = !status_shop.upgrade_shot1 && !status_shop.upgrade_shot2;
} else {
	status_shop.upgrade_whip1 = false;
	status_shop.upgrade_whip2 = false;
	status_shop.upgrade_hp1 = false;
	status_shop.upgrade_hp2 = false;
	status_shop.upgrade_shot1 = false;
	status_shop.upgrade_shot2 = false;
}

// set to 0 any positions which can not longer be purchased
// also see if the first is unavailable
if (player_has_enough_gold) {
	// invalidate any positions where the are no upgrades to get
	if (!status_shop.upgrade_whip1 && !status_shop.upgrade_whip2) {
		simon_positions_timers[1] = 0;
		
		// the first position is unavailable
		menu_selection = 2;
	}
	
	if (!status_shop.upgrade_hp1 && !status_shop.upgrade_hp2) {
		simon_positions_timers[2] = 0;
		
		// the second position is ALSO unavailable
		if (2 == menu_selection) {
			menu_selection = 3;
		}
	}
	
	if (!status_shop.upgrade_shot1 && !status_shop.upgrade_shot2) {
		simon_positions_timers[3] = 0;
		
		// there is NO situation where all 3 upgrades are unavailable
		// so the starting position is always available
		// but just in case
		if (3 == menu_selection) {
			// can only exit
			menu_selection = 4;
		}
	}
} else {
	simon_positions_timers[1] = 0;
	simon_positions_timers[2] = 0;
	simon_positions_timers[3] = 0;
	
	// can only exit
	menu_selection = menu_options_max;
}

// allow dialogue to be auto-skipped
if (scope.mx_settings_tweak_skip_shop_dialogue) {
	alarm[1] = 1;
} else {
	// auto-trigger dialogue
	alarm[1] = mx_time_seconds(1.75);
}

// prepare
mx_gfx_colours_fill();

audio_stop_all();

// play the awesome 8-bit rendition of Super Castlevania IV intro by Loeder
mx_audio_play_fanfare(bgmIntro1, 0.25);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);

// hide the dialogue box
layer_set_visible(dialogue_layer, false);

// have Simon walk to the starting position
simon_object.stop_moving_at_x = simon_positions[screen_mode];