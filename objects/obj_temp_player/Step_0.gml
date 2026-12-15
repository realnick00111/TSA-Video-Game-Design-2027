// stand still while the screen fades out
if (instance_exists(o_transition) && o_transition.state == states.OUT) {
	sprite_index = sp_bob;
	exit;
}

movex = keyboard_check(vk_right) - keyboard_check(vk_left);
movey = keyboard_check(vk_down)  - keyboard_check(vk_up);


if (movex != 0 || movey != 0) {
    var distance = point_distance(0, 0, movex, movey);
    movex /= distance;
    movey /= distance;
}
//asinge the new sprite 
if (movex != 0) {
    if (movex > 0) sprite_index = spA_bob_right;
    else           sprite_index = sp_bob_left;
} else if (movey != 0) {
    if (movey > 0) sprite_index = sp_bob_down;
    else           sprite_index = sp_bob_up;
} else {
    sprite_index = sp_bob;
}


x += movex * move_speed;
y += movey * move_speed;