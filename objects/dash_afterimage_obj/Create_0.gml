// dash_afterimage_obj: a coloured shadow of the player, left behind by dashes and specials.
// whoever makes it sets its sprite, frame, colour, alpha, hold and fade_time
image_speed = 0;   // frozen on one frame
//set different colour for each afterimage
ghost_colour = c_white;   // its colour (white until set)
start_alpha = 1;   // the see-through amount it starts fading from
hold =0;   // steps to stay solid before fading
fade_time = 12;   // steps to fade out over
