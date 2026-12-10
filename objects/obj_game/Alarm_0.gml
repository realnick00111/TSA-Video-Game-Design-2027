// find the oldest one
if (object_exists(obj_temp_bot)) {
	with (all) {
	    if (variable_instance_exists(id, "tick")) id.tick = !id.tick;
	} 
} else {
	//ideally a warning	
}
//alarm_set(0,30)