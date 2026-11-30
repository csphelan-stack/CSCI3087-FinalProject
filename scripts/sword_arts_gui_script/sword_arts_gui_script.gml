
/*
THIS SWORD ART GUI IS DESIGNED TO DO THE FOLLOWING:

IF WE HAVE UNLOCKED A SPECIFIC SWORD ART THEN WE CHECK THAT THAT SWORD ART IS UNLOCKED AND TURNED ON THEN ACTIVATE ITS GUI

-- THIS WORKS THROUGH OUR sword_arts_choose_cript which you can go read.

*/
function sword_arts_gui(){


//if unlocked and on
if(health_steal_knives_unlocked && vtk_on){   // the knives are unlocked and chosen

	//if the player clicks shift the attack changes to throwing knives
	if(switch_weapon_to_vpk){   // the knives are out
		//for loop that decides how many throwing knives after left in the players pocket.
		//we have to use all to reload
		for(var i=0;i<knife_throws_before_switching_back_o;i++){   // one icon per knife throw
			//GUI var that decides the seperation that the knives get from each other multiplies by the i or the current one being drawn
			var space = space_between_knives * i;   // this icon's x offset
			// if the current is 
			if(i >= knife_throws_before_switching_back){   // a used-up throw:
			draw_sprite_ext(vtk_2_spr,0,gui_x_vtk +space,gui_y_vtk,1,1,0,c_white,1);   // the empty knife icon

			}
			else{
			draw_sprite_ext(vtk_spr,0,gui_x_vtk +space,gui_y_vtk,1,1,0,c_white,1);   // the full knife icon

			}
		}
	}
	else{   // the knives aren't out


		if(throwing_knfe_cooldown<=0){   // ready to use
			for(var i=0;i<knife_throws_before_switching_back_o;i++){   // one icon per throw
				var space = space_between_knives * i;   // this icon's x offset
				if(i< knife_throws_before_switching_back){   // throws left:
					draw_sprite_ext(vtk_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);   // the full icon, slightly see-through
				}
				else{
				draw_sprite_ext(vtk_2_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);   // the empty icon
				}
			}
		draw_text(gui_x_vtk+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT to use Vampire Knives");   // the hint under the icons
		}
		else{   // reloading (on cooldown)
		for(var i=0;i<knife_throws_before_switching_back_o;i++){   // one icon per throw

			var space = space_between_knives * i;   // this icon's x offset




			draw_sprite_ext(vtk_2_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);   // all empty
		}
		draw_text(gui_x_vtk,gui_y_vtk+text_y_add,"Reloading.....");   // the reloading text
		}
	}

}

else if(flood_formation_unlock && flood_formation_on){   // Flash Flood is unlocked and chosen

	var _space_above_txt = 8;   // how far below the HUD line the wave icons sit
	if(switch_weapon_to_sa3){   // Flash Flood is armed
		for(var i=0;i<5;i++){   // 5 wave icons
			var space = 50 * i;   // 50 px apart
			var _alpha = 0.75 + .1*i;   // each one a bit more solid than the last
		draw_sprite_ext(wave_animation_small_spr,i,gui_x_sa3_images +space ,gui_y_vtk +_space_above_txt,1,1,0,c_white,min(1,_alpha));   // wave icon i (frame i of the small wave sprite)
		}
		draw_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"ATTACK TO FLOOD");   // the hint
	}
	else{   // not armed
		for(var i=0;i<4;i++){   // 4 faded wave icons
			var space = 50 * i;   // 50 px apart
			
		draw_sprite_ext(wave_animation_small_spr,i,gui_x_sa3_images +space ,gui_y_vtk +_space_above_txt,1,1,0,c_white,.5);   // half see-through
		}
		if( sa3_cooldown_time <=0){   // off cooldown:
			
		
		draw_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT to use Flash Flood");   // the hint
		}
		else{   // cooling down:
			
		draw_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"Cooldown.....");   // the cooldown text
		}
	}
}
else if(house_of_cards_unlock && hoc_on){   // House of Cards is unlocked and chosen
	var _current_kills =	abs( global.kill_counter - kill_counter_current) mod 5;   // kills made towards the next strike (0-4)
	var _space_above_txt = -20;   // the cards sit a little above the HUD line
	if(cooldown_HOC <=0){   // ready (not cooling down):
		for(var i = 0;i<_current_kills;i++){   // one solid card per kill so far
			var space = space_between_cards_sa1 * i;   // this card's x offset
			draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,1);   // a solid card
		}
		for(var i = 0;i<kill_number_HOC;i++){   // then the full row of kill_number_HOC cards, faded, drawn over them
			var space = space_between_cards_sa1 * i;   // this card's x offset
			draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,.75);   // a faded card
		}
		var _num = 5- _current_kills;   // kills still needed
		draw_text(gui_x_sa1+text_x_add_shift,gui_y_vtk+text_y_add,$"{_num} MORE KILLS");   // the hint
	}
	else{   // cooling down:
		for(var i = 0;i<kill_number_HOC;i++){   // the row of faded cards
			var space = space_between_cards_sa1 * i;   // this card's x offset
			draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,.75);   // a faded card
		}
		draw_text(gui_x_sa1+text_x_add_shift,gui_y_vtk+text_y_add,$"COOLDOWN....");   // the cooldown text
	}
}


}








