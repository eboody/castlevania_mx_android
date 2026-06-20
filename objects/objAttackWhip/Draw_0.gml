/// @desc draw in-sync with Simon
// even though most of this is not draw operations
// we use the draw call to make absolutely sure they
// are kept visually in lock-step on every frame
// keep the whip's animation in lock-step with Simon's
image_index = parPlayer.image_index;

// align the whip's sprite to Simon's position
// this is especially important for jumps
x = parPlayer.x;
y = parPlayer.y;

if (player_is_ducking) {
	y += 8;
}

draw_self();