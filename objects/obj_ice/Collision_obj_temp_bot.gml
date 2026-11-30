//bot hits ice***
if(obj_temp_bot.in_motion){
//find how bot be moved
	dx = x - obj_temp_bot.lastx
	dy = y - obj_temp_bot.lasty
	
	xx = obj_temp_bot.x + dx
	yy = obj_temp_bot.y + dy
//ice move bot
if(is_leagal(obj_temp_bot, xx, yy))	move(obj_temp_bot, xx, yy);
	// stop ice until next move
instance_destroy(obj_move_point)
		
}