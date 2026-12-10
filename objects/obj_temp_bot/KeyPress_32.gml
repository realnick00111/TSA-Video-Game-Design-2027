if(tick){
	if(!instance_exists(obj_move_point)) return;
	
	show_debug_message(array_length(points))
	//to fix ice movment
	in_motion = true
	var point = points[0]
	
	xx = point.x
	yy = point.y
	//where hes moving from
	lastx = x
	lasty = y

	// move to it
	x = xx
	y = yy

	// remove that one
	instance_destroy(points[0]);
	array_delete(points, 0, 1); // removes 1 element starting at index 0
	
	
	//show_debug_log(true)
	tick = false;
}


