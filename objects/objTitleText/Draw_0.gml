// Float up and down around wherever this object is placed in the room
var _float_y = y + 8 * sin(current_time / 600);

draw_set_font(fntTitle);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text_colour(x, _float_y, title, colour_top, colour_top, colour_bottom, colour_bottom, 1);

// Put the text settings back so other objects' text isn't affected
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
