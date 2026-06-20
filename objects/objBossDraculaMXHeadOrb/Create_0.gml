mx_col_init();

yspeed_accel = 0.2;

// flying head => rest on floor => burn up => turn to fake orb => spawn second phase
state_flying = true;
state_floor = false;
state_flame = false;
state_orb = false;
state_touched = false;

bounce_floor_times = 2;
floor_timer = mx_time_seconds(1);
orb_timer = mx_time_seconds(5);