if(!already_compleated){
	already_compleated = true
	// plays the reset room when goint to such that room 1 never saves 
	sprite_index = sp_level_swich_done
	
	//player shant go with 
	
	obj_temp_player.visible = false
	obj_temp_player.move_speed = 0
	
	obj_level_swich.visible = false
	//go ot the room
	room_goto(targetRoom)
	
}