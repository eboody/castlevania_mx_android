scope = global; // reduce variable lookup

event_inherited();

// animation will be manually kept in lock-step with Simon
image_speed = 0;

// align sprites to the player
// we can do this here, instead of draw because
// the player cannot turn around while whipping
image_xscale = parPlayer.image_xscale;

// player can't switch to/from ducking while whipping
// so we only need to check this once, instead of every frame
player_is_ducking = parPlayer.ducking;

// sprites depend on Simon's aim and whip type
// again, these can't change until the next attack
switch (parPlayer.aim_dir) {
	case parPlayer.FORWARD: sprite_index = scope.mx_state_upgrade_whip2 ? sprWhipVampireKiller : (scope.mx_state_upgrade_whip1 ? sprWhipMorningstarMX : sprWhipLeather); break;
	case parPlayer.UP: sprite_index = scope.mx_state_upgrade_whip2 ? sprWhipVampireKillerUp : (scope.mx_state_upgrade_whip1 ? sprWhipMorningstarUpMX : sprWhipLeatherUp); break;
	case parPlayer.UP_DIAG: sprite_index = scope.mx_state_upgrade_whip2 ? sprWhipVampireKillerUpDiag : (scope.mx_state_upgrade_whip1 ? sprWhipMorningstarUpDiagMX : sprWhipLeatherUpDiag); break;
	case parPlayer.DOWN: sprite_index = scope.mx_state_upgrade_whip2 ? sprWhipVampireKillerDown : (scope.mx_state_upgrade_whip1 ? sprWhipMorningstarDownMX : sprWhipLeatherDown); break;
	case parPlayer.DOWN_DIAG: sprite_index = scope.mx_state_upgrade_whip2 ? sprWhipVampireKillerDownDiag : (scope.mx_state_upgrade_whip1 ? sprWhipMorningstarDownDiagMX : sprWhipLeatherDownDiag); break;
}

// damage depends on whip upgrade Simon has
damage = scope.mx_state_upgrade_whip2 ? scope.mx_game_whip2_damage : (scope.mx_state_upgrade_whip1 ? scope.mx_game_whip1_damage : scope.mx_game_whip0_damage);

mx_audio_play_sfx(sndWeaponWhip);