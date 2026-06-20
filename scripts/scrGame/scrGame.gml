/** ---------------------------------------------------------------------------
* returns whether the player has touched the orb dropped by a boss.
*/
function mx_game_is_exit_orb_freeze() {
	var output = false;
	
	output = parPlayer.player_orb_freeze;
	
	if (output) {
		// freeze all movement
		hspeed = 0;
		vspeed = 0;
		
		// freeze all animation
		image_speed = 0;
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns whether the StopWatch's attack has been activated.
* all enemies, enemy projectiles must appear frozen.
* even environmental effects such as rain and thunders should stop.
* also pauses the current song.
* player, player projectiles and pickups are unaffected.
*/
function mx_game_is_time_stopped(process_i_frames = false, reset_animation_freeze = true) {
	var output = instance_exists(objAttackStopWatch);
	
	if (output) {
		// freeze all movement
		hspeed = 0;
		vspeed = 0;
		
		// freeze all animation
		image_speed = 0;
		
		if (process_i_frames) {
			// but still lose i_frames otherwise they can only be hit once
			// but never drop below 1 so that only the mighty Belmont whip can do it
			if (1 < i_frames) {
				--i_frames;
			}
		}
	} else {
		if (reset_animation_freeze) {
			image_speed = 1;
		}
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns whether the player has paused the game.
* everything (except animation frames) should stop but continue to draw.
*/
function mx_game_is_paused() {
	return MX_RUN_MODE.PAUSED == global.mx_state_run_mode;
};

/** ---------------------------------------------------------------------------
* returns whether the player has paused the game or the StopWatch's attack has
* been activated. Normally, enemies and their projectiles should use this one.
*/
function mx_game_is_paused_or_time_stopped(process_i_frames = false, reset_animation_freeze = true) {
	var any_pause = mx_game_is_paused() || mx_game_is_time_stopped(process_i_frames, reset_animation_freeze);
	
	if (any_pause) {
		// freeze all movement
		hspeed = 0;
		vspeed = 0;
		
		// freeze all animation
		image_speed = 0;
	}
	
	return mx_game_is_paused() || mx_game_is_time_stopped(process_i_frames, reset_animation_freeze);
};

function mx_game_get_attack_heart_cost(object_index_target) {
	var scope = global; // reduce variable lookup
	
	var output = 0;
	
	if (undefined == object_index_target) {
		return output;
	}
	
	switch (object_index_target) {
		case objItemSubDagger: output = scope.mx_game_attack_heart_cost_dagger; break;
		case objItemSubAxeMX: output = scope.mx_game_attack_heart_cost_axe; break;
		case objItemSubHolyWaterMX: output = scope.mx_game_attack_heart_cost_holywater; break;
		case objItemSubBoomerangMX: output = scope.mx_game_attack_heart_cost_boomerang; break;
		case objItemSubStopWatch: output = scope.mx_game_attack_heart_cost_stopwatch; break;
	}
	
	return output;
};

function mx_game_get_defence_heart_cost(object_index_target) {
	var scope = global; // reduce variable lookup
	
	var output = 0;
	
	if (undefined == object_index_target) {
		return output;
	}
	
	switch (object_index_target) {
		case objItemSubDagger: output = scope.mx_game_defence_heart_cost_dagger; break;
		case objItemSubAxeMX: output = scope.mx_game_defence_heart_cost_axe; break;
		case objItemSubHolyWaterMX: output = scope.mx_game_defence_heart_cost_holywater; break;
		case objItemSubBoomerangMX: output = scope.mx_game_defence_heart_cost_boomerang; break;
		case objItemSubStopWatch: output = scope.mx_game_defence_heart_cost_stopwatch; break;
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* creates damage numbers on screen (if tweak is enabled).
*/
function mx_game_show_damage(dmg_taken) {
	if (global.mx_settings_tweak_show_damage_numbers) {
		// this has to become an object property because
		// with() below cannot access local variables
		mx_game_show_damage_dmg_taken = dmg_taken;
		
		with (instance_create_depth(x, y, 0, objPopupDamage)) {
			dmg_value = other.mx_game_show_damage_dmg_taken;
		}
	}
};

/** ---------------------------------------------------------------------------
* creates critical alert on screen (if tweak is enabled).
*/
function mx_game_show_critical() {
	if (global.mx_settings_tweak_show_damage_numbers) {
		instance_create_depth(x, y, 0, objPopupCritical);
	}
};

/** ---------------------------------------------------------------------------
* creates not enough hearts message on screen (if tweak is enabled).
*/
function mx_game_show_no_hearts() {
	if (global.mx_settings_tweak_show_hearts_warning) {
		instance_create_depth(x, y, 0, objPopupNoHearts);
	}
};

function mx_game_state_reset() {
	var scope = global; // reduce variable lookup
	
	////DEBUG
	//show_debug_message("mx_game_state_reset() mx_state_slot=" + string(0));
	
	// clear the gameplay values that constantly change during gameplay
	scope.mx_state_slot = 0;
	scope.mx_state_hp = scope.mx_game_hp_start;
	scope.mx_state_hearts = 0;
	scope.mx_state_run_mode = MX_RUN_MODE.STOPPED;
	scope.mx_state_goto = rmStage0_Garden;
	scope.mx_state_boss_hp = 0;
	scope.mx_state_boss_hp_max = 0;
	scope.mx_state_boss_name = "";
	
	// clear the data that will be read from/stored into savefile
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
	
	// clear the current slot (memory) data
	scope.mx_slot = mx_default_slot();
};

function mx_game_state_start(slot, name, difficulty) {
	var scope = global; // reduce variable lookup
	
	mx_game_state_reset();
	
	scope.mx_state_started = true;
	scope.mx_state_slot = slot;
	scope.mx_state_name = name;
	scope.mx_state_difficulty = difficulty;
	
	if (MX_DIFFICULTY.EASY == difficulty) {
		scope.mx_state_hearts = 30;
	}
	
	////DEBUG
	//show_debug_message("mx_game_state_start(slot=" + string(slot));
	//show_debug_message("mx_game_state_start() mx_state_slot=" + string(scope.mx_state_slot));
};

/** ---------------------------------------------------------------------------
* returns two lines of text:
*	stage and time
*	difficulty and gold
*/
function mx_game_status_text(current_slot) {
	var output = "";
	
	// this is 0-index but there is a prologue in stage-0 so 3 means Stage 3, etc.
	output = mx_string_format_stage(current_slot.stage) + mx_string_format_time(current_slot.run_time) + "\n\n" + mx_string_format_difficulty(current_slot.name) + mx_string_format_gold(current_slot.gold);
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns the player's current map position according to its current stage.
*/
function mx_game_status_map_position(stage) {
	var output = {
		x: 0,
		y: 0,
	};
	
	var items = [
		{ x:  29, y: 111, },
		{ x:  70, y: 109, },
		{ x: 100, y: 109, },
		{ x: 123, y: 109, },
		{ x: 150, y: 106, },
		{ x: 130, y:  98, },
		{ x: 107, y:  90, },
		{ x:  80, y:  78, },
		{ x:  91, y:  67, },
		{ x: 129, y:  63, },
		{ x: 171, y: 106, },
		{ x: 223, y:  90, },
		{ x: 246, y:  94, },
		{ x: 284, y:  82, },
		{ x: 307, y:  67, },
		{ x: 284, y:  56, },
		{ x: 249, y:  40, },
		{ x: 210, y:  44, },
		{ x: 185, y:  26, },
	];
	
	// just in case
	if (stage < array_length(items)) {
		output = items[stage];
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns the boss's current map position according to the current stage.
*/
function mx_game_status_map_boss(stage) {
	var output = {
		x: 0,
		y: 0,
	};
	
	var boss_phantom_bat  = { x: 142, y: 112, }; // Phantom Bat
	var boss_queen_medusa = { x:  96, y:  81, }; // Queen Medusa
	var boss_mummy_men    = { x: 172, y:  66, }; // Mummies
	var boss_frank_igor   = { x: 288, y:  97, }; // Frankenstein's monster & Igor
	var boss_grim_reaper  = { x: 265, y:  50, }; // Grim Reaper
	var boss_dracula      = { x: 177, y:  27, }; // The Count
	
	var items = [
		boss_phantom_bat,
		boss_phantom_bat,
		boss_phantom_bat,
		boss_phantom_bat,
		boss_queen_medusa,
		boss_queen_medusa,
		boss_queen_medusa,
		boss_mummy_men,
		boss_mummy_men,
		boss_mummy_men,
		boss_frank_igor,
		boss_frank_igor,
		boss_frank_igor,
		boss_grim_reaper,
		boss_grim_reaper,
		boss_grim_reaper,
		boss_dracula,
		boss_dracula,
		boss_dracula,
	];
	
	// just in case
	if (stage < array_length(items)) {
		output = items[stage];
	}
	
	return output;
};

function mx_game_transition_room_goto(stage) {
	var output = rmStage_NULL;
	
	// which stage to spawn into after a map transition
	// only right after the boss stages need to be defined
	// remember that Shops will increment after the boss stage
	switch (stage) {
		case 4: output = rmStage4_Barracks; break;
		case 7: output = rmStage7_Ruins; break;
		// when transitioning from the Shop to the catacombs
		// display the cutscene where Simon falls through
		// this function never needs to go to rmStage10_Catacombs
		case 10: output = rmCutsceneFall; break;
		case 13: output = rmStage13_Dungeon; break;
		case 16: output = rmStage16_Bridge; break;
		case 18: output = rmStage18_Boss; break;
		
		////DEBUG while WIP show information this is where the version ends
		//case 16: output = rmWorkInProgress; break;
	}
	
	return output;
}

function mx_game_spawn_room_goto(stage) {
	var output = rmStage_NULL;
	
	// set the beginning stage for each area
	// this is called on game start and on player respawn
	// so all stages need to be defined
	switch (stage) {
		case 0:
		case 1:
		case 2:
		case 3: output = rmStage0_Garden; break;
		case 4:
		case 5:
		case 6: output = rmStage4_Barracks; break;
		case 7:
		case 8:
		case 9: output = rmStage7_Ruins; break;
		case 10:
		case 11:
		case 12: output = rmStage10_Catacombs; break;
		case 13:
		case 14:
		case 15: output = rmStage13_Dungeon; break;
		case 16:
		case 17: output = rmStage16_Bridge; break;
		case 18: output = rmStage18_Boss; break;
		
		////DEBUG while WIP show information this is where the version ends
		//case 17: output = rmWorkInProgress; break;
	}
	
	return output;
}

/** ---------------------------------------------------------------------------
* show/hide any upgrades that have been purchased by this save slot
*/
function mx_game_status_upgrade_icons_toggle(current_slot, upgrade_icons, upgrade_icons_y_offset = 500) {
	for (var icon_index = 0; icon_index < 6; ++icon_index) {
		if (
			(0 == icon_index && !current_slot.upgrade_whip1)
			|| (1 == icon_index && !current_slot.upgrade_whip2)
			|| (2 == icon_index && !current_slot.upgrade_hp1)
			|| (3 == icon_index && !current_slot.upgrade_hp2)
			|| (4 == icon_index && !current_slot.upgrade_shot1)
			|| (5 == icon_index && !current_slot.upgrade_shot2)
		) {
			continue;
		}
		
		// if we get this far, we need to show this icon
		layer_sprite_y(upgrade_icons[icon_index], layer_sprite_get_y(upgrade_icons[icon_index]) + upgrade_icons_y_offset);
	}
};

/** ---------------------------------------------------------------------------
* hides all upgrade icons. These icons must:
*	be in a layer called "upgrade_icons"
*	be called:
*		upgrade_whip1
*		upgrade_whip2
*		upgrade_hp1
*		upgrade_hp2
*		upgrade_shot1
*		upgrade_shot2
*
*		this will return a 1D array with 6 filled positions in ^ order.
*
*		alternatively, three sets of icons, where the last digit is 0, 1 or 2:
*			upgrade_whip1_slot2
*			upgrade_whip2_slot2
*			upgrade_hp1_slot2
*			upgrade_hp2_slot2
*			upgrade_shot1_slot2
*			upgrade_shot2_slot2
*
*			this will return a 2D array with 3 slots (0, 1, 2) each with 6 filled positions in ^ order.
*
*	will return an empty 1D array if either the layer or any of the icons cannot be found.
*/
function mx_game_status_upgrade_icons_get_reset(upgrade_icons_y_offset = 500) {
	var output = [];
	
	// the icons must be stored in this particular layer
	var upgrade_icons_layer = layer_get_id("upgrade_icons");
	var upgrade_icons_names = [
		"upgrade_whip1",
		"upgrade_whip2",
		"upgrade_hp1",
		"upgrade_hp2",
		"upgrade_shot1",
		"upgrade_shot2",
	];
	var upgrade_icons_suffix_format = "_slot{0}";
	var upgrade_icons_suffix_shop = "_shop";
	
	// just in case
	if (0 > upgrade_icons_layer) {
		return output;
	}
	
	// determine if we have to return all 3 slots or just a single set
	var upgrade_icon_multiple_slots = 0 > layer_sprite_get_id(upgrade_icons_layer, upgrade_icons_names[0]);
	
	if (upgrade_icon_multiple_slots) {
		var upgrade_icon_shop = 0 <= layer_sprite_get_id(upgrade_icons_layer, upgrade_icons_names[0] + upgrade_icons_suffix_shop);
		
		if (upgrade_icon_shop) {
			// shop screen
			for (var icon_index = 0; icon_index < array_length(upgrade_icons_names); ++icon_index) {
				var current_upgrade_icons_names = upgrade_icons_names[icon_index] + upgrade_icons_suffix_shop;
			
				// find the icon
				output[icon_index] = layer_sprite_get_id(upgrade_icons_layer, current_upgrade_icons_names);
			
				// reset it
				layer_sprite_y(output[icon_index], layer_sprite_get_y(output[icon_index]) - upgrade_icons_y_offset);
			}
		} else {
			// start game screen
			for (var slot_index = 0; slot_index < 3; ++slot_index) {
				var slot_name = string(upgrade_icons_suffix_format, slot_index);
				var current_slot = [];
			
				for (var icon_index = 0; icon_index < array_length(upgrade_icons_names); ++icon_index) {
					var current_upgrade_icons_names = upgrade_icons_names[icon_index] + slot_name;
			
					// find the icon
					current_slot[icon_index] = layer_sprite_get_id(upgrade_icons_layer, current_upgrade_icons_names);
			
					// reset it
					layer_sprite_y(current_slot[icon_index], layer_sprite_get_y(current_slot[icon_index]) - upgrade_icons_y_offset);
				}
			
				output[slot_index] = current_slot;
			}
		}
	} else {
		// status screen
		for (var icon_index = 0; icon_index < array_length(upgrade_icons_names); ++icon_index) {
			var current_upgrade_icons_names = upgrade_icons_names[icon_index];
			
			// find the icon
			output[icon_index] = layer_sprite_get_id(upgrade_icons_layer, current_upgrade_icons_names);
			
			// reset it
			layer_sprite_y(output[icon_index], layer_sprite_get_y(output[icon_index]) - upgrade_icons_y_offset);
		}
	}
	
	return output;
};
	
/** ---------------------------------------------------------------------------
* returns either:
*	the frame index of the given object (-1 if not found)
*	array of objects for the given frame indices ([] if none are found)
*		{
*			frame: 0, // corresponding initial frame in sprCodexEntries
*			target: parPlayer,
*			name: "Simon Belmont",
*			desc: "Lorem...",
*		},
*/
function mx_game_codex_map(object = noone, indices = []) {
	var output = undefined;
	
	var codex_entries = [
		{ frame:  0, target: parPlayer             , name: "Simon Belmont"             , desc: "Count Dracula returned to the world once again. Simon Belmont of the Belmont clan took up his whip, containing mysterious powers, that has been passed down through his family.\n\nHe set off alone to Dracula’s castle...", },
		{ frame:  2, target: objFoeBat             , name: "Vampire bat"               , desc: "HP: 1\nSmall flying mammal that attacks at timed intervals or by lunging from a set position.",                                                                                                                              },
		{ frame:  4, target: objFoeZombie          , name: "Zombie"                    , desc: "HP: 3\nScores of undead beings rise from their graves in search of brains.",                                                                                                                                                 },
		{ frame:  6, target: objFoeBlackLeopard    , name: "Black leopard"             , desc: "HP: 3\nLarge tawny black-spotted cats that can run fast and jump high overhead.",                                                                                                                                            },
		{ frame:  8, target: objFoeFishman         , name: "Fish man"                  , desc: "HP: 4\nMutated fish creature that jumps up from the watery depths and spits fireballs.",                                                                                                                                     },
		{ frame: 10, target: objBossPhantomBatMX   , name: "Phantom Bat (BOSS)"        , desc: "HP: 75 / 35\nMutated bat that flies overhead and quickly lunges toward you after hovering in place; it will on occasion spit out a fireball.\nAs a minor enemy, the similarly operating phantom bat can now spit fireballs.",},
		{ frame: 12, target: objFoeMedusaFlythrough, name: "Medusa"                    , desc: "HP: 1\nSnake creatures spawned from Medusa that wavily attack at timed intervals.",                                                                                                                                          },
		{ frame: 14, target: objFoeRaven           , name: "Raven"                     , desc: "HP: 1\nLarge black birds that nest on castle structures and attack on sight.",                                                                                                                                               },
		{ frame: 16, target: objBossQueenMedusa    , name: "Queen Medusa (BOSS)"       , desc: "HP: 125\nThe head of an eternally-suffering snake woman that hovers about the battle area while dropping onto the ground small snakes, directly from its hair.",                                                             },
		{ frame: 18, target: objFoeKnightDark      , name: "Black knight"              , desc: "HP: 16\nTough armored foe that marches along platforms, patrolling the area.",                                                                                                                                               },
		{ frame: 20, target: objFoeSkeleton        , name: "White skeleton"            , desc: "HP: 8\nUndead bony adversaries that jump in erratic patterns while throwing bones in arcs.",                                                                                                                                 },
		{ frame: 22, target: objFoeSkeletonBlood   , name: "Red skeleton"              , desc: "HP: ??\nInvincible blood-soaked skeletons that can pull themselves back together when slain.",                                                                                                                               },
		{ frame: 24, target: objFoeEagle           , name: "Eagle"                     , desc: "HP: 1\nLarge birds of prey whose sole job is to transport hunchbacks to a drop location.",                                                                                                                                   },
		{ frame: 26, target: objFoeHunchback       , name: "Hunchback"                 , desc: "HP: 3\nHump-backed freaks of nature that pounce on foes with repeated jumps.",                                                                                                                                               },
		{ frame: 28, target: objFoeDragonSkull     , name: "Dragon skull"              , desc: "HP: 24\nSkulls of dragons stacked on top of each other to spit fireballs in opposing directions.",                                                                                                                           },
		{ frame: 30, target: objFoeKnightAxe       , name: "Axe-man"                   , desc: "HP: 60\nHeavily armored knights that can throw boomerang-like axes high and low.",                                                                                                                                           },
		{ frame: 32, target: objFoeGhost           , name: "Ghost"                     , desc: "HP: 12\nApparitions that suddenly appear and endlessly stalk the living.",                                                                                                                                                   },
		{ frame: 34, target: objFoeSkeledragon     , name: "Skele-dragon"              , desc: "HP: 40\nRipped-out dragon spines that are grown into walls. They wave around and spit fireballs.",                                                                                                                           },
		{ frame: 36, target: objBossFrank          , name: "Frankenstein & Igor (BOSS)", desc: "HP: 300\nFrankenstein, the reanimated zombie, stays grounded and attempts to corner you while Igor jumps erratically through the air, accurately spitting fireballs.",                                                       },
		{ frame: 38, target: objBossMummyMX        , name: "Mummy man (BOSS)"          , desc: "HP: 100 x2\nEmbalmed and wrapped bodies that team up to crowd the hero and release from their respective frames shards that wave through the air.",                                                                          },
		{ frame: 40, target: objBossGrimReaper     , name: "Grim Reaper (BOSS)"        , desc: "HP: 350\nAngel of death that commands an endless stream of sickles to appear while it moves about the area in a set pattern. Take cover and wait for an opportunity to strike.",                                             },
		{ frame: 42, target: objBossDraculaMX      , name: "The Count (BOSS)"          , desc: "On Easter night, in a ruined monastery on the outskirts of town, heretics poured blood of the living onto the corpse of Count Dracula in a black mass ritual.\n\nThe Count returned to the world once again.",               },
		
		// new and Hard difficulty variant monsters which are visually different
		{ frame: 44, target: objFoeFrog            , name: "Poison toad"               , desc: "HP: 2\nThese elusive creatures will sometimes come out at night to hunt with their extended tongues. Do not underestimate their leap-frog abilities.",                                                                       },
		{ frame: 46, target: objFoeKnightGolden    , name: "Golden knight"             , desc: "HP: 18\nSpecial black knights, tasked with protecting the Count's treasure room. Their dangerous spear throw must be avoided to gain the upper hand.",                                                                       },
		{ frame: 48, target: objFoeThornweed       , name: "Thornweed"                 , desc: "HP: 1\nAlso known as Une, these plant enemies will conceal themselves in the underbrush, waiting to ambush their prey.",                                                                                                     },
		{ frame: 50, target: objFoeZombieHard      , name: "Ghoul"                     , desc: "HP: 7\nThese zombie-like monsters were once aristocrats. Their greed makes them stronger and will pursue Simon for longer than regular zombies.",                                                                            },
		{ frame: 52, target: objFoeGremlin         , name: "Gremlin"                   , desc: "HP: 7\nSometimes called ghoul rabbits, these are Hunchbacks that went feral after starving. They retain their pouncing behaviour but are more aggressive.",                                                                  },
		{ frame: 54, target: objFoeHarpy           , name: "Harpy"                     , desc: "HP: 1\nHarpies are vicious creatures that often steal food from others. They are also fond of carrying evildoers, like gremlins, and drop them on unsuspecting enemies.",                                                    },
		{ frame: 56, target: objFoeDhuron          , name: "Dhuron"                    , desc: "HP: 50\nHeadless skeleton holding its own skull whilst wielding a rapier. They were once expert swordsman, capable of fast thrusts, now cursed to protect the entrance to the inner sanctum of the keep.",                   },
		{ frame: 58, target: objFoeGargoyle        , name: "Gargoyle"                  , desc: "HP: 40\nThese devils have all sorts of names, such as Ogideram, but in all folk tales one thing is sure: beware the gargoyle's fireballs, they may be slow but they will spell your doom.",                                  },
	];
	
	// given an object, we'll return the frame index, otherwise -1
	if (noone != object) {
		output = -1;
		
		for	(var i = 0, iend = array_length(codex_entries); i < iend; ++i) {
			if (object == codex_entries[i].target) {
				output = codex_entries[i].frame;
				
				// we found it, no point checking the rest
				break;
			}
		}
	} else {
		// given an array of indices, return a collection of all objects that match, otherwise empty
		output = [];
		
		for (var i = 0, iend = array_length(indices); i < iend; ++i) {
			var current_index = indices[i];
			
			for (var j = 0, jend = array_length(codex_entries); j < jend; ++j) {
				if (current_index == codex_entries[j].frame) {
					array_push(output, codex_entries[j]);
					
					break;
				}
			}
		}
	}
	
	return output;
};

function mx_game_codex_bestiary_append(object = noone) {
	var scope = global; // reduce variable lookup
	
	// just in case
	if (noone == object) {
		return;
	}
	
	// if it's a real monster (and not an enemy projectile) this will retrieve it
	var potential_bestiary_index = mx_game_codex_map(object);
	
	// if not, check whose projectile / variant it belongs to
	if (0 > potential_bestiary_index) {
		switch (object) {
			case objFoeFishmanProjectile: potential_bestiary_index = mx_game_codex_map(objFoeFishman); break;
			case objBossPhantomBatProjectile: potential_bestiary_index = mx_game_codex_map(objBossPhantomBatMX); break;
			case objBossQueenMedusaProjectile: potential_bestiary_index = mx_game_codex_map(objBossQueenMedusa); break;
			case objBossQueenMedusaSnake: potential_bestiary_index = mx_game_codex_map(objBossQueenMedusa); break;
			case objBossQueenMedusaGaze: potential_bestiary_index = mx_game_codex_map(objBossQueenMedusa); break;
			case objFoeDragonSkullProjectile: potential_bestiary_index = mx_game_codex_map(objFoeDragonSkull); break;
			case objFoeDragonSkullFlame: potential_bestiary_index = mx_game_codex_map(objFoeDragonSkull); break;
			case objFoeBatFlythrough: potential_bestiary_index = mx_game_codex_map(objFoeBat); break;
			case objFoeKnightGoldenSpear: potential_bestiary_index = mx_game_codex_map(objFoeKnightGolden); break;
			case objFoeSkeletonProjectile: potential_bestiary_index = mx_game_codex_map(objFoeSkeleton); break;
			case objBossMummyMelt: potential_bestiary_index = mx_game_codex_map(objBossMummyMX); break;
			case objBossMummyProjectile: potential_bestiary_index = mx_game_codex_map(objBossMummyMX); break;
			case objFoeSkeledragonProjectile: potential_bestiary_index = mx_game_codex_map(objFoeSkeledragon); break;
			case objFoeSkeledragonSpine: potential_bestiary_index = mx_game_codex_map(objFoeSkeledragon); break;
			case objBossFrankDebris: potential_bestiary_index = mx_game_codex_map(objBossFrank); break;
			case objBossFrankFlame: potential_bestiary_index = mx_game_codex_map(objBossFrank); break;
			case objBossFrankProjectile: potential_bestiary_index = mx_game_codex_map(objBossFrank); break;
			case objBossFrankShockwave: potential_bestiary_index = mx_game_codex_map(objBossFrank); break;
			case objBossFrankIgor: potential_bestiary_index = mx_game_codex_map(objBossFrank); break;
			case objFoeKnightAxeProjectile: potential_bestiary_index = mx_game_codex_map(objFoeKnightAxe); break;
			case objFoeKnightAxeProjectileArc: potential_bestiary_index = mx_game_codex_map(objFoeKnightAxe); break;
			case objBossGrimReaperProjectile: potential_bestiary_index = mx_game_codex_map(objBossGrimReaper); break;
			case objBossGrimReaperScythe: potential_bestiary_index = mx_game_codex_map(objBossGrimReaper); break;
			case objFoePhantomBat: potential_bestiary_index = mx_game_codex_map(objBossPhantomBatMX); break;
			case objFoePhantomBatProjectile: potential_bestiary_index = mx_game_codex_map(objBossPhantomBatMX); break;
			case objFoeGargoyleProjectile: potential_bestiary_index = mx_game_codex_map(objFoeGargoyle); break;
			case objBossDraculaMXProjectile: potential_bestiary_index = mx_game_codex_map(objBossDraculaMX); break;
			case objBossDraculaCurse: potential_bestiary_index = mx_game_codex_map(objBossDraculaMX); break;
			case objBossDraculaCurseProjectile: potential_bestiary_index = mx_game_codex_map(objBossDraculaMX); break;
			case objBossDraculaCurseShockwave: potential_bestiary_index = mx_game_codex_map(objBossDraculaMX); break;
			case objBossDraculaCurseFlame: potential_bestiary_index = mx_game_codex_map(objBossDraculaMX); break;
		}
	}
	
	// if we still don't have a valid index, abort
	if (0 > potential_bestiary_index) {
		return;
	}
	
	// check if the bestiary already has it, because this array must have uniques
	for (var i = 0, iend = array_length(scope.mx_state_bestiary); i < iend; ++i) {
	    if (scope.mx_state_bestiary[i] == potential_bestiary_index) {
			return;
		}
	}
	
	// if we get this far it's new so let's add it
	array_push(scope.mx_state_bestiary, potential_bestiary_index);
};