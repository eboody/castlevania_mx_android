event_inherited();

// we need to do this here, instead of on create, because
// this value is always set externally
text_value = string(gold_value);

if (0 > gold_value) {
	text_colour = cRed;
}