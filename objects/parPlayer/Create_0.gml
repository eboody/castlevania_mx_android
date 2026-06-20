scope = global; // reduce variable lookup

// these need to be here in certain situations
// where the player itself is not available, usually after dying
facing = 1; // player dying on the exact Creation of a spawning foe
player_orb_freeze = false; // used for end of stage drama
player_in_exit_door = false; // used for exit stage doors
current_pal = 0; // some subweapons will change Simon's appearance
ducking = false; // for colTrigger
attacking = false; // player dying while attacking with the whip
actor_is_in_water = false; // needed for dying in water hazard

// this base class allows for other player characters besides Simon
// like in Castlevania III