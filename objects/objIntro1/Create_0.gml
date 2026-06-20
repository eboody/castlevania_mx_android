scope = global; // reduce variable lookup

// translated story from the japanese game manual
// https://www.onemillionpower.com/akumajo-dracula-castlevania/
string_text_contents = @"Transylvania 1691 A.D.

There is a legend that says once every 100 years, when Christ’s power is at its weakest, Castle Dracula will be resurrected from the prayers of the wicked-hearted.

At this time, evil magic grows stronger. Dracula was brought back to this world once in the past, but was stopped by Christoper Belmont. He returned Dracula to his slumber in the Transylvanian countryside.

On Easter night 100 years later, a grand carnival celebrating Christ’s rebirth was held. On the outskirts of town in a ruined monastery, heretics poured blood of the living onto the corpse of Count Dracula in a black mass ritual.

Suddenly black clouds covered the city, and blinding flashes of lightning struck the monastery. Count Dracula returned to the world once again.

Simon Belmont of the Belmont clan took up his whip, containing mysterious powers, that has been passed down through his family.



He set off alone to Dracula’s castle...";

// allow screen to be auto-skipped
if (scope.mx_settings_tweak_skip_intro_ending) {
	alarm[0] = 1;
} else {
	////REVIEW decide on which feels better
	alarm[0] = mx_time_seconds(45); // for vspeed = -0.3
	//alarm[0] = mx_time_seconds(50); // for vspeed = -0.025
}

// play the awesome 8-bit rendition of Super Castlevania IV intro by Loeder
alarm[1] = mx_time_seconds(8);

// scroll text upwards
vspeed = -0.3;
//vspeed = -0.25;

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);