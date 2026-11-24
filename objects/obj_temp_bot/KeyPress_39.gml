/// @description Insert description here
// You can write your code in this editor


if(!instance_exists(obj_move_point)){
	var p = instance_create_layer(x + 64, y, "Instances", obj_move_point);
	array_push(points, p);   // right
} else {
	//find the oldest one	//
	xx = points[array_length(points) - 1].x
	var p = instance_create_layer(xx + 64, y, "Instances", obj_move_point);
	array_push(points, p); 
//}
}

