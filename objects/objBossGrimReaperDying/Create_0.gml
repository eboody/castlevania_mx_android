event_inherited();

boss_death_knel = sndBossDie0;

foe_trails = true;
foe_trails_timer = 3; // frames, depends on foe's animation speed

// spawn trails on next frame
alarm[3] = 1;

// fade up
vspeed = -0.25;

// depends on total time to destroy()
fade_frequency = round(mx_time_seconds(4.5) / 10);
fade_timer = 0;