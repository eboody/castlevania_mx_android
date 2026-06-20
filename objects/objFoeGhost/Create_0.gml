// because this will only have two behaviours
// there's no need for AI think nodes

event_inherited();

spawn_gibs = objGibsBloodEcto;
foe_goes_oob = true;
hp = 12;

mx_col_init();

is_waiting = true;
eyesight = 128;
move_maxspeed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 0.75 : 1.5;
move_speed = 0.05;
move_duration = mx_time_seconds(1.5);
move_timer = 0;
wait_duration = mx_time_seconds(1);