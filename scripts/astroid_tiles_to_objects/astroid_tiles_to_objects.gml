/// @desc Turns every tile of the astroid_walls tileset (in the current room) into an obj_astroid_tile
/// instance with the matching sprite, then clears the tile. obj_astroid_tile inherits obj_astroid_parent,
/// so the palette-swap shader draws it. Tile index 0 is GameMaker's empty tile and is left alone.
function astroid_tiles_to_objects(_instance_layer = "Instances") {
	static _sprites = [
		-1,                       sp_astroid_wall_topleft, sp_astroid_wall_top,    sp_astroid_wall_topright,
		sp_astroid_wall_left,     sp_astroid_ground,       sp_astroid_wall_right,  sp_astroid_ground,
		sp_astroid_wall_bottomleft, sp_astroid_wall_bottom, sp_astroid_wall_bottomright, sp_astroid_ground
	];
	static _frames = [0, 0, 0, 0,  0, 0, 0, 1,  0, 0, 0, 2]; // floor tiles use frames 0/1/2 of sp_astroid_ground

	var _layers = layer_get_all();
	for (var l = 0; l < array_length(_layers); l++) {
		var _map = layer_tilemap_get_id(_layers[l]);
		if (_map == -1 || tilemap_get_tileset(_map) != astroid_walls) continue;

		var _ox = tilemap_get_x(_map), _oy = tilemap_get_y(_map);
		var _tw = tilemap_get_tile_width(_map), _th = tilemap_get_tile_height(_map);
		for (var cy = 0; cy < tilemap_get_height(_map); cy++) {
			for (var cx = 0; cx < tilemap_get_width(_map); cx++) {
				var _i = tile_get_index(tilemap_get(_map, cx, cy));
				if (_i <= 0 || _i >= array_length(_sprites)) continue;
				instance_create_layer(_ox + cx * _tw, _oy + cy * _th, _instance_layer, obj_astroid_tile,
					{ sprite_index: _sprites[_i], image_index: _frames[_i] });
				tilemap_set(_map, 0, cx, cy); // clear the tile so it isn't drawn twice
			}
		}
	}
}
