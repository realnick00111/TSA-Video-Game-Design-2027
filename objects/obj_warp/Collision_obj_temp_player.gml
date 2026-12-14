if(instance_exists(obj_level_swich)) obj_level_swich.visible = !obj_level_swich.visible
instance_destroy(obj_temp_player)
transition_to(targetRoom)
instance_create_layer(target_x, target_y, "Instances", obj_temp_player)

