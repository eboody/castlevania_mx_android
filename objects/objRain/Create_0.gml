scope = global; // reduce variable lookup

fx_system = part_system_create();

part_system_depth(fx_system, depth);
     
fx_part = part_type_create();

// general appearance
part_type_shape(fx_part, pt_shape_line);
part_type_speed(fx_part, 5, 10, 0.1, 0);
part_type_colour2(fx_part, c_white, c_teal);
part_type_alpha2(fx_part, 1, 0.3);

// lifetime
part_type_life(fx_part, mx_time_seconds(1), mx_time_seconds(1));
part_type_size(fx_part, 0.05, 0.1, -0.02, 0);
	 
// generate rain slightly from the top-right	 
var fx_part_dir = point_direction(64, 0, 0, 216);

part_type_orientation(fx_part, fx_part_dir, fx_part_dir, 0, 0, 0);
part_type_direction(fx_part, fx_part_dir, fx_part_dir, 0, 0);

// we'll always randomise this but to prevent creating temp variables every step
fx_part_x = x;
fx_part_y = y;