/** ---------------------------------------------------------------------------
* play back a sound effect at the currently set volume.
*/
function mx_audio_play_sfx(sfx_index, custom_volume = undefined) {
	var set_volume = global.mx_settings_audio_volume_sfx;
	
	// play sound at a set volume
	if (undefined != custom_volume) {
		// but respect user's music volume setting if it is lower
		if (custom_volume < set_volume) {
			set_volume = custom_volume;
		}
	}
	
	// don't overlap the same sound
	audio_stop_sound(sfx_index);

	// play a sound just once
	audio_play_sound(sfx_index, 1, false, set_volume);
};

function mx_audio_play_fanfare(bgm_index, custom_volume = undefined) {
	var set_volume = global.mx_settings_audio_volume_bgm;
	
	// play sound at a set volume
	if (undefined != custom_volume) {
		// but respect user's music volume setting if it is lower
		if (custom_volume < set_volume) {
			set_volume = custom_volume;
		}
	}
	
	// don't overlap the same sound
	audio_stop_sound(bgm_index);
	
	////REVIEW we want to hear this clearly so we'll mute everything else
	//audio_pause_all();
	
	// play a music just once
	audio_play_sound(bgm_index, 1, false, set_volume);
};

/** ---------------------------------------------------------------------------
* play back a song at the currently set volume.
* will not play if the death fanfare is playing.
*/
function mx_audio_play_bgm(bgm_index) {
	var scope = global; // reduce variable lookup
	
	var set_volume = scope.mx_settings_audio_volume_bgm;
	
	// make sure the requested song is not yet playing
	// also don't don't overlap with death fanfare
	if (!audio_is_playing(bgm_index) && !audio_is_playing(bgmFanfarePlayerMiss)) {
		////REVIEW stop all?
		audio_stop_all();
		
		// loop the music
		audio_play_sound(bgm_index, 1, true, set_volume);
		
		// store in case the stopwatch is activated
		scope.mx_state_bgm_playing = bgm_index;
	}
};

/** ---------------------------------------------------------------------------
* play back a song at the defined set volume. This is only used from secret
* switcher and will not play if the death fanfare is playing.
*/
function mx_audio_play_bgm_fade(bgm_index, custom_volume = undefined) {
	var scope = global; // reduce variable lookup
	
	var set_volume = scope.mx_settings_audio_volume_bgm;
	
	// play sound at a set volume
	if (undefined != custom_volume) {
		// but respect user's music volume setting if it is lower
		if (custom_volume < set_volume) {
			set_volume = custom_volume;
		}
	}
	
	// make sure the requested song is not yet playing
	// also don't don't overlap with death fanfare
	if (!audio_is_playing(bgm_index) && !audio_is_playing(bgmFanfarePlayerMiss)) {
		// REVIEW stop all?
		audio_stop_all();
		
		// loop the music
		audio_play_sound(bgm_index, 1, true, set_volume);
		
		// store in case the stopwatch is activated
		scope.mx_state_bgm_playing = bgm_index;
	}
};

/** ---------------------------------------------------------------------------
* pause play back of the current a song at the currently set volume.
* during gameplay, this call will be made when the stopwatch is activated.
*/
function mx_audio_bgm_pause() {
	var scope = global; // reduce variable lookup
	
	if (noone != scope.mx_state_bgm_playing) {
		audio_pause_sound(scope.mx_state_bgm_playing);
	}
};

/** ---------------------------------------------------------------------------
* continuing play back of the current a song at the currently set volume.
* during gameplay, this call will be made when the stopwatch is over.
*/
function mx_audio_bgm_resume() {
	var scope = global; // reduce variable lookup
	
	if (noone != scope.mx_state_bgm_playing) {
		audio_resume_sound(scope.mx_state_bgm_playing);
	}
};

function mx_audio_reset_default_settings() {
	var scope = global; // reduce variable lookup
	
	scope.mx_settings_audio_volume_bgm = 0.8;
	scope.mx_settings_audio_volume_sfx = 0.8;
};