// house_of_cards_obj: one House of Cards strike, made by the house_of_cards script with a list of enemies.
// lightning is drawn on each target (Draw), the damage and stun land once (Step), then it removes itself
targets = [];   // the enemies it strikes (the script fills this)


time_hit = 30;   // steps until alarm 0 (which has no code)
number_of_targets_HOC = 0;   // how many targets (the script sets it)
targets_hit=0;   // (not counted up anywhere)
stun_time_HOC = 60 * 1.5;   // how long it stuns (1.5 seconds)
damage_HOC = 8 *1.3;   // its damage: 8 x 1.3


alarm[0] = time_hit;   // alarm 0 has no code, so this does nothing
alarm[1] = 0;   // alarm 1 off (setting an alarm to 0 doesn't trigger it)

line_x1 = 0;   // (not used at the moment)
line_y1 = 0;   // (not used at the moment)
draw_timer = 0;   // counted down in Draw, but nothing reads it

drawing_finished = false;   // set when alarm 1 fires

strike_frame = 0;   // the lightning's animation position: counts up 0.1 a step in Draw