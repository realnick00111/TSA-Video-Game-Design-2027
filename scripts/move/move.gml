// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function move(this, xx = this.xx, yy = this.yy){
	this.lastx = this.x
	this.lasty = this.y
	this.x = xx
	this.y = yy
}
