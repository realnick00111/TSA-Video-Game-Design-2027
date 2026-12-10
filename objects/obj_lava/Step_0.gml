if (random(1.0) < 0.1-varBubbles*0.02) {
	instance_create_depth(random_range(x,x+55),random_range(y,y+57),depth-1,objLavaBubble);
	varBubbles++;
}