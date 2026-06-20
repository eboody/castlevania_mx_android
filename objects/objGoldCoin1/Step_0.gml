/// @desc unclip out of blocks
event_inherited();

repeat (24) {
	if (place_meeting(x, y, colWall) || place_meeting(x, y, colStairL) || place_meeting(x, y, colStairR)) {
		y += parPlayer.y >= y ? 1 : -1;
		
		visible = true;
	}
}