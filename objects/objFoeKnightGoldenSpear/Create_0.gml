event_inherited();

spawn_gibs = objGibsBloodGold;
foe_goes_oob = true;

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

mx_audio_play_sfx(sndWeaponKnife);