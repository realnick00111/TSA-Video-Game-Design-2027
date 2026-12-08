if(tick){
	fire_count -= 1
	if(fire_count == 0){
	
		instance_create_layer(x, y, "Instances", obj_fire)
		fire_count = fire_count_max
	}
	tick = false
}


