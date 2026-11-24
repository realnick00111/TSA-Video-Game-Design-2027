// take the last move 
var right = keyboard_check_pressed(ord("D"));
var left  = keyboard_check_pressed(ord("A"));
var down  = keyboard_check_pressed(ord("S"));
var up    = keyboard_check_pressed(ord("W"));

var hdir = right - left;   // -1, 0, or 1
var vdir = down - up;      // -1, 0, or 1

//from last move
if (hdir != 0 || vdir != 0) {	
	if(!instance_exists(obj_move_point)){
	    xx = x;
		yy = y;
	} else {
		xx = points[array_length(points) - 1].x
		yy = points[array_length(points) - 1].y
	}
	// which one will move
		
	
	var p = instance_create_layer(xx + (hdir * 64), yy + (vdir * 64), "Instances", obj_move_point);
	array_push(points, p);
}
// put point in next spot from last point
// there no point then make the first from the bot

// space button to move to oldest move point avalible
// remove point after going to it

// deleate key takes away newest point

 