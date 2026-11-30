
//first frame: the mouse has not entered this card yet
if (!variable_instance_exists(id, "was_over")) {
	was_over = false;
}


//play the hover click once each time the cursor enters this card
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _over = point_in_rectangle(_mx, _my, card_x, card_y, card_x + card_w, card_y + card_h);
if (_over && !was_over) {   // the mouse just moved onto the card
	audio_play_sound(snd_card_hover, 8, false);   // the hover click sound
}
was_over = _over;   // remember for next step




if (global.gameIsPaused) exit;   // paused: do nothing
if (!instance_exists(Upgrade_system_obj)) exit;   // no dealer: do nothing

//only the "choose" part of the event lets you hover and click cards
if (Upgrade_system_obj.phase != "choose") {
	hovered = false;
	exit;
}

// is the mouse over the card?
var _mx = device_mouse_x_to_gui(0);   // mouse x on the GUI
var _my = device_mouse_y_to_gui(0);   // (y)

hovered = point_in_rectangle(_mx,_my,card_x,card_y,card_x+card_w,card_y+card_h);   // true while the mouse is on the card

if(hovered){   // hovered once:
revealed = true;   // it turns face up and stays that way
}

if(revealed && flip <1){   // turning over:
	flip = min(1,flip+flip_spd);   // flip a bit more each step, up to fully face up (1)
}

//Make a confirm upgrade yes or no
//it should make the card even bigger and fade out the background then once it is done
//it should burn the card picked and end the event.
//click a face-up card to pick it (the dealer, Upgrade_system_obj, runs the confirm + burn)
if (hovered && flip >= 1 && mouse_check_button_pressed(mb_left)) {
	Upgrade_system_obj.chosen = id;
	Upgrade_system_obj.phase  = "confirm";
	depth = Upgrade_system_obj.depth - 2;   //draw over the other cards while it's big
}
