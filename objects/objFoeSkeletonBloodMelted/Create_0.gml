// will go through three states of animation
melting = true;
melting_sprite = sprFoeSkeletonBloodMelt;
melting_animation_speed = round(mx_time_seconds(0.15));
melting_last_frame = 11;

waiting = false;
waiting_sprite = sprFoeSkeletonBloodPuddle;
waiting_animation_speed = round(mx_time_seconds(0.1));
waiting_duration = mx_time_seconds(2); // will loop for this time

raising = false;
raising_sprite = sprFoeSkeletonBloodMelt; // this will be manually reversed
raising_animation_speed = round(mx_time_seconds(0.35));
raising_last_frame = 11;

// animation will be manually controlled
image_speed = 0;
image_index = 0;

turn_animation = 0;