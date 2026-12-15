/// @description Insert description here
// You can write your code in this editor
if(tick){
	spiky = !spiky
	if(spiky){
		sprite_index = sp_spike_on
	} else {
		sprite_index = sp_spike_off
	}
	tick = false
}


