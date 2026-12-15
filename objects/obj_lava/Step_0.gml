// the sprite is stretched over several tiles, so give every tile its own chance to bubble
var _tiles = max(1, image_xscale * image_yscale);

for (var i = 0; i < image_xscale; i++) {
	for (var j = 0; j < image_yscale; j++) {
		if (random(1.0) < 0.05 - (varBubbles / _tiles) * 0.02) {
			var _bx = x + i * global.GRID_SIZE + random(55);
			var _by = y + j * global.GRID_SIZE + random(57);
			instance_create_depth(_bx, _by, depth - 1, objLavaBubble, {varX: false});
			varBubbles++;
		}
	}
}
