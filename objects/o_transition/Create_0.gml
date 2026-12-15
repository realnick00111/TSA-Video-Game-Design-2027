enum states {
	OUT,
	IN
}
state = states.OUT


spr = s_trans_sq
sprw = sprite_get_width(spr)
sprh = sprite_get_height(spr)

//num of sprites needed for room
//set max spr for x
xmax = room_width div sprw
//set max spr for y
ymax = room_width div sprh
imax = sprite_get_number(spr) 


//set image speed
sub_image_index_inc = sprite_get_speed(spr)/room_speed
sub_image_index = 0

// transition colur
col = c_black
//target room
target_room = noone
//where to put the player in the new room (undefined = leave them where they are)
player_x = undefined
player_y = undefined