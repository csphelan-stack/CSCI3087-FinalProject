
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
		draw_menu_text(gui_x_vtk+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT for Vampire Knives",c_white,1.5,fa_center);   // the hint under the icons
		}
		else{   // reloading (on cooldown)
		for(var i=0;i<knife_throws_before_switching_back_o;i++){   // one icon per throw

			var space = space_between_knives * i;   // this icon's x offset




			draw_sprite_ext(vtk_2_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);   // all empty
		}
		draw_menu_text(gui_x_vtk+text_x_add_shift,gui_y_vtk+text_y_add,"Reloading.....",c_white,1.5,fa_center);   // the reloading text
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
		draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"ATTACK TO FLOOD",c_white,1.5,fa_center);   // the hint
	}
	else{   // not armed
		for(var i=0;i<4;i++){   // 4 faded wave icons
			var space = 50 * i;   // 50 px apart
			
		draw_sprite_ext(wave_animation_small_spr,i,gui_x_sa3_images +space ,gui_y_vtk +_space_above_txt,1,1,0,c_white,.5);   // half see-through
		}
		if( sa3_cooldown_time <=0){   // off cooldown:
			
		
		draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT for Flash Flood",c_white,1.5,fa_center);   // the hint
		}
		else{   // cooling down:
			
		draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"Cooldown.....",c_white,1.5,fa_center);   // the cooldown text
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
		draw_menu_text(gui_x_sa1+text_x_add_shift_sa1,gui_y_vtk+text_y_add,$"{_num} MORE KILLS",c_white,1.5,fa_center);   // the hint
	}
	else{   // cooling down:
		for(var i = 0;i<kill_number_HOC;i++){   // the row of faded cards
			var space = space_between_cards_sa1 * i;   // this card's x offset
			draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,.75);   // a faded card
		}
		draw_menu_text(gui_x_sa1+text_x_add_shift_sa1,gui_y_vtk+text_y_add,$"COOLDOWN....",c_white,1.5,fa_center);   // the cooldown text
	}
}

	
	//
	//    THIS AREA DRAWS THE TOP RIGHT CORNER CARD SPRITES
	//		HELPS THE PLAYER TO KNOW WHAT CARD THEY HAVE SELECTED AND HOW TO CHANGE TO THE OTHER CARDS.
	//	

	
	var card_start_x = 715;
	var _card_adjust = -30;
	var card_start_y = 40;
	var card_space = 40;
	var card_scale = 2;
	
	var card_text_space =80;
	var card_text_space_e = -20;
	var card_text_space_x = sprite_get_width(card_deco_building_spr)/2 +5;
	
	if(!vtk_on && !hoc_on && !flood_formation_on){
		
		if(vtk_wait_till_on || hoc_wait_till_on || sa3_wait_till_on){
		var transparency = 0.5;
		var color = c_white;
		card_start_x =700;
		card_space = 10;
		
		draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"	Equipping....",c_white,1.5,fa_center); 
		
		if(house_of_cards_unlock && !hoc_wait_till_on){
			draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x+card_text_space_x,card_start_y+card_text_space,"1",c_white,1.5,fa_center); 
		}
		if(health_steal_knives_unlocked && !vtk_wait_till_on){
			draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center); 
		}
		if(flood_formation_unlock && !sa3_wait_till_on){
			draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x - card_space*2+card_text_space_x,card_start_y+card_text_space,"3",c_white,1.5,fa_center); 
		}
			
			
		}
		else{
	
			draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"Equip Your Sword Art:",c_white,1.5,fa_center); 
				if(house_of_cards_unlock){
					draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.80);
					draw_menu_text(card_start_x +card_text_space_x+_card_adjust,card_start_y+card_text_space,"1",c_white,1.5,fa_center); 
				}
				if(health_steal_knives_unlocked){
					draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.85);
					draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center); 
				}
				if(flood_formation_unlock){
					draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.90);
					draw_menu_text(card_start_x - card_space*2+card_text_space_x+_card_adjust,card_start_y+card_text_space,"3",c_white,1.5,fa_center); 
				}
		
		}

	}
	else
	{
		var transparency = 0.5;
		var color = c_white;
		card_start_x =700;
		card_space = 10;
		
		
		draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"Change Art's:",c_white,1.5,fa_center); 
		
		if(house_of_cards_unlock && !hoc_on){
			draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x+card_text_space_x+_card_adjust,card_start_y+card_text_space,"1",c_white,1.5,fa_center); 
		}
		if(health_steal_knives_unlocked && !vtk_on){
			draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center); 
		}
		if(flood_formation_unlock && !flood_formation_on){
			draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);
			draw_menu_text(card_start_x - card_space*2+card_text_space_x+_card_adjust,card_start_y+card_text_space,"3",c_white,1.5,fa_center); 
		}
		
	}
	





}








