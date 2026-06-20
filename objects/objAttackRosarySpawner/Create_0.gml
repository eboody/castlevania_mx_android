// we'll keep triggering this to spawn another pair
alarm[0] = 1;

// this will go on for this amount of time
alarm[1] = mx_time_seconds(3);
////DEBUG
//alarm[1] = mx_time_seconds(30);

// spawn below the edge of the screen
var viewport = mx_gfx_get_viewport();

light_shaft = sprLightShaftScatteredMask; //sprLightShaftWide;
light_shaft_x = x - 96; //128; // width of the sprite
light_shaft_y = viewport.top;
light_shaft_colour = #FFFFCC;

mx_rumble(0, mx_time_seconds(1), 0.5);
mx_audio_play_sfx(sndRosary);