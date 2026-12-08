// for example can box move into wall
function is_leagal_move(this, that){
	//check if can pasthough
	if(this.pass_through >= that.pass_through){
		//move back
		retrace_move(this)
		//special this = player case
		//special this = box case
		if(this == obj_box){
			retrace_move(obj_temp_bot)
		}
	} else { // then go
		//move(this)
	}
}
