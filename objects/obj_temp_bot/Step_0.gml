// portials destroy all the move points, so empty the list too
// (points[0] would be a point that is gone, and reading its x crashes)
if (!instance_exists(obj_move_point)) points = [];

// take the last move 
var right = keyboard_check_pressed(ord("D"));
var left  = keyboard_check_pressed(ord("A"));
var down  = keyboard_check_pressed(ord("S"));
var up    = keyboard_check_pressed(ord("W"));

var hdir = right - left;   // -1, 0, or 1
var vdir = down - up;      // -1, 0, or 1

//from last move
if ( (abs(hdir)!=abs(vdir) )&& (hdir != 0 || vdir != 0)) {	
	//where do we creat next dot from
	if(!instance_exists(obj_move_point)){
		xx = x;
		yy = y;
	} else {
		xx = points[array_length(points) - 1].x
		yy = points[array_length(points) - 1].y
	}
	//where next dot ends up
	xxx = xx + (hdir * 64)
	yyy = yy + (vdir * 64)
	//can we put dot there
	if(!instance_exists(obj_move_point)){
		if (is_leagal(obj_temp_bot, xxx, yyy)) {
			var p = instance_create_layer(xxx, yyy, "Instances", obj_move_point);
			array_push(points, p);
		}
	} else if (is_leagal(obj_move_point, xxx, yyy)) {
		var p = instance_create_layer(xxx, yyy, "Instances", obj_move_point);
		array_push(points, p);
	}		
}
if(tick){
	if(!instance_exists(obj_move_point)) {
		tick = false;
		return;
	}
	in_motion = true
	
	xx = points[0].x
	yy = points[0].y
	//where hes moving from
	lastx = x
	lasty = y

	// move to it
	x = xx
	y = yy

	// remove that one
	instance_destroy(points[0]);
	array_delete(points, 0, 1); // removes 1 element starting at index 0
	tick = false;
}
