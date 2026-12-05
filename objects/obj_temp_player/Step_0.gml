

movex = keyboard_check(vk_right) - keyboard_check(vk_left);
movey = keyboard_check(vk_down)  - keyboard_check(vk_up);


if (movex != 0 || movey != 0) {
    var distance = point_distance(0, 0, movex, movey);
    movex /= distance;
    movey /= distance;
}


var move_speed = 4;
x += movex * move_speed;
y += movey * move_speed;

