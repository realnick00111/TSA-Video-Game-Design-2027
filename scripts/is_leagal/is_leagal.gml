function is_leagal(this, xx, yy){
	
	var there = instance_position(xx, yy, all);
	if(there == noone) return true;
	
	if(!variable_instance_exists(there, "pass_through")) return true;
	return this.pass_through >= there.pass_through;
	
}
