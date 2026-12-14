function transition_to(room_tar){
	
	var _inst = instance_create_layer(x,y, "Instances", o_transition)
	o_transition.target_room = room_tar
	//room_goto(room_tar)

}