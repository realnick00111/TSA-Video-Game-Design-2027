
switch(state) {
	case states.OUT:
		if (sub_image_index < imax + xmax){
			//incriment index
			sub_image_index += sub_image_index_inc
		} else {
			state = states.IN
			//goto room
			if room_exists(target_room) {
				if (player_x != undefined && instance_exists(obj_temp_player)) {
					obj_temp_player.x = player_x
					obj_temp_player.y = player_y
				}
				// level swiches are persistent, only show them in the open world
				if (instance_exists(obj_level_swich)) obj_level_swich.visible = (target_room == Open_world)
				room_goto(target_room)
			}
		}
	break 
	case states.IN:
		if (sub_image_index > 0){
			sub_image_index -= sub_image_index_inc
		} else instance_destroy()
	
	break	
	
}

