if keyboard_check_pressed(ord("H")) {
	if !instance_exists(o_transition) {
		var _inst = instance_create_layer(x,y, "Instances", o_transition)
	}
}