// find the oldest one
if(instance_exists(obj_move_point)){
//to fix ice movment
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
}
obj_portial.is_mooving = true

obj_spike.spiky = !obj_spike.spiky