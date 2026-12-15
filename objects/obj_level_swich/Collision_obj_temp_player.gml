// hidden swiches still follow the player into other rooms, so ignore them there
// also wait for any transition to finish, or the player gets frozen without changing room
if(!already_compleated && visible && !instance_exists(o_transition)){
	//go ot the room
	transition_to(targetRoom)
	already_compleated = true
	// plays the reset room when goint to such that room 1 never saves 
	sprite_index = sp_level_swich_done
	
	//player shant go with 
	
	obj_temp_player.visible = false
	obj_temp_player.move_speed = 0
	
	// o_transition hides the swiches when the room changes
	
	
}