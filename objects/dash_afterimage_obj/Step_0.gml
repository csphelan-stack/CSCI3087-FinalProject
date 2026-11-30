// hold, then fade out and remove itself
if(hold > 0){   // still holding

	hold -= 1;   // one step less
	exit;   // don't fade yet

}

image_alpha -= start_alpha / fade_time;   // fade a little each step
if(image_alpha <= 0){   // fully faded:
	instance_destroy();   // remove it
}
