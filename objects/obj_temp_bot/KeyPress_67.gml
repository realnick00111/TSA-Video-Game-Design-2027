//remove the newest point if there

if(array_length(points) != 0){
	instance_destroy(points[array_length(points) - 1]);
	array_delete(points, array_length(points)-1, 1);
}