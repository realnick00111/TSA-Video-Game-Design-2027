//as if stars had always been drifting through it.
spawn_interval = 10;
var _min_star_speed = 0.5; // matches the slowest speed in objStar's Create event
var _longest_crossing = room_width / _min_star_speed;

for (var _age = spawn_interval; _age < _longest_crossing; _age += spawn_interval) {
	var _star = instance_create_layer(0, random_range(0, room_height), "Space_Particles", objStar);
	_star.x = _star.speed * _age;
	if (_star.x > room_width) {
		instance_destroy(_star);
	}
}

alarm_set(0, spawn_interval);
