/// @desc user can skip
// fetch user input
mx_input_read();

// allow user to skip and go directly to the stage
if (kAccept || kPause) {
	alarm[0] = 1;
}