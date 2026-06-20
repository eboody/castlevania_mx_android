event_inherited();

player_hp_max = scope.mx_state_upgrade_hp2 ? scope.mx_game_upgrade_hp2 : (scope.mx_state_upgrade_hp1 ? scope.mx_game_upgrade_hp1 : scope.mx_game_hp_start);
player_double_jumped = false;
player_jump_through = false;
player_is_on_ground = false;
player_is_on_solid_flat = false;
player_is_on_slope = false;
player_is_on_staircase = false;
player_can_control = false;
player_orb_freeze = false; // used for end of stage drama
player_terminal_velocity_y = 0; // used for calculating fall damage
player_in_exit_door = false; // used to animate Simon through doors
player_stair_mask = instance_create_depth(x, y, depth, colPlayerStair); // check if Simon is _exactly_ on top of stairs
player_stun_time = 0; // after hard falling, stun for a few frames
player_petrified = false;

////REVIEW this still does not make sprite selection correct in all situations
player_force_sprite_stand = false;

////REVIEW these variable names no longer make much sense with the new collision
drop_down_platform = false;
drop_down_platform_timer = 0;

// used for jumping in and out of water
actor_is_in_water = false;

#region SPRITES
// these will be flipped horizontally depending on facing
// movement
sIdle = sprSimonIdleR;
sDuck = sprSimonDuckR;
sWalk = sprSimonWalkR;
sJump = sprSimonJumpR;
sHurt = sprSimonDamageR;
// subpowers
sSlide = sprSimonSlideR;
sJumpDouble = sprSimonJumpDoubleR;
// whipping
sWhip = sprSimonWhipR;
sWhipDuck = sprSimonWhipDuckR;
sWhipUp = sprSimonWhipUpR;
sWhipUpDiag = sprSimonWhipUpDiagR;
sWhipDown = sprSimonWhipDownR;
sWhipDownDiag = sprSimonWhipDownDiagR;
sWhipJump = sprSimonWhipJumpR;
sWhipJumpUp = sprSimonWhipUpJumpR;
sWhipJumpUpDiag = sprSimonWhipUpDiagJumpR;
// other
sPetrified = sprSimonPetrified;
#endregion

mx_col_init();
mx_gfx_palette_init();

// gravity
yspeed_accel = 0.2;

// movement feel (constants)
// make Simon move more like the original
// less skating around and force shorter jumps
walk_accel = 0.15;
walk_deccel = 0.55;
walkspeed = 1.5;
jumpspeed = 4.5;
fallspeed = 6.5;

// these should also be constants
knockback_x = 1.2;
knockback_y = 2.75;
damage_time = mx_time_seconds(0.25);
duck_factor = 0.5;
shortjump_factor = 0.5;
whip_duration = mx_time_seconds(0.25);

// but these can change
walkspeed = 1.5;
facing = 1;
hurting = false;
hurt_time = 0;
i_frames = 0;
ducking = false;
attacking = false;
whipping = false;
whip_counter = 0;

// these will be used by both Simon and the whip so they are in sync
aim_dir = 0;

// normal direction
FORWARD = 0;

// 8-way whipping, not available on NES Hard difficulty
UP = 1;
UP_DIAG = 2;
DOWN = 3;
DOWN_DIAG = 4;