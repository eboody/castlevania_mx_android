// because this will only have two behaviours
// there's no need for AI think nodes

event_inherited();

spawn_gibs = objGibsBloodGold;
hp = 18;

mx_col_init();

// heavy boy
yspeed_accel = 0.3;
eyesight = 384;
safe_distance = 96;
aim_height = 0;
dest_x = 0;
is_throwing = false;
throw_timer = 0;
throw_duration = mx_time_seconds(0.25);
move_maxspeed = 1.5;
move_speed = 0.25;
move_timer = 0;
move_frequency = mx_time_seconds(0.3);
move_duration = mx_time_seconds(1);