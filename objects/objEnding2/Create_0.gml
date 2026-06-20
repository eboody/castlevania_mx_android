scope = global; // reduce variable lookup

image_alpha = 0;
fade_counter = 0;
item_fade_speed = 0.2;
item_fade_frames = 6;
item_fading_in = true;
item_fading_out = false;
//item_cadence = mx_time_seconds(4.5);
item_cadence = mx_time_seconds(5);
item_position = 0;
items_text_contents = [
	@"Produced by
Konami

Directed by
Trans Fishers",
	@"Screenplay by
Vram Stoker

Music by
James Banana",
	@"The Cast

Dracula
Christopher Bee",
	@"Death
Belo Lugosi

Frankenstein
Boris Karloffice",
	@"Mummy Man
Love Chaney Jr.

Medusa
Barber Sherry",
	@"Vampire Bat
Mix Schrecks

Hunch Back
Love Chaney",
	@"Fish Man
Green Stranger

Armor
Cafebar Read",
	@"Skeleton
Andre Moral

Zombie
Jone Candies",
	@"And the Hero

Simon Belmondo",
	@"You played the
Greatest Role
in this Story.",
	@"Thank you

for playing.",
];
items_text_contents_last = array_length(items_text_contents) - 1;

// allow screen to be auto-skipped
if (scope.mx_settings_tweak_skip_intro_ending) {
	alarm[0] = 1;
}

alarm[1] = item_cadence;

// stop for dramatic effect
audio_stop_all();

// play the iconic credits music
mx_audio_play_fanfare(bgmVoyager);

// prepare
mx_gfx_colours_fill();