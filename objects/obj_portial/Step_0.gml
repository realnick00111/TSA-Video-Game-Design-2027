//portial type 0 goes to 1

if(tick){
	
	if(instance_place(x, y, obj_temp_bot)) {
		xx = pair.x
		yy = pair.y
		move(obj_temp_bot, xx, yy)
		instance_destroy(obj_move_point)
	}
	if(instance_place(x, y, obj_box)) {
		xx = pair.x
		yy = pair.y
		move(obj_box, xx, yy)
	}

	tick = false
}

