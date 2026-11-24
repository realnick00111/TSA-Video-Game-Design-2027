

var move_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var move_y = keyboard_check(vk_down)  - keyboard_check(vk_up);


if (move_x != 0 || move_y != 0) {
    var distance = point_distance(0, 0, move_x, move_y);
    move_x /= distance;
    move_y /= distance;
}


var move_speed = 4;
x += move_x * move_speed;
y += move_y * move_speed;

