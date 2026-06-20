event_inherited();

// double damage to bosses on easy (regular not critical)
// like in the Famicom 1993 re-release's Easy Mode
deal_double_damage_easy = MX_DIFFICULTY.EASY == scope.mx_state_difficulty;