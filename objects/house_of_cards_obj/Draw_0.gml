

	    draw_timer--; // Count down visibility frame-by-frame


	//draw_sprite_pos(lightning_strike_HOC_spr,1,);

	strike_frame += 0.1;   // move the lightning's animation on a little each step

for(var i =0; i<=number_of_targets_HOC-1;i++){   // each target
		if(instance_exists(targets[i]) && strike_frame <= number_of_targets_HOC){   // still alive, and the lightning is still playing
		draw_sprite(lightning_strike_HOC_spr,floor(strike_frame) mod sprite_get_number(lightning_strike_HOC_spr),targets[i].x,targets[i].y);   // lightning on it (the frame cycles through the first few frames)
		}
}
