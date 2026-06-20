scope = global; // reduce variable lookup

// this must match the boomerang's animation frames
image_speed = 0;

// the stipple pattern will follow the sprite's animation
anim_frame = 0;

// this will draw the trail with a stipple pattern
// this could probably be baked into the sprite animation
// but it's a nice example from RV of using surfaces for VFX
surface_stipple = -1; // best-practice: do not create in Create event