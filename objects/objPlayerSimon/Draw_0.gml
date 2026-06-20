if (mx_game_is_exit_orb_freeze()) {
	mx_gfx_draw_sprite_palette(palSimon, current_pal);
	
	return;
}

if (player_in_exit_door) {
	mx_gfx_draw_sprite_palette(palSimon, current_pal);
	
	return;
}

/// @desc switch sprite and palette

// this shouldn't make that much difference but
// make sure Simon isn't hidden behind scenery
depth = 0;

#region STATE SPRITE
if (!attacking) {
	if (player_can_control) {
		////REVIEW first one does not flicker between standing and jumping in the middle of stairs
		// but while jumping through stairs does not show jumping animation
		if (player_is_on_ground) {
		//if (player_is_on_solid_flat || player_is_on_slope || player_is_on_staircase) {
		// this one shows "jumping" after the player lands on stairs before it starts moving
		//if (player_is_on_solid_flat || player_is_on_slope || player_force_sprite_stand) {	
			if (0 == xspeed) {
				image_speed = ducking ? 0 : 1;
				sprite_index = ducking ? sDuck : sIdle;
			} else {
				image_speed = abs(xspeed / walkspeed);
				sprite_index = ducking ? sDuck : sWalk;
			}
		} else {
			image_speed = 1;
			sprite_index = player_double_jumped ? sJumpDouble : sJump;
		}
	}
} else {
	// while attacking
	if (whipping) {
		if (0 == whip_counter) {
			switch (aim_dir) {
				case FORWARD:
					if (ducking) {
						sprite_index = sWhipDuck;
					} else {
						sprite_index = player_is_on_ground ? sWhip : sWhipJump;
					}
				
					break;
					
				case UP: sprite_index = player_is_on_ground ? sWhipUp : sWhipJumpUp; break;
				case UP_DIAG: sprite_index = player_is_on_ground ? sWhipUpDiag : sWhipJumpUpDiag; break;
				case DOWN: sprite_index = sWhipDown; break;
				case DOWN_DIAG: sprite_index = sWhipDownDiag; break;
			}
		}
	} else {
		image_speed = 1;
		
		if (ducking) {
			sprite_index = sWhipDuck;
		} else {
			sprite_index = player_is_on_ground ? sWhip : sWhipJump;
		}
	}
}

if (hurting) {
	image_speed = 0;
	sprite_index = sHurt;
	
	if (player_is_on_ground) {
		image_index = ducking ? 2 : 1;
	} else {
		image_index = 0;
	}
}

if (player_petrified) {
	sprite_index = sPetrified;
}
#endregion

#region PALETTE
// when invulnerable only draw on even frames
// to appear to phase in and out
if (0 == i_frames % 2) {
	// 0 => normal
	// 1 => blue
	// 2 => green
	mx_gfx_draw_sprite_palette(palSimon, current_pal);
}

// flash when hurting
if (6 < hurt_time) {
	// alternate colour on even frames
	if (0 == hurt_time % 2) {
		mx_gfx_draw_sprite_palette(palGlobal, 7); // stone
	} else {
		mx_gfx_draw_sprite_palette(palGlobal, 8); // white
	}
}
#endregion