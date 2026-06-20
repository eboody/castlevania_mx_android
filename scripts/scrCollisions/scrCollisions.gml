/** ---------------------------------------------------------------------------
* sets the basic variables to allow this entity to move; call from OnCreate()
* and override as necessary (especially yspeed_accel).
* then from OnStep() call any of: mx_col_step_player(), mx_col_step_actor() or
* mx_col_step_projectile().
*/
function mx_col_init() {
	// subpixel for more accuracy (will keep remainder from frame to frame)
	// does not seem to make a huge difference either way but I'll keep it
	// since RV had this and I'm sure there are edge cases where it matters
	subpixel_x = 0;
	subpixel_y = 0;
	x_push = 0;
	y_push = 0;
	xspeed = 0;
	yspeed = 0;
	
	// used for gravity, override on each foe accordingly
	yspeed_accel = 0;
	fallspeed = 4;
	
	// set to a sprite to use collision mask switching
	// to support multiple collision masks (movement & attack/defence)
	// BUT OBJECT'S COLLISION MASK CANNOT BE DEFINED AS "Same as Sprite"
	foe_mask_index_default = mask_index;
};

/** ---------------------------------------------------------------------------
* same as mx_col_on_ground() except does not try to see if it's exactly on top
* of floors or platforms.
*/
function mx_col_on_ground_simple() {
	if (mx_col_on_wall()) {
		return true;
	}
	
	if (mx_col_on_solid()) {
		return true;
	}
	
	if (place_meeting(x, y + 1, colFloor)) {
		return true;
	}
	
	if (place_meeting(x, y + 1, colPlat)) {
		return true;
	}
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of any surface that suports it.
*/
function mx_col_on_ground() {
	if (mx_col_on_wall()) {
		return true;
	}
	
	if (mx_col_on_solid()) {
		return true;
	}
	
	if (mx_col_on_floor()) {
		return true;
	}
	
	if (mx_col_on_plat()) {
		return true;
	}
	
	return false;
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of colWall.
*/
function mx_col_on_wall() {
	return place_meeting(x, y + 1, colWall);
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of colSolid.
* this includes: colWall, colSlope, colBossArena, objBlocks.
*/
function mx_col_on_solid() {
	return place_meeting(x, y + 1, parSolid);
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of colFloor.
* passable, but not dropthrough
*/
function mx_col_on_floor() {
	var output = false;
	
	if (place_meeting(x, y + 1, colFloor)) {
		// place_meeting is faster so let's only do this
		// if there is a general collision
		var collision_target = instance_place(x, y + 1, colFloor);
		
		// just in case
		if (noone != collision_target) {
			// we're only on a floor if we're exactly on top of it
			// new physics always check against extra pixel row below/right so no need to add + 1 to bbox_bottom
			// but when going into / from stairs the player will already be slighly below the adjacent floor
			// so let's check with a small tolerance
			output = (collision_target.bbox_top == bbox_bottom || collision_target.bbox_top == bbox_bottom - 1 || collision_target.bbox_top == bbox_bottom - 2);
			
			// if we checked with tolerance above we need to
			// realign Simon with the very top of the floor
			if (output) {
				if (collision_target.bbox_top == bbox_bottom - 2) {
					y -= 2;
				}
				
				if (collision_target.bbox_top == bbox_bottom - 1) {
					y -= 1;
				} 
			}
		}
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of colPlat.
* passable and dropthrough
*/
function mx_col_on_plat() {
	var output = false;
	
	if (place_meeting(x, y + 1, colPlat)) {
		// place_meeting is faster so let's only do this
		// if there is a general collision
		var collision_target = instance_place(x, y + 1, colPlat);
		
		// just in case
		if (noone != collision_target) {
			// we're only on a platform if we're exactly on top of it
			// new physics always check against extra pixel row below/right so no need to add + 1 to bbox_bottom
			output = collision_target.bbox_top == bbox_bottom;
		}
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of colSlope (similar to colWall).
*/
function mx_col_on_slope() {
	return place_meeting(x, y + 1, colSlope);
};

/** ---------------------------------------------------------------------------
* returns if the entity is standing on top of stairs to see if they can jump
* down from. This is only called by the player.
*/
function mx_col_on_stair() {
	////REVIEW don't let drop down adjacent floors
	// we can't do this directly otherwise we fall through other adjacent floors
	return place_meeting(x, y + 1, colStairHint); // && !mx_col_on_floor();
};

////REVIEW jump through the underside of stairs
////TODO this almost works but player stops mid-way
function mx_col_on_stair_below(only_ascending = true) {
	if (only_ascending && 0 <= yspeed) {
		return false;
	}
	
	if (place_meeting(x, y - 1, colStairR) || place_meeting(x, y - 1, colStairL)) {
		return true;
	}
	
	return false;
	
	// commented before release
	////TODO this almost works but player stops mid-way
	//// we only care about being below if we're ascending
	//if (only_ascending && 0 <= yspeed) {
	//	return false;
	//}
	//
	//if (place_meeting(x, bbox_top - 1, colStairHint)) {
	//	return true;
	//}
	//
	//if (place_meeting(bbox_left - 1, bbox_top - 1, colStairHint)) {
	//	return true;
	//}
	//
	//if (place_meeting(bbox_right + 1, bbox_top - 1, colStairHint)) {
	//	return true;
	//}
	//
	//return false;
};
	
function mx_col_on_stair_other_side() {
	if (place_meeting(x - 1, y, colStairR)) {
		return true;
	}
	
	if (place_meeting(x + 1, y, colStairL)) {
		return true;
	}
	
	return false;
};

function mx_col_on_staircase_right() {
	var output = false;
	
	if (place_meeting(x, y + 1, colStairR)) {
		// place_meeting is faster so let's only do this
		// if there is a general collision
		var collision_target = instance_place(x, y + 1, colStairR);
		
		// just in case
		if (noone != collision_target) {
			// we're only on a staircase if we're exactly on the
			// top left/right diagonal
			// so ignore if player is on the bottom-right corner
			// was player_stair_mask.bbox_bottom but this should be the same
			if (x > collision_target.x + 4 && bbox_bottom > collision_target.bbox_bottom - 4) {
				// nothing
			} else {
				// update collision mask against stairs using Simon's current position
				player_stair_mask.x = x;
				player_stair_mask.y = y;
			
				// for a stair R, diagonal bottom+left => top+right
				output = collision_line(
					collision_target.bbox_left,
					collision_target.bbox_bottom,
					collision_target.bbox_right,
					collision_target.bbox_top,
					player_stair_mask,
					true,
					false
				);
			}
			
			//// update collision mask against stairs using Simon's current position
			//player_stair_mask.x = x;
			//player_stair_mask.y = y;
			//
			//// for a stair R, diagonal bottom+left => top+right
			//output = collision_line(
			//	collision_target.bbox_left,
			//	collision_target.bbox_bottom,
			//	collision_target.bbox_right,
			//	collision_target.bbox_top,
			//	//self,
			//	player_stair_mask,
			//	true,
			//	false);
			//	
			//// check if 
			//if (output) {
			//	// was player_stair_mask.bbox_bottom but this should be the same
			//	if (x > collision_target.x + 4 && bbox_bottom > collision_target.bbox_bottom - 4) {
			//		output = false;
			//	}
			//}
		}
	}
	
	return output;
};

function mx_col_on_staircase_left() {
	var output = false;
	
	if (place_meeting(x, y + 1, colStairL)) {
		// place_meeting is faster so let's only do this
		// if there is a general collision
		var collision_target = instance_place(x, y + 1, colStairL);
		
		// just in case
		if (noone != collision_target) {
			// we're only on a staircase if we're exactly on the
			// top left/right diagonal
			// so ignore if player is on the bottom-left corner
			// was player_stair_mask.bbox_bottom but this should be the same
			if (x < collision_target.x + 12 && bbox_bottom > collision_target.bbox_bottom - 4) {
				// nothing
			} else {
				// update collision mask against stairs using Simon's current position
				player_stair_mask.x = x;
				player_stair_mask.y = y;
			
				// for a stair L, diagonal up+left => bottom+right
				output = collision_line(
					collision_target.bbox_left,
					collision_target.bbox_top,
					collision_target.bbox_right,
					collision_target.bbox_bottom,
					player_stair_mask,
					true,
					false
				);
			}
			
			//// update collision mask against stairs using Simon's current position
			//player_stair_mask.x = x;
			//player_stair_mask.y = y;
			//
			//// for a stair L, diagonal up+left => bottom+right
			//output = collision_line(
			//	collision_target.bbox_left,
			//	collision_target.bbox_top,
			//	collision_target.bbox_right,
			//	collision_target.bbox_bottom,
			//	//self,
			//	player_stair_mask,
			//	true,
			//	false);
			//
			//// check if player is on the bottom-left corner
			//if (output) {
			//	// was player_stair_mask.bbox_bottom but this should be the same
			//	if (x < collision_target.x + 12 && bbox_bottom > collision_target.bbox_bottom - 4) {
			//		output = false;
			//	}
			//}
		}
	}
	
	return output;
};

/** ---------------------------------------------------------------------------
* stops horizontal movement if the entity is next to an edge.
* used by some enemies in stages with pits or drops.
*/
function mx_col_on_ledge_stop() {
	if (0 == xspeed) {
		return;
	}
	
	if (
		(mx_col_on_ground() && !place_meeting(x + (sign(xspeed) * 9), y + 12, parSolid)) ||
		(place_meeting(x + sign(xspeed), y, parSolid) && place_meeting(x + sign(xspeed), y - 1, parSolid))
	) {
		xspeed = 0;
	}
};

/** ---------------------------------------------------------------------------
* physics step for the player.
* will assume the existence of certain player instance variables.
*/
function mx_col_step_player(ignore_stairs = true) {
	// this will be false when moving up stairs
	var can_fall = true;
	
	////REVIEW this doesn't quite do what I want it to do
	player_force_sprite_stand = false;
	
	// calculate the horizontal movement to perform on this frame
	if (0 != xspeed) {
		var potential_x = abs(xspeed);
		var move_x = floor(potential_x);
	 
		// accumulate fractional pixel movement for subsequent frames
		subpixel_x += potential_x - move_x;
	
		// once it's big enough, convert fractional to integer movement
		if (1 <= abs(subpixel_x)) {
			++move_x;
			--subpixel_x;
		}
	
		// move and collide horizontally
		// but this can also make vertical changes if the player is
		// on stairs; that's why we do horizontal movement first
		// vertical movement is done later below because it can never
		// perform any additional horizontal changes
		// on this frame we will move (e.g.: 4) pixels horizontally
		// this will in/decrement the x coordinate up to 4 times
		repeat (move_x) {
			////DEBUG
			//var debug_frame_unique = string(irandom(10));
			player_force_sprite_stand = false;
			
			// player is moving right
			if (0 < xspeed) {
				// continue moving until we hit anything solid
				if (!place_meeting(x + 1, y, colSolid) && (!place_meeting(x + 1, y, colStairR) || ignore_stairs)) {
					////DEBUG
					//show_debug_message("NOT SOLID " + debug_frame_unique);
					
					x += 1;

					// going down slopes
					if (!place_meeting(x, y + 1, colSlope) && place_meeting(x, y + 2, colSlope)) {
						////DEBUG
						//show_debug_message("DOWN SLOPE " + debug_frame_unique);
						
						y += 1;
					}
					
					// going down stairs
					if (!place_meeting(x, y + 1, colStairL) && place_meeting(x, y + 2, colStairL)) {
						////DEBUG
						//show_debug_message("DOWN STAIR L " + debug_frame_unique);
						
						y += 1;
						
						player_force_sprite_stand = true;
					}
				} else {
					////DEBUG
					//show_debug_message("SOLID " + debug_frame_unique);
					
					// going up slopes
					if (place_meeting(x + 1, y, colSlope) && !place_meeting(x + 1, y - 1, colSlope)) {
						////DEBUG
						//show_debug_message("UP SLOPE " + debug_frame_unique);
						
						// but stop on other solids
						if (!place_meeting(x + 1, y, colWall)) {
							x += 1;
						}
						
						y -= 1;
						
						// slow down
						yspeed += 0.1;
					} else {
						// going up stairs
						if (place_meeting(x + 1, y, colStairR)) {
							if (!place_meeting(x + 1, y - 1, colStairR)) {
							////REVIEW this does NOT fix the fallthrough pixel connecting two stair blocks
							//if (place_meeting(x + 1, y, colStairR) || place_meeting(x + 2, y, colStairR)) {
							//	if (!place_meeting(x + 1, y - 1, colStairR) || !place_meeting(x + 2, y - 1, colStairR)) {
								////DEBUG
								//show_debug_message("UP STAIR R " + debug_frame_unique);
							
								x += 1;
								y -= 1;
								
								can_fall = false;
						
								// commented because this prevents jumping
								// negate gravity impact below
								//yspeed = -yspeed_accel;
								
								player_force_sprite_stand = true;
							} else {
								//if (!mx_col_on_ground() && mx_col_on_staircase_right()) {
								////REVIEW this does not fix the sprite but for now this is the best since Simon never falls through (???)
								//		still need to apply this to the left side
								if (!(mx_col_on_wall() || mx_col_on_floor() || mx_col_on_plat()) && mx_col_on_staircase_right()) {
								////REVIEW this does NOT fix the fallthrough pixel connecting two stair blocks
								//if (!mx_col_on_ground() && (mx_col_on_staircase_right() || place_meeting(x + 2, y, colStairR))) {
								//if ((!mx_col_on_ground() && mx_col_on_staircase_right()) || (mx_col_on_staircase_right() && place_meeting(x + 2, y, colStairR))) {
									////DEBUG
									//show_debug_message("STOP HALF-STAIR R" + debug_frame_unique);
									//show_debug_message("STOP HALF-STAIR R x=" + string(x));
									
									y -= 1;
									
									can_fall = false;
									
									player_force_sprite_stand = true;
								} else {
									////DEBUG
									//show_debug_message("STOP NO-STAIR R" + debug_frame_unique);
									//show_debug_message("STOP NO-STAIR R x=" + string(x));
									//show_debug_message(" move_x=" + string(move_x));
									//show_debug_message(" xspeed=" + string(xspeed));
									x += 1;
								}
							}
						} else {
							////DEBUG
							//show_debug_message("STOP " + debug_frame_unique);
							//show_debug_message("STOP x=" + string(x));
							
							// nah, it's a real obstacle
							xspeed = 0;
						}
					}
				}
			}
			
			// player is moving left
			if (0 > xspeed) {
				// continue moving until we hit anything solid
				if (!place_meeting(x - 1, y, colSolid) && (!place_meeting(x - 1, y, colStairL) || ignore_stairs)) {
					x -= 1;
					
					// going down slopes
					if (!place_meeting(x, y + 1, colSlope) && place_meeting(x, y + 2, colSlope)) {
						////DEBUG
						//show_debug_message("DOWN SLOPE " + debug_frame_unique);
						
						y += 1;
					}
					
					// going down stairs
					if (!place_meeting(x, y + 1, colStairR) && place_meeting(x, y + 2, colStairR)) {
						////DEBUG
						//show_debug_message("DOWN STAIR R " + debug_frame_unique);
						
						y += 1;
						
						player_force_sprite_stand = true;
					}
				} else {
					// going up slopes
					if (place_meeting(x - 1, y, colSlope) && !place_meeting(x - 1, y - 1, colSlope)) {
						// but stop on other solids
						if (!place_meeting(x - 1, y, colWall)) {
							x -= 1;
						}
						
						y -= 1;
						
						// slow down
						yspeed += 0.1;
					} else {
						// going up stairs
						if (place_meeting(x - 1, y, colStairL)) {
							if (!place_meeting(x - 1, y - 1, colStairL)) {
								////DEBUG
								//show_debug_message("UP STAIR L " + debug_frame_unique);
							
								x -= 1;
								y -= 1;
								
								can_fall = false;
						
								// commented because this prevents jumping
								// negate gravity impact below
								//yspeed = -yspeed_accel;
								
								player_force_sprite_stand = true;
							} else {
								//if (!mx_col_on_ground() && mx_col_on_staircase_left()) {
								////REVIEW this does not fix the sprite but for now this is the best since Simon never falls through (???)
								//		still need to apply this to the left side
								if (!(mx_col_on_wall() || mx_col_on_floor() || mx_col_on_plat()) && mx_col_on_staircase_left()) {
									////DEBUG
									//show_debug_message("STOP HALF-STAIR L" + debug_frame_unique);
									
									y -= 1;
									
									can_fall = false;
									
									player_force_sprite_stand = true;
								} else {
									x -= 1;
								}
							}
						} else {
							////DEBUG
							//show_debug_message("STOP " + debug_frame_unique);
							
							// nah, it's a real obstacle
							xspeed = 0;
						}
					}
				}
			}
		}
	}
	
	////DEBUG
	//show_debug_message("BEFORE Y CALC: " + (can_fall ? "can_fall" : "CANNOT FALL"));
	
	// apply gravity
	if (yspeed < fallspeed) {
		yspeed += yspeed_accel;
	}

	// never exceed the terminal velocity
	if (yspeed > fallspeed) {
		yspeed = fallspeed;
	}
	
	// calculate the vertical movement to perform on this frame
	if (0 != yspeed) {
		var potential_y = abs(yspeed);
		var move_y = floor(potential_y);
		
		// accumulate fractional pixel movement for subsequent frames
		subpixel_y += potential_y - move_y;
		
		// once it's big enough, convert fractional to integer movement
		if (1 <= abs(subpixel_y)) {
			++move_y;
			--subpixel_y;
		}
		 
		// move and collide vertically
		// on this frame we will move (e.g.: 4) pixels vertically
		// this will in/decrement the y coordinate up to 4 times
		repeat (move_y) {
			// player is descending
			if (0 < yspeed) {
				// continue moving until we hit anything solid
				if (
					!place_meeting(x, y + 1, colSolid)
					&& !mx_col_on_floor()
					&& (!mx_col_on_plat() || player_jump_through)
				) {
					if (drop_down_platform || can_fall) {
						if (drop_down_platform || (!mx_col_on_staircase_right() && !mx_col_on_staircase_left())) {
							////DEBUG
							//show_debug_message("FALL");
						
							y += 1;
						} else {
							////DEBUG
							//show_debug_message("ON colStairR/L");
						}
					} else {
						////DEBUG
						//show_debug_message("CANNOT FALL");
					}
				} else {
					////DEBUG
					//show_debug_message("STOP");
					yspeed = 0;
				}
			}
			
			// player is ascending
			if (0 > yspeed) {
				// continue moving until we hit anything solid
				if (!place_meeting(x, y - 1, colSolid)) {
					y -= 1;
				} else {
					yspeed = 0;
				}
			}
		}
	}
};

/** ---------------------------------------------------------------------------
 * physics step for enemies, bosses, pickups, etc.
 * basically everything that is NOT the player nor a projectile.
 * pass use_stairs = true for entities that should walk on stairs,
 * or use_stairs = false for floating/jumping entities that should not.
 */
function mx_col_step_actor(use_stairs = false) {
	#region SAVE CUSTOM COLLISION MASK
	// this is needed when different sprites have different collision masks:
	// because GM only supports one collision mask we have to switch back
	var mask_index_current = mask_index;
	
	if (-1 != foe_mask_index_default && foe_mask_index_default != mask_index) {
		mask_index = foe_mask_index_default; // reset to normal collision mask
	}
	#endregion
	
	#region HORIZONTAL MOTION
	// we only apply integer motion
	// so let's retrieve the remainder
	subpixel_x += abs(xspeed) - floor(abs(xspeed));
	x_push = 0;

	// but apply an extra pixel of motion on this frame
	// if it ends up being at least one whole pixel
	if (1 <= abs(subpixel_x)) {
		x_push = 1;

		--subpixel_x;
	}

	if (0 != xspeed) {
		// try colliding with what's up ahead using look ahead per pixel
		repeat (x_push + floor(abs(xspeed))) {
			// moving right
			if (0 < xspeed) {
				// if ascending, ignore stairs
				if (!use_stairs || !mx_col_on_stair_below()) {
					// going down stairs / slopes
					if (!place_meeting(x, y + 1, parSolid) && place_meeting(x, y + 2, parSolid) && (!use_stairs || !place_meeting(x, y + 2, colPlat))) {
						y += 1;
					} else if (place_meeting(x + 1, y, parSolid) && !place_meeting(x + 1, y - 1, parSolid)) {
						// going up stairs / slopes
						x += 1;
						y -= 1;
					} else if (!place_meeting(x + 1, y, parSolid) || (use_stairs && mx_col_on_ground() && mx_col_on_stair_other_side())) {
						// pure horizontally
						x += 1;
					}
				}
			} else {
				// moving left
				// if ascending, ignore stairs
				if (!use_stairs || !mx_col_on_stair_below()) {
					// going down stairs / slopes
					if (!place_meeting(x, y + 1, parSolid) && place_meeting(x, y + 2, parSolid) && (!use_stairs || !place_meeting(x, y + 2, colPlat))) {
						y += 1;
					} else if (place_meeting(x - 1, y, parSolid) && !place_meeting(x - 1, y - 1, parSolid)) {
						// going up stairs / slopes
						x -= 1;
						y -= 1;
					} else if (!place_meeting(x - 1, y, parSolid) || (use_stairs && mx_col_on_ground() && mx_col_on_stair_other_side())) {
						// pure horizontally
						x -= 1;
					}
				}
			}
		}

		// obstacle was hit while moving left
		if (0 > xspeed) {
			if (!use_stairs || (!mx_col_on_stair_below() && !mx_col_on_stair_other_side())) {
				if (place_meeting(x - 1, y, parSolid) && place_meeting(x - 1, y - 1, parSolid)) {
					xspeed = 0;
				}
			}
		}

		// obstacle was hit while moving right
		if (0 < xspeed) {
			if (!use_stairs || (!mx_col_on_stair_below() && !mx_col_on_stair_other_side())) {
				if (place_meeting(x + 1, y, parSolid) && place_meeting(x + 1, y - 1, parSolid)) {
					xspeed = 0;
				}
			}
		}
	}
	#endregion

	#region VERTICAL MOTION
	// we only apply integer motion
	// so let's retrieve the remainder
	subpixel_y += abs(yspeed) - floor(abs(yspeed));
	y_push = 0;

	// but apply an extra pixel of motion on this frame
	// if it ends up being at least one whole pixel
	if (1 <= subpixel_y) {
		y_push = 1;

		--subpixel_y;
	}

	// when approaching collision border, see if needs to fallthrough
	repeat (2) {
		if (0 == yspeed && 0 != yspeed_accel && 2 > abs(xspeed) && !place_meeting(x, y + 1, parSolid) && (place_meeting(x - xspeed, y + 1, parSolid) || place_meeting(x + xspeed, y + 1, parSolid))) {
			++y;
		}
	}

	// apply gravity
	if (yspeed < fallspeed) {
		yspeed += yspeed_accel;
	}

	// terminal velocity
	if (yspeed > fallspeed) {
		yspeed = fallspeed;
	}

	// prevent snapping to the ground when going upwards
	// collision with platforms never happens when moving upwards
	if (0 != yspeed_accel && 0 <= round(yspeed)) {
		// foes can't jump down from stairs
		if (mx_col_on_ground()) {
			yspeed = 0;
		}
	}

	// slow down when hitting an obstacle while ascending
	// collision with platforms never happens when moving upwards
	if (0 > yspeed) {
		if (place_meeting(x, y - 1, parSolid)) {
			if (!use_stairs || !mx_col_on_stair_below()) {
				if (!use_stairs && (place_meeting(x, y - 1, colPlat) || place_meeting(x, y - 1, colFloor))) {
					// we are going upwards and we want to go through
					// any "soft ceiling" obstacle so we do nothing
					// this condition could be reversed but I'm leaving
					// as-is to be explicit
				} else {
					// slow down
					yspeed += 0.1;
				}
			}
		}
	}

	// obstacle was hit while moving
	// collision with platforms never happens when moving upwards
	if (0 != yspeed) {
		// try colliding with what's up ahead using look ahead per pixel
		repeat (y_push + floor(abs(yspeed))) {
			// descending
			if (0 < yspeed) {
				if (!mx_col_on_ground()) {
					++y;
				}
			} else {
				// ascending
				if (use_stairs) {
					if (!place_meeting(x, y - 1, parSolid) || mx_col_on_stair_below()) {
						--y;
					}
				} else {
					if (!place_meeting(x, y - 1, parSolid) && !place_meeting(x, y - 1, colPlat) && !place_meeting(x, y - 1, colFloor)) {
						--y;
					}
				}
			}
		}
	}
	#endregion
	
	#region RESTORE CUSTOM COLLISION MASK
	// here we revert back to the existing mask after motion so that
	// any collision with Simon or his attacks will work correctly
	// which means in the object's Step event, anytime we change sprite_index
	// we also need to change mask_index where appropriate
	// with:
	//	mask_index = foe_mask_index_default; // reset to normal collision mask
	if (-1 != foe_mask_index_default && foe_mask_index_default != mask_index_current) {
		mask_index = mask_index_current;
	}
	#endregion
};

/** ---------------------------------------------------------------------------
* physics step for objects that ignore all collisions with the world.
* should be used be used for projectiles, etc.
*/
function mx_col_step_projectiles() {
	// we only apply integer motion
	// so let's retrieve the remainder
	subpixel_x += abs(xspeed) - floor(abs(xspeed));
	x_push = 0;
	
	// but apply an extra pixel of motion on this frame
	// if it ends up being at least one whole pixel
	if (1 <= abs(subpixel_x)) {
		x_push = 1;
		
		--subpixel_x;
	}
	
	// just make it move, no collision checking
	if (0 != xspeed) {
		repeat (x_push + floor(abs(xspeed))) {
			x += (0 < xspeed ? 1 : -1);
		}
	}
	
	// ------------------------------------------------------------------------
	
	// we only apply integer motion
	// so let's retrieve the remainder
	subpixel_y += abs(yspeed) - floor(abs(yspeed));
	y_push = 0;
	
	// but apply an extra pixel of motion on this frame
	// if it ends up being at least one whole pixel
	if (1 <= subpixel_y) {
		y_push = 1;
		
		--subpixel_y;
	}
	
	// just make it move, no collision checking
	if (0 != yspeed) {
		repeat (y_push + floor(abs(yspeed))) {
			y += (0 < yspeed ? 1 : -1);
		}
	}
};