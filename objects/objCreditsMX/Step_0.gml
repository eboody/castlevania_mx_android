/// @desc scroll and skip
// fetch user input
mx_input_read();

if (0 == string_text_type) {
	string_text_colour2 = cRed;
	
	// switch to Castlevania ReVamped's credits
	if (kAccept || kPause || kCancel) {
		string_text_type = 1;
		
		// load RV's original credits text using the original function
		// which creates an instance variable called "credits_text"
		// rather than returning the string directly
		credits();
		string_text_contents = credits_text;
		
		// reset alignment for the new text
		y = room_height;
		
		// scroll text upwards like RV's original
		vspeed = -scroll_speed;
		
		// display credits with RV's original text colours
		string_text_colour1 = cRed;
		string_text_colour2 = c_white;
		
		// set RV's original line separation
		// https://www.jujuadams.com/Scribble/#/latest/fonts?id=scribble_glyph_setfontname-character-property-value-relative
		scribble_glyph_set("fntHUD", all, SCRIBBLE_GLYPH.FONT_HEIGHT, 8);
		
		// restart BGM for the same effect (but only if it's already finished)
		if (!audio_is_playing(bgmVoyager)) {
			audio_play_sound(bgmVoyager, 1, false, muted_volume);
		}
	}
} else {
	// automatically leave once the credits scroll high enough
	if (bbox_bottom < scroll_height_exit_trigger) {
		// only set it once
		if (-1 == alarm[0]) {
			// create a slow fade-out
			with (instance_create_depth(x, y, 0, objFadeOut)) {
				image_speed = 0.25;
			}
			
			alarm[0] = mx_time_seconds(2);
		}
	}
	
	// user can force end
	if (kAccept || kPause || kCancel) {
		// when forcing to leave don't fade-out
		alarm[0] = 1;
	}
}