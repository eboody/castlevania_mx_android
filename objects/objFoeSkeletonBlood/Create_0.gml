event_inherited();

// make the instances act out-of-sync
turn_instance = irandom_range(round(mx_time_seconds(0.3)), mx_time_seconds(1));
turn_counter = 0;

mx_col_init();

yspeed_accel = 0.2;