function mx_string_format_stage(stage_number) {
	var output = "";
	var format = "Stage-{0}  ";
	
	if (10 > stage_number) {
		output = "0" + string(stage_number);
	} else {
		output = string(stage_number);
	}
	
	output = string(format, output);
	
	return output;
};

function mx_string_format_difficulty(difficulty_name) {
	var output = difficulty_name;
	
	while (8 > string_length(output)) {
		output = " " + output;
	}
	
	output += "  ";
	
	return output;
};

function mx_string_format_time(run_time_seconds, format = "T: {0}") {
	var output = "";
	
	if (36000 <= run_time_seconds) {
		output = string(format, "turtle");
	} else {
		// break into xH yM zS
		var run_time_seconds_remaining = run_time_seconds % 60;
		var run_time_minutes = (run_time_seconds - run_time_seconds_remaining) / 60;
		var run_time_minutes_remaining = run_time_minutes % 60;
		var run_time_hours = (run_time_minutes - run_time_minutes_remaining) / 60;
		var format_time_long = "{0}:{1}:{2}";
		var format_time_short = "{0}:{1}";
		var string_seconds = "";
		var string_minutes = "";
		var string_hours = "";
		
		if (10 > run_time_seconds_remaining) {
			string_seconds = "0" + string(run_time_seconds_remaining);
		} else {
			string_seconds = string(run_time_seconds_remaining);
		}
		
		if (10 > run_time_minutes_remaining) {
			string_minutes = "0" + string(run_time_minutes_remaining);
		} else {
			string_minutes = string(run_time_minutes_remaining);
		}
		
		// we never show more than 9 hours
		if (0 < run_time_hours) {
			string_hours = string(format_time_long, run_time_hours, string_minutes, string_seconds);
		} else {
			string_hours = string(format_time_short, string_minutes, string_seconds);
		}
		
		output = string(format, string_hours);
	}
	
	return output;
};

function mx_string_format_gold(gold_value, format = "G: {0}") {
	var output = "";
	var string_gold = "";
	
	if (10000 <= gold_value) {
		string_gold = "scrooge";
	} else {
		// splitting off the thousands
		// commented because it doesn't look too good with the font
		//if (1000 <= gold_value) {
		//	var gold_value_remaining = gold_value % 1000;
		//	var gold_value_thousands = (gold_value - gold_value_remaining) / 1000;
		//	
		//	string_gold = string(gold_value_thousands) + " " + string(gold_value_remaining);
		//} else {
		//	string_gold = string(gold_value);
		//}
		
		string_gold = string(gold_value);
	}
	
	output = string(format, string_gold);
	
	return output;
};

// make sure it fits in a single shop dialogue box line:
// "Gold: 5858          Cost: 2000"
// "Gold: 0                Cost: 0"
// "Gold: 0               Price: 0"
function mx_string_format_gold_price(gold_value, price_value) {
	var output = "";
	var format = "\n\nGold: {0}{1}Price: {2}";
	var string_spacing = "                 "; // assuming 0 gold and 0 price
	var string_gold = 10000 <= gold_value ? "scrooge" : string(gold_value);
	var string_price = string(price_value);
	
	// adjust spacing according to current gold and price value
	string_spacing = string_delete(string_spacing, 1, string_length(string_gold) + string_length(string_price));
	
	output = string(format, string_gold, string_spacing, string_price);
	
	return output;
};

function mx_string_format_datetime(datetime_value, format = "{0}-{1}-{2} {3}:{4}:{5}") {
	var output = "";
	
	var datetime_real = real(datetime_value);
	
	// extract datetime components
	var datetime_year = date_get_year(datetime_real);
	var datetime_month = date_get_month(datetime_real);
	var datetime_day = date_get_day(datetime_real);
	var datetime_hour = date_get_hour(datetime_real);
	var datetime_minute = date_get_minute(datetime_real);
	var datetime_second = date_get_second(datetime_real);
	
	// pretty print most components with two digits
	var string_year = string(datetime_year);
	var string_month = (10 > datetime_month ? "0" : "") + string(datetime_month);
	var string_day = (10 > datetime_day ? "0" : "") + string(datetime_day);
	var string_hour = (10 > datetime_hour ? "0" : "") + string(datetime_hour);
	var string_minute = (10 > datetime_minute ? "0" : "") + string(datetime_minute);
	var string_second = (10 > datetime_second ? "0" : "") + string(datetime_second);
	
	// compose into the desired format
	output = string(format, string_year, string_month, string_day, string_hour, string_minute, string_second);
	
	return output;
};