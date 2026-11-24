// find the oldest one
if(instance_exists(obj_move_point)){
xx = points[0].x
yy = points[0].y
// move to it
x = xx
y = yy
// remove that one

instance_destroy(points[0]);
array_delete(points, 0, 1);   // removes 1 element starting at index 0
}