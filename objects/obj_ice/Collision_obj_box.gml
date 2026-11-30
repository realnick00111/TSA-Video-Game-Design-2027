//box hits ice***
if(obj_box.in_motion){
//find how bot be moved
	dx = x - obj_box.lastx
	dy = y - obj_box.lasty
	
	xx = x + dx
	yy = y + dy
//ice move bot
if(is_leagal(obj_box, xx, yy))	move(obj_box, xx, yy);
	// stop ice until next move
		obj_box.in_motion = false
		
}

