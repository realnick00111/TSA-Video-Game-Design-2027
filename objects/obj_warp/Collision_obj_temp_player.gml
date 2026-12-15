// the player is persistent, so move the same one to the new room (never destroy / create it here,
// Space_Ship has its own player placed in it and you would end up with two)
transition_to(targetRoom, target_x, target_y)
