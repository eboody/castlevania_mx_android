if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

if (player_in_exit_door) {
	return;
}

/// @desc player actions & consequences
var player_was_on_ground = mx_col_on_ground();

if (player_was_on_ground) {
	player_terminal_velocity_y = 0;
}

player_is_on_solid_flat = mx_col_on_wall() || mx_col_on_floor() || mx_col_on_plat();

// fetch user input
mx_input_read();

// perform any physics calculations since the last frame
// only climb stairs when the player is on a solid surface
// and pressing UP. This is ignored while already on the
// staircase, when climbing down and when falling onto the
// stairs.
var ignore_stairs = scope.mx_settings_tweak_auto_climb ? (player_is_on_solid_flat && kDown) : (player_is_on_solid_flat && !kUp);

mx_col_step_player(ignore_stairs);

// if the player reaches terminal velocity
// start counting to deal fall damage
if (yspeed == fallspeed && 0 >= player_terminal_velocity_y) {
	player_terminal_velocity_y = y;
	
	////DEBUG
	//show_debug_message("Reached terminal velocity");
}

// if fractional horizontal movement is very small, ignore it
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

// when jumping down from stairs we can't immediately turn it off
if (drop_down_platform) {
	--drop_down_platform_timer;
	
	// optimisation: no need to check for stair hints so soon
	if (0 > drop_down_platform_timer) {
		// must clear the stair hint
		if (!mx_col_on_stair()) {
			drop_down_platform = false;
			drop_down_platform_timer = 0;
		}
	}
}

// after jumping down through a platform, we will
// immediately (next frame) reset that state so it does
// not fall through anything else
player_jump_through = false;

// player-driven actions
if (player_can_control) {
	#region AIMLOCK GUARD
	if (kAimLock) {
		// NES Hard cannot use aimlock
		if (MX_DIFFICULTY.NES == scope.mx_state_difficulty) {
			kAimLock = false;
		}
	
		// only gains aimlock after second whip upgrade
		if (!scope.mx_state_upgrade_whip2) {
			kAimLock = false;
		}
	}
	#endregion
	
	#region TURNING & WALKING
	if (kLeft || kRight) {
		// turn around with a bias towards right
		// this also allows moonwalking and we have got to have that
		if (kLeft) {
			facing = -1;
			
			if (!kRight && !kAimLock) {
				xspeed -= walk_accel;
			}
		}
	
		if (kRight) {
			facing = 1;
			
			if (!kLeft && !kAimLock) {
				xspeed += walk_accel;
			}
		}
	} else {
		// slow down due to traction
		if (mx_col_on_ground()) {
			xspeed *= walk_deccel;
		}
	}
	
	// while ducking, Simon walks slower
	if (ducking) {
		walkspeed *= duck_factor;
	}
	
	// regardless of what happens, walkspeed must be limited
	if (xspeed > walkspeed) {
		xspeed = walkspeed;
	} else {
		if (xspeed < -walkspeed) {
			xspeed = -walkspeed;
		}
	}
	#endregion

	#region DUCKING
	if (kDown && !kAimLock && mx_col_on_ground()) {
		ducking = true;
	} else {
		if (ducking) {
			// stand-up if there's enough clearing
			////REVIEW this would force into crouching and it seems unecessary
			//if (!place_meeting(x, y - 3, colSolid) && !mx_col_on_staircase_left() && !mx_col_on_staircase_right()) {
			if (!place_meeting(x, y - 3, colSolid)) {
				ducking = false;
			}
		}
	}
	#endregion
		
	#region JUMP DOWN (from stairs)
	// can only be done from ducking position from a stair
	if (kJump && ducking) {
		if (!mx_col_on_wall() && mx_col_on_stair() && !mx_col_on_floor()) {
			drop_down_platform = true;
			drop_down_platform_timer = 45;
			
			// make Simon drop down faster and clear the collision
			yspeed += 2;
			
			mx_audio_play_sfx(sndSimonJump);
		}
	}
	#endregion
	
	#region JUMP DOWN (from platform)
	// can only be done from ducking position from a platform
	if (kJump && ducking) {
		// must be on a platform and not on anything else
		if (!mx_col_on_wall() && !mx_col_on_solid() && mx_col_on_plat()) {
			player_jump_through = true;
			yspeed = 1;
			
			mx_audio_play_sfx(sndSimonJump);
		}
	}
	#endregion
	
	#region JUMP
	// normal jumps can only be done from the standing position
	if (kJump && !ducking && !player_jump_through && mx_col_on_ground()) {
		player_double_jumped = false;
		yspeed = -jumpspeed;
			
		mx_audio_play_sfx(sndSimonJump);
	}
	#endregion

	#region DOUBLE-JUMP defensive power
	// double jump is a power of the StopWatch
	if (kJump && !player_jump_through && objItemSubStopWatch == scope.mx_state_subweapon) {
		// must not be on the ground and can only double jump once
		if (!mx_col_on_ground() && !player_double_jumped) {
			// must have enough hearts
			var subpower_heart_cost = mx_game_get_defence_heart_cost(scope.mx_state_subweapon);
				
			var can_subpower = scope.mx_state_hearts >= subpower_heart_cost;
				
			if (!can_subpower) {
				mx_audio_play_sfx(sndMenuReject);
				
				mx_game_show_no_hearts();
			} else {
				// pay the piper
				scope.mx_state_hearts -= subpower_heart_cost;
					
				player_double_jumped = true;
				yspeed = -jumpspeed;
				
				mx_audio_play_sfx(sndSimonJump);
			}
		}
	}
	#endregion
		
	#region WHIP ATTACK
	if (kAttack) {
		mx_rumble(0, 5, 0.8);
			
		attacking = true;
		whipping = true;
		
		// make sure whip's animation is in sync with Simon's
		whip_counter = 0;
		image_index = 0;
		image_speed = 1;
		
		// decide whip direction
		aim_dir = FORWARD;
			
		// 8-way whipping
		// NOT available on NES Hard difficulty
		if (MX_DIFFICULTY.NES > scope.mx_state_difficulty) {
			// only gains 8-way whiping after first whip upgrade
			if (scope.mx_state_upgrade_whip1) {
				// only works when standing or jumping
				if (!ducking) {
					// diagonal up
					if (kUp) {
						aim_dir = UP_DIAG;
					}
					
					// straight up
					if (kUp && !kRight && !kLeft) {
						aim_dir = UP;
					}
					
					// diagonal down
					// but only if standing on ground
					if (kDown && !player_is_on_solid_flat) {
						aim_dir = DOWN_DIAG;
					}
					
					// straight down
					// but only if standing on ground
					if (kDown && !kRight && !kLeft && !player_is_on_solid_flat) {
						aim_dir = DOWN;
					}
				}
			}
		}

		instance_create_depth(x, y, depth, objAttackWhip);
	}
	#endregion
	
	#region SUBWEAPON
	// activated the respective action
	var can_subweapon = kSubweapon;
		
	// must have a subweapon "equipped"
	can_subweapon &= 0 < scope.mx_state_subweapon;
		
	// the watch sub-weapon can never have multiples
	// so ignore if it's already active
	can_subweapon &= !instance_exists(objAttackStopWatch);
		
	if (can_subweapon) {
		// must have enough hearts
		var subweapon_heart_cost = mx_game_get_attack_heart_cost(scope.mx_state_subweapon);
			
		can_subweapon = scope.mx_state_hearts >= subweapon_heart_cost;
			
		if (!can_subweapon) {
			mx_audio_play_sfx(sndMenuReject);
				
			mx_game_show_no_hearts();
		}
			
		if (can_subweapon) {
			var spawn_subweapon = undefined;
				
			// determine which subweapon to spawn
			switch (scope.mx_state_subweapon) {
				case objItemSubDagger: spawn_subweapon = objAttackDagger; break;
				case objItemSubAxeMX: spawn_subweapon = objAttackAxe; break;
				case objItemSubHolyWaterMX: spawn_subweapon = objAttackHolyWater; break;
				case objItemSubBoomerangMX: spawn_subweapon = objAttackBoomerang; break;
				case objItemSubStopWatch: spawn_subweapon = objAttackStopWatch; break;
			}
			
			// no upgrades only allows a single one
			// double shot allows a second one
			// triple shot allows a third one
			var spawn_subweapon_max = scope.mx_state_upgrade_shot1 ? 2 : (scope.mx_state_upgrade_shot2 ? 3 : 1);
			
			// regardless of upgrades, stop watch can never be activated multiple times
			if (objAttackStopWatch == spawn_subweapon) {
				spawn_subweapon_max = 1;
			}
			
			if (spawn_subweapon_max <= instance_number(spawn_subweapon)) {
				spawn_subweapon = undefined;
			}
			
			if (undefined != spawn_subweapon) {
				// pay the piper
				scope.mx_state_hearts -= subweapon_heart_cost;
				
				// perform animation
				attacking = true;
				
				image_index = 1;
				image_speed = 2;
									
				mx_rumble(0, 5, 0.5);
					
				instance_create_depth(x, y + (ducking ? 4 : -4), depth, spawn_subweapon);
			}
		}
	}
	#endregion
	
	#region DEFENCE
	// activated the respective action
	var can_subpower = kSubpower;
	
	// NOT available on NES Hard difficulty
	can_subpower &= MX_DIFFICULTY.NES > scope.mx_state_difficulty;
		
	// must have a subweapon "equipped"
	can_subpower &= 0 < scope.mx_state_subweapon;
	
	// this sub-weapon's defensive power is activated by jumping
	can_subpower &= objItemSubStopWatch != scope.mx_state_subweapon;
	
	if (can_subpower) {
		// must have enough hearts
		var subpower_heart_cost = mx_game_get_defence_heart_cost(scope.mx_state_subweapon);
			
		can_subpower = scope.mx_state_hearts >= subpower_heart_cost;
			
		if (!can_subpower) {
			mx_audio_play_sfx(sndMenuReject);
				
			mx_game_show_no_hearts();
		}
			
		if (can_subpower) {
			var spawn_subpower = undefined;
			
			// determine which subpower to spawn
			// there is no objItemSubStopWatch
			// because that is activated by "jumping"
			switch (scope.mx_state_subweapon) {
				case objItemSubDagger: spawn_subpower = objPopupLaurel; break;
				case objItemSubAxeMX: spawn_subpower = objDefenceAxe; break; // poise
				case objItemSubHolyWaterMX: spawn_subpower = objDefenceHolyWater; break; // turn-undead
				case objItemSubBoomerangMX: spawn_subpower = objDefenceBoomerang; break; // back-step dodge
			}

			// regardless of upgrades, we can't activate a second power
			if (undefined != spawn_subpower && !instance_exists(spawn_subpower)) {
				var spawn_subpower_activate = true;

				// the objPopupLaurel is different because we
				// will only activate it if the player needs it				
				if (objPopupLaurel == spawn_subpower) {
					if (parPlayer.player_hp_max <= scope.mx_state_hp) {
						spawn_subpower_activate = false;
					} else {
						scope.mx_state_hp += 1;
					}
				}
				
				// the back-step dodge is different because
				// Simon must be standing on a solid surface
				if (objDefenceBoomerang == spawn_subpower && !(mx_col_on_wall() || mx_col_on_floor() || mx_col_on_plat())) {
					spawn_subpower_activate = false;
				}
				
				if (spawn_subpower_activate) {
					// pay the piper
					scope.mx_state_hearts -= subpower_heart_cost;
				
					mx_rumble(0, 5, 0.5);
					
					instance_create_depth(x, y, depth, spawn_subpower);
					
					// the back-step dodge requires unique behaviour
					if (objDefenceBoomerang == spawn_subpower) {
						mx_audio_play_sfx(sndSimonWalljump);
						
						// launch player upwards
						yspeed = -knockback_y;
						
						// yes, the y variable is used for xspeed
						xspeed = (0 < facing ? -1 : 1) * (2 + knockback_y);
						
						// use the correct sprite
						ducking = true;
					}
				}
			}
		}
	}
	#endregion
	
	#region AIMLOCK
	// NOT available on NES Hard difficulty
	if (MX_DIFFICULTY.NES > scope.mx_state_difficulty) {
		// only gains aimlock after second whip upgrade
		if (scope.mx_state_upgrade_whip2) {
			// only works when standing
			if (kAimLock && !ducking) {
				// prevent aimlock from interrupting jumps
				if (mx_col_on_ground()) {
					xspeed *= 0.75;
				}
			}
		}
	}
	#endregion
}

#region CONSEQUENCES OF ACTIONS / PHYSICS
player_is_on_ground = mx_col_on_ground();
player_is_on_solid_flat = mx_col_on_wall() || mx_col_on_floor() || mx_col_on_plat();
////REVIEW these are only needed for Draw and it's always partial conditions:
//player_is_on_slope = player_is_on_ground && (mx_col_on_slope());
//player_is_on_staircase = player_is_on_ground && (mx_col_on_staircase_left() || mx_col_on_staircase_right());
player_is_on_slope = mx_col_on_slope();
player_is_on_staircase = mx_col_on_staircase_left() || mx_col_on_staircase_right();

// was it a short jump?
if (kJumpRelease && 0 > yspeed) {
	yspeed *= shortjump_factor;
}

// slow down due to traction once Simon hits the ground
if (player_is_on_ground && instance_exists(objDefenceBoomerang)) {
	xspeed *= walk_deccel;
	
	// only stand-up if there's enough clearing
	if (!ducking && !place_meeting(x, y - 3, colSolid)) {
		ducking = true;
	}
}

// slow down when attacking on the ground
if (player_is_on_ground && attacking) {
	xspeed *= walk_deccel;
}

// cancel whipping downwards if we land on this frame
if (player_is_on_ground && whipping && (DOWN == aim_dir || DOWN_DIAG == aim_dir)) {
	attacking = false;
	whipping = false;
}

// reset double-jump power if we land on this frame
if (player_is_on_ground) {
	player_double_jumped = false;
}

// landing sfx (+ hard landing and fall damage)
if (player_is_on_ground && !player_was_on_ground) {
	mx_rumble(0, 5, 0.7);
	mx_audio_play_sfx(sndSimonLand);
	
	// calculate fall damage
	if (0 < player_terminal_velocity_y) {
		var terminal_velocity_distance = abs(y - player_terminal_velocity_y);
		
		////DEBUG
		//show_debug_message("terminal_velocity_distance=" + string(terminal_velocity_distance));
		
		if (0 < terminal_velocity_distance) {
			// auditory cue it was a hard fall
			mx_audio_play_sfx(sndSimonLandHard);
			
			// add small smoke when Simon lands hard
			with (instance_create_depth(x, bbox_bottom, depth, objFxSmoke)) {
				x = 1 == other.facing ? other.bbox_left : other.bbox_right;
			}
			
			// stun Simon for the hard fall
			ducking = true;
			player_stun_time = 15; // frames
			
			// see if the player will take any damage
			// always round down to help the player
			player_terminal_velocity_y = floor(terminal_velocity_distance / scope.mx_game_falldamage_fraction);
		
			if (0 < player_terminal_velocity_y) {
				////DEBUG
				//show_debug_message("take dmg=" + string(player_terminal_velocity_y));
				
				// visual damage
				hurting = true;
				hurt_time = 7;
				
				// audible damage
				mx_rumble(0, mx_time_seconds(0.75), 0.5);
				mx_audio_play_sfx(sndSimonDamage);
			
				// even invulnerable, falldamage shouldn't care for iframes
				scope.mx_state_hp -= player_terminal_velocity_y;
			
				// but never go below zero
				scope.mx_state_hp = max(0, scope.mx_state_hp);
			
				// die?
				if (0 >= scope.mx_state_hp) {
					// special dying animation
					with (instance_create_depth(x, y, depth, objPlayerSimonDying)) {
						image_xscale = other.facing;
					};
	
					instance_destroy();
				}
			}
		}
	}
	
	// since we landed now, reset for next fall
	player_terminal_velocity_y = 0;
}
#endregion

#region COLLISION MASK & FACING
// change the collision mask according to the state
// that will be processed on the next frame
if (instance_exists(objDefenceBoomerang)) {
	mask_index = sprMaskSimonSlide;
} else {
	if (ducking) {
		mask_index = sprMaskSimonDuck;
	} else {
		mask_index = sprMaskSimon;
	}
}

// use correct sprite facing
// this must be here, instead of Draw to avoid out-of-sync with whip
// but never turn around in the middle of whipping
if (!whipping) {
	image_xscale = facing;
}
#endregion

#region CAMERA LOCK
// this is here instead of a collision event because
// we need to check a few pixels inside
// we also can't have this on the objCameraLock
// because some stages have more than one so the reset
// can only be placed here.
var player_in_camera_lock = false;

with (colCameraLock) {
	if (lock_horizontal) {
		if (collision_rectangle(bbox_left - margin_h, bbox_top, bbox_right + margin_h, bbox_bottom, other, false, true)) {
			// stop camera movement on the horizontal axis
			camera_set_view_speed(view_camera, 0, -1);
			
			player_in_camera_lock = true;
		}
	} else {
		if (collision_rectangle(bbox_left, bbox_top - margin_v, bbox_right, bbox_bottom + margin_v, other, false, true)) {
			// stop camera movement on the vertical axis
			camera_set_view_speed(view_camera, -1, 0);
			
			player_in_camera_lock = true;
		}
	}
}

if (!player_in_camera_lock) {
	// unlock camera movement
	camera_set_view_speed(view_camera, -1, -1);
}
#endregion