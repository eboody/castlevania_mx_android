scope = global; // reduce variable lookup

mx_col_init();
mx_gfx_palette_init();

// jump up
yspeed_accel = 0.2;
yspeed = -3;

// this is just documentation
// this will allow triggers to uniquely identify instances
// because GameMaker does not have a instance_find_by_name() :roll-eyes:
//unique_id = "";

// normal pickups will disappear after some seconds
// using the "expire_seconds" variable definition
counter = 0;