/// @desc goto shop

// because the orb's fanfare only pauses the BGM
// let's explicitly stop everything
audio_stop_all();

room_goto(rmShop);