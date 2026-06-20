// surfaces are "volatile" and can go away on window unfocus
if (!surface_exists(surface_stipple)) {
	surface_stipple = surface_create(sprite_get_width(sprite_index), sprite_get_height(sprite_index));
}

// we don't need to clear it, with draw_clear_alpha()
// because the entire surface is always filled before this
surface_set_target(surface_stipple);

// first draw normally
draw_sprite_ext(sprite_index, image_index, sprite_get_xoffset(sprite_index), sprite_get_yoffset(sprite_index), image_xscale, image_yscale, image_angle, image_blend, image_alpha);

// now we are going to stencil the stipple pattern "on-top"
gpu_set_blendmode(bm_subtract);

// we'll need this later to restore defaults
var current_colour = draw_get_colour();

draw_set_color(c_black);

// draw the stipple, animating in turn
draw_sprite(sprSpriteShutters, floor(anim_frame / 5), sprite_get_xoffset(sprSpriteShutters), sprite_get_yoffset(sprSpriteShutters));

// reset back to defaults
draw_set_color(current_colour);
gpu_set_blendmode(bm_normal);
surface_reset_target();

// now redraw it, off-centre for best effect
draw_surface(surface_stipple, x - sprite_get_xoffset(sprite_index), y - sprite_get_yoffset(sprite_index));
