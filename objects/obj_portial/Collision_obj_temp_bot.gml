
if(obj_portial.is_mooving){
	xx = pair.x
	yy = pair.y
	
	obj_portial.is_mooving = false
	move(obj_temp_bot, xx, yy)
	instance_destroy(obj_move_point)
}
