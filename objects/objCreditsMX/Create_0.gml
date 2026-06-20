scope = global; // reduce variable lookup

scroll_height_exit_trigger = -500;
scroll_speed = 0.5; // will scroll up
string_text_type = 0; // 0 = MX static, 1 = ReVamped scrolling
string_text_colour1 = c_black;
string_text_colour2 = c_white;
string_text_contents = @"

Castlevania MX
Made by Mordenkainen
For Castlevania's 40th Anniversary


Special Thanks
Lv.4 Games    Alice.83    Eyawa
Rick N. Bruns    Mr. P    Crimson
Brian Clark    Loeder     Aerie

See readme.txt for more information";

// play the credits music but at a reduced volume
muted_volume = 0.5;

// prepare
mx_gfx_colours_fill();

// play sound at a set volume
mx_audio_play_fanfare(bgmVoyager, muted_volume);