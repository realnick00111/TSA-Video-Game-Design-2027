image_index = irandom_range(0,image_number)
if (!(variable_instance_exists(self, "skipSplit") && skipSplit) && (image_xscale > 1 || image_yscale)) {
	show_debug_message("test")
	image_xscale = round(image_xscale)
	image_yscale = round(image_yscale)
	for (var i = 0; i < image_xscale ; i++) {
		for (var j = 0; j < image_yscale ; j++) {
			var newX = x + i * global.GRID_SIZE;			
			var newY = y + j * global.GRID_SIZE;
			instance_create_layer(newX, newY, "Instances", obj_astroid_ground, {skipSplit:true})
		}	
	}
	image_xscale = 1
	image_yscale = 1
}