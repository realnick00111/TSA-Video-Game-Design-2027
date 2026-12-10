//where the move is coming from 
bx = obj_temp_bot.lastx
by = obj_temp_bot.lasty
//where the box will go

movex = x - bx 
movey = y - by
xx = x + movex
yy = y + movey
// is that alowed
if(is_leagal(obj_box, xx, yy)) {
	move(id, xx, yy)
} else {
	move(obj_temp_bot, bx, by)
}

	
	
in_motion = true
obj_temp_bot.in_motion = false




