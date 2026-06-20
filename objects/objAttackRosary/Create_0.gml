scope = global; // reduce variable lookup

event_inherited();

// does a little damage on impact with candles, etc.
damage = 2;

// spawn on which side
spawn_side = 1;

// height to spawn at
spawn_offset = 0;

// spawn below the edge of the screen
var viewport = mx_gfx_get_viewport();

y = viewport.bottom + 64 + spawn_offset;