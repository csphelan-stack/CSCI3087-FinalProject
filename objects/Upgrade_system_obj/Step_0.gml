




if (global.gameIsPaused) exit;   // paused: the cards wait

//"choose" needs nothing here: the cards handle hover/flip/click themselves
switch (phase) {

	case "confirm":   // a card was clicked: show it big and ask Yes / No
		//darken the background, grow the picked card into the middle
		//(lerp moves 20% of the way each step, so it glides in fast then slows down)
		bg_alpha = lerp(bg_alpha, 0.7, 0.15);
		chosen.card_x = lerp(chosen.card_x, big_x, 0.2);
		chosen.card_y = lerp(chosen.card_y, big_y, 0.2);   // toward the big card's spot (y)
		chosen.card_w = lerp(chosen.card_w, big_w, 0.2);   // and size (width)
		chosen.card_h = lerp(chosen.card_h, big_h, 0.2);   // (height)

		//fade the cards that weren't picked
		with (upgrade_card_obj) {
			if (id != other.chosen) card_alpha = lerp(card_alpha, 0.15, 0.15);
		}

		//Yes / No buttons (measure the text with the same font and scale it's drawn with)
		draw_set_font(global.font_medieval);
		var _mx = device_mouse_x_to_gui(0);
		var _my = device_mouse_y_to_gui(0);
		yes_hover = point_in_rectangle(_mx, _my, yes_x, btn_y, yes_x + string_width("Yes") * btn_scale, btn_y + string_height("Yes") * btn_scale);   // is the mouse on Yes?
		no_hover  = point_in_rectangle(_mx, _my, no_x,  btn_y, no_x  + string_width("No")  * btn_scale, btn_y + string_height("No")  * btn_scale);   // is the mouse on No?

		//only take clicks once the card has finished growing
		//(stops the click that picked the card from also landing on Yes)
		var _grown = abs(chosen.card_w - big_w) < 1;

		if (_grown && mouse_check_button_pressed(mb_left)) {   // the card is full size and the mouse was clicked:
			if (yes_hover) {   // on Yes:
				applyUpgrade(chosen.upg);   // give the player the card's upgrade
			    audio_play_sound(snd_burn, 20, false);   // the burning sound
				//snap to the big size so the burn lines up with the pixels
				chosen.card_x = big_x;
				chosen.card_y = big_y;
				chosen.card_w = big_w;
				chosen.card_h = big_h;
				chosen.burning = true;   // start burning it
				phase = "burn";   // on to the burn
			}
			else if (no_hover) {   // on No:
				phase = "back";   // the card goes back into the row
			}
		}
		break;

	case "back":   // said No
		//said No: background clears, card shrinks back into the row, the others come back
		bg_alpha = lerp(bg_alpha, 0, 0.2);
		chosen.card_x = lerp(chosen.card_x, chosen.home_x, 0.25);
		chosen.card_y = lerp(chosen.card_y, chosen.home_y, 0.25);   // (y)
		chosen.card_w = lerp(chosen.card_w, chosen.home_w, 0.25);   // (width)
		chosen.card_h = lerp(chosen.card_h, chosen.home_h, 0.25);   // (height)
		with (upgrade_card_obj) card_alpha = lerp(card_alpha, 0.9, 0.2);   // the other cards brighten again

		//close enough: snap it home and let the player choose again
		if (abs(chosen.card_w - chosen.home_w) < 1) {
			chosen.card_x = chosen.home_x;
			chosen.card_y = chosen.home_y;   // (y)
			chosen.card_w = chosen.home_w;   // (width)
			chosen.card_h = chosen.home_h;   // (height)
			chosen.depth = depth - 1;   // back in the row's drawing order
			chosen = noone;   // nothing picked now
			bg_alpha = 0;   // no dark background
			with (upgrade_card_obj) card_alpha = 0.9;   // all the cards fully back
			phase = "choose";   // choose again
		}
		break;

	case "burn":   // Yes was clicked: the card burns away
		chosen.burn += 1 / 45;   //about 3/4 of a second

		//the other cards: stay dim if there's another pick to make, fade away if this was the last one
		var _fade_to = (picks_left > 1 && cards_left > 1) ? 0.15 : 0;
		with (upgrade_card_obj) {
			if (id != other.chosen) card_alpha = lerp(card_alpha, _fade_to, 0.15);
		}

		//all burnt
		if (chosen.burn >= 1.3) {
			picks_left -= 1;
			cards_left -= 1;   // one fewer card on the table

			if (picks_left <= 0 || cards_left <= 0) {   // no picks or cards left:
				//no picks (or cards) left: end the event (the player's Step destroys this object and the cards when the flag is off)
				main_character_Obj.event_go_upgrade = false;
			}
			else {
				//another pick: the rest of the cards slide together, then the player chooses again
				regroup_row(chosen);
				instance_destroy(chosen);
				chosen = noone;
				phase = "regroup";
			}
		}
		break;

	case "regroup":   // after a pick: the rest of the cards slide together
		//the background clears and the cards that are left slide into their new spots and light back up
		bg_alpha = lerp(bg_alpha, 0, 0.2);

		var _done = true;   // true until every card is in place
		with (upgrade_card_obj) {   // each card that's left
			card_x = lerp(card_x, home_x, 0.2);   // slide toward its new spot
			card_alpha = lerp(card_alpha, 0.9, 0.2);   // brighten
			if (abs(card_x - home_x) > 1 || card_alpha < 0.88) _done = false;   // not there yet
		}

		//close enough: snap them in place and let the player choose again
		if (_done) {
			with (upgrade_card_obj) {
				card_x = home_x;
				card_alpha = 0.9;   // fully bright
			}
			bg_alpha = 0;   // no dark background
			phase = "choose";   // choose again
		}
		break;
}
