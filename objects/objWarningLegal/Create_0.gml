scope = global; // reduce variable lookup

konami_code_position = 0;
string_text_contents = @"This is a derivative work of the Castlevania game originally released in 1986 by Konami Industry Co., Ltd.

This fan-game is not affiliated with Konami and is provided FREE of charge, enjoy!";

// allow screen to be auto-skipped
if (scope.mx_settings_tweak_skip_warning_legal) {
	alarm[0] = 1;
} else {
	alarm[0] = mx_time_seconds(15);
}