// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function retrace_move(this, xx = this.lastx, yy = this.lasty){
	//move it back
	this.x = xx
	this.y = yy
	this.lastx = x
	this.lasty = y
	//bot path kiled
	instance_destroy(obj_move_point)
}