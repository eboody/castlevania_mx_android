if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

if (player_in_exit_door) {
	return;
}

/// @desc update state for new frame

// reset any changes from ducking in the previous frame
walkspeed = 1.5;

// player loses control when attacking, being hurt, being stunned or performing back-flip
player_can_control = !attacking && !hurting && 0 == player_stun_time && !instance_exists(objDefenceBoomerang);

// if injured, cancel some actions
if (hurting) {
	if (0 < hurt_time) {
		--hurt_time;
	}
	
	if (0 >= hurt_time && mx_col_on_ground()) {
		instance_destroy(objAttackWhip);
		
		whipping = false;
		attacking = false;
		hurting = false;
		
		// we need to give some recovery time
		i_frames = mx_time_seconds(1);
		
		// "stun" Simon
		xspeed = 0;
	}
}

// invulnerability frames
if (0 < i_frames) {
	--i_frames;
}

// stun frames (and petrification)
if (0 < player_stun_time) {
	--player_stun_time;
	
	if (player_petrified && 0 == player_stun_time) {
		player_petrified = false;
		
		repeat (2) {
			instance_create_depth(x + irandom_range(-8, 8), y - 8, depth, objGibsDebris);
		}
		
		mx_audio_play_sfx(sndSimonWalljump);
	}
}
	
// whip must be kept in-sync with Simon
if (whipping) {
	var review_current_frame_count = (sprite_get_number(sprite_index) - 1);
	
	if (image_index >= review_current_frame_count) {
		image_index = review_current_frame_count;
		
		if (++whip_counter > whip_duration)	{
			attacking = false;
			whipping = false;
		
			instance_destroy(objAttackWhip);
		}
	}
}

// if Simon was previously dropping through stairs, make sure it stops
if (drop_down_platform) {
	if (!mx_col_on_stair()) {
		drop_down_platform = false;
	}
}