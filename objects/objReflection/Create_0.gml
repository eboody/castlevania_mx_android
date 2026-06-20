// fallback
// 1 means reflect what's above (for vertical)
// or what's to the right (for horizontal)
mirror_direction = 0 == mirror_direction ? 1 : mirror_direction;

// reflected view will be stored here
surface_width = bbox_right - bbox_left;
surface_height = bbox_bottom - bbox_top;
surface_mirror = -1; // best-practice: do not create in Create event