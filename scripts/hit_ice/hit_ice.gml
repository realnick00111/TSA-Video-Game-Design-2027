// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function hit_ice(obj){
		//find how bot be moved
		dx = x - obj.lastx
		dy = y - obj.lasty
	
		xx = obj.x + dx
		yy = obj.y + dy
		//ice move bot
		if(is_leagal(obj, xx, yy)){
			move(obj, xx, yy);
			// stop ice until next move
		} 
		if(obj = obj_temp_bot) instance_destroy(obj_move_point);
			//contine to slip?
		if(instance_position(xx, yy, obj_ice)) {
			next = instance_position(xx,yy, obj_ice)
			next.tick = true;
		}
}