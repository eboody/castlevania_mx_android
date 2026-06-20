event_inherited();

// we need to do this here, instead of on create, because
// this value is always set externally
text_value = string(dmg_value);

if (4 > round(vspeed)) {
	text_colour = cYellow;
}