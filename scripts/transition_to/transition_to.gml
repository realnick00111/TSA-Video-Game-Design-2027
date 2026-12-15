// fades out, goes to room_tar, then fades back in
// player_x / player_y (optional): where the player should be standing in the new room
function transition_to(room_tar, player_x = undefined, player_y = undefined){
	
	// collision events call this every frame, so only let one transition run at a time
	if (instance_exists(o_transition)) return;
	
	var _inst = instance_create_layer(x,y, "Instances", o_transition)
	_inst.target_room = room_tar
	_inst.player_x = player_x
	_inst.player_y = player_y

}
