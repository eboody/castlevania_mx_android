// 0 => earthquake
// 1 => earthquake + explosions + shake
// 2 => earthquake + explosions + shake + animation
// 3 => smoke
collapse_stage = 0;
delay_stage0 = mx_time_seconds(1);
delay_stage1 = delay_stage0 + mx_time_seconds(2);
delay_stage2 = delay_stage1 + mx_time_seconds(2);
explosion_period = 15;
shake_counter = 0;

layer_enable_fx("earthquake", false);

// wait for it...
image_speed = 0;

// delay start the earthquake
alarm[0] = delay_stage0;

// delay start the explosions
alarm[1] = delay_stage1;

// delay start the animation
alarm[2] = delay_stage2;

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);