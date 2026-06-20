scope = global; // reduce variable lookup

// this is very specific for concealing the secret
// treasure room and this object is not supposed
// to be used elsewhere
player_near_secret = false;
player_entered_secret = false;
player_heard_music = false;
frozen_camera = false;
frozen_medusas = false;
//stored_camera_target = objCameraPlayer.camera_target;
stored_camera_target = objSpawnPlayer.player_object;
stored_audio_volume_bgm = scope.mx_settings_audio_volume_bgm;
current_audio_volume_bgm = stored_audio_volume_bgm;
current_audio_volume_bgm_counter = 0;
current_bgm = bgmStalker;
secret_bgm = bgmStage5_Secret;