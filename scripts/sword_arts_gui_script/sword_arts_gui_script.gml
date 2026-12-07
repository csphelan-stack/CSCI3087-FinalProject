
/*
    SWORD ART GUI FUNCTION

    PURPOSE:
    This function draws the player's Sword Art GUI.

    There are three different Sword Arts that can be displayed:
        1. Vampire Throwing Knives
        2. Flash Flood
        3. House of Cards

    The function first checks which Sword Art is unlocked AND currently
    selected. Based on the active Sword Art, it draws the appropriate
    icons, displays the player's progress, and provides information
    about cooldowns or how to activate the ability.

    The second half of this function draws the Sword Art selection
    interface in the top-right corner of the screen. This allows the
    player to see which Sword Arts are available and how to equip
    or switch between them.

    Sword Art selection and equipping are handled through our
    sword_arts_choose_cript.

    IMPORTANT:
    This function is responsible for DRAWING the GUI. It does not
    handle the actual activation or equipping of the Sword Arts.
*/

function sword_arts_gui(){

    /*
        SECTION 1: DISPLAY THE ACTIVE SWORD ART

        Each Sword Art has two conditions:
            - The player must have unlocked the Sword Art.
            - The player must have it currently equipped.

        Only the Sword Art that meets both conditions will have
        its individual ability GUI displayed.

        The else-if structure ensures that only one of these
        three ability GUIs is drawn at a time.
    */


    // ---------------------------------------------------------
    // VAMPIRE THROWING KNIVES
    // ---------------------------------------------------------

    // Check if Vampire Throwing Knives have been unlocked
    // and are currently equipped by the player.
    if(health_steal_knives_unlocked && vtk_on){

        /*
            CHECK IF THE KNIVES ARE CURRENTLY EQUIPPED FOR USE

            switch_weapon_to_vpk determines whether the player
            has switched into the throwing knife attack mode.

            When the knives are out, we display the remaining
            knife throws without displaying the SHIFT instruction.
        */

        if(switch_weapon_to_vpk){

            /*
                DRAW THE KNIFE THROW COUNTER

                knife_throws_before_switching_back_o represents
                the TOTAL number of knife icons that should be drawn.

                Each icon represents one possible knife throw.

                knife_throws_before_switching_back represents how
                many throws are currently remaining.

                Once a knife has been used, its icon changes to
                the empty knife sprite.

                We use the loop to draw one icon for every possible
                knife throw.
            */

            for(var i=0;i<knife_throws_before_switching_back_o;i++){

                // Calculate the horizontal position of this icon.
                // Multiplying by i spaces each icon evenly apart.
                var space = space_between_knives * i;

                // If the current icon's index is greater than or
                // equal to the number of remaining throws, that
                // means this knife has already been used.
                if(i >= knife_throws_before_switching_back){

                    // Draw an empty knife icon to represent a used throw.
                    draw_sprite_ext(vtk_2_spr,0,gui_x_vtk +space,gui_y_vtk,1,1,0,c_white,1);

                }
                else{

                    // Draw a full knife icon to represent a remaining throw.
                    draw_sprite_ext(vtk_spr,0,gui_x_vtk +space,gui_y_vtk,1,1,0,c_white,1);

                }
            }
        }

        // The knives are not currently equipped for use.
        else{

            /*
                CHECK IF THE THROWING KNIVES ARE READY

                throwing_knfe_cooldown determines whether the player
                can currently use the throwing knives.

                If the cooldown is zero or less, the ability is ready.
                Otherwise, the player must wait for the knives to reload.
            */

            if(throwing_knfe_cooldown<=0){

                // Draw the knife counter while the ability is ready.
                for(var i=0;i<knife_throws_before_switching_back_o;i++){

                    // Calculate the horizontal spacing between icons.
                    var space = space_between_knives * i;

                    // If the player still has this throw available,
                    // draw a full knife icon.
                    if(i< knife_throws_before_switching_back){

                        // The .8 alpha makes the icons slightly transparent
                        // while the knives are not actively equipped.
                        draw_sprite_ext(vtk_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);
                    }
                    else{

                        // Draw an empty icon for every knife already used.
                        draw_sprite_ext(vtk_2_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);
                    }
                }

                // Display the keyboard instruction telling the player
                // that SHIFT switches to Vampire Throwing Knives.
                draw_menu_text(gui_x_vtk+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT for Vampire Knives",c_white,1.5,fa_center);

            }

            // The knives are currently reloading.
            else{

                /*
                    RELOADING DISPLAY

                    While the cooldown is active, all knife icons
                    are displayed as empty.

                    This visually communicates that the player
                    cannot currently use the throwing knives.
                */

                for(var i=0;i<knife_throws_before_switching_back_o;i++){

                    // Calculate the horizontal position of this icon.
                    var space = space_between_knives * i;

                    // Draw an empty knife icon for every available slot.
                    draw_sprite_ext(vtk_2_spr,0,gui_x_vtk + space,gui_y_vtk,1,1,0,c_white,.8);
                }

                // Inform the player that the ability is reloading.
                draw_menu_text(gui_x_vtk+text_x_add_shift,gui_y_vtk+text_y_add,"Reloading.....",c_white,1.5,fa_center);
            }
        }
    }


    // ---------------------------------------------------------
    // FLASH FLOOD
    // ---------------------------------------------------------

    // If Vampire Throwing Knives are not the active Sword Art,
    // check whether Flash Flood is unlocked and equipped.
    else if(flood_formation_unlock && flood_formation_on){

        /*
            _space_above_txt adjusts the vertical position of the
            wave icons relative to the normal Sword Art GUI position.

            A positive value moves the icons farther down.
        */
        var _space_above_txt = 8;

        /*
            CHECK IF FLASH FLOOD IS ARMED

            switch_weapon_to_sa3 determines whether Flash Flood
            has been selected and is ready to be activated.

            When armed, we draw five wave icons and display
            an instruction telling the player to attack.
        */
        if(switch_weapon_to_sa3){

            // Draw five wave icons to represent the armed ability.
            for(var i=0;i<5;i++){

                // Space each wave icon 50 pixels apart horizontally.
                var space = 50 * i;

                /*
                    Calculate the transparency of each wave icon.

                    As i increases, the alpha increases by .1.
                    This creates a visual progression where each
                    wave becomes more visible than the previous one.

                    min(1,_alpha) ensures that the alpha never
                    exceeds the maximum value of 1.
                */
                var _alpha = 0.75 + .1*i;

                /*
                    Draw the wave sprite.

                    i is also used as the sprite subimage, allowing
                    each iteration to display a different wave frame.

                    The wave icons are drawn in a horizontal row.
                */
                draw_sprite_ext(wave_animation_small_spr,i,gui_x_sa3_images +space ,gui_y_vtk +_space_above_txt,1,1,0,c_white,min(1,_alpha));
            }

            // Tell the player that attacking will activate Flash Flood.
            draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"ATTACK TO FLOOD",c_white,1.5,fa_center);
        }

        // Flash Flood is unlocked but is not currently armed.
        else{

            /*
                DRAW THE INACTIVE FLASH FLOOD GUI

                Four wave icons are displayed with reduced transparency
                to indicate that the ability is available but not armed.
            */
            for(var i=0;i<4;i++){

                // Space each wave icon 50 pixels apart.
                var space = 50 * i;

                // Draw the wave icon at 50% transparency.
                draw_sprite_ext(wave_animation_small_spr,i,gui_x_sa3_images +space ,gui_y_vtk +_space_above_txt,1,1,0,c_white,.5);
            }

            /*
                CHECK THE FLASH FLOOD COOLDOWN

                If the cooldown has expired, display the SHIFT instruction.

                Otherwise, inform the player that the ability is
                still on cooldown.
            */
            if(sa3_cooldown_time <=0){

                // Flash Flood is ready to be equipped.
                draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"SHIFT for Flash Flood",c_white,1.5,fa_center);
            }
            else{

                // Flash Flood is still cooling down.
                draw_menu_text(sa3_gui_x+text_x_add_shift,gui_y_vtk+text_y_add,"Cooldown.....",c_white,1.5,fa_center);
            }
        }
    }


    // ---------------------------------------------------------
    // HOUSE OF CARDS
    // ---------------------------------------------------------

    // Check whether House of Cards is unlocked and equipped.
    else if(house_of_cards_unlock && hoc_on){

        /*
            CALCULATE PROGRESS TOWARD THE NEXT HOUSE OF CARDS ATTACK

            global.kill_counter tracks the player's total kills.

            kill_counter_current represents the kill counter value
            when the current House of Cards progress cycle began.

            Subtracting these values gives the number of kills
            made during the current cycle.

            abs() ensures the result is positive.

            mod 5 keeps the result between 0 and 4 because
            House of Cards requires five kills before another strike.

            For example:
                0 kills = 0
                1 kill  = 1
                2 kills = 2
                3 kills = 3
                4 kills = 4
                5 kills = 0 (new cycle)
        */
        var _current_kills = abs( global.kill_counter - kill_counter_current) mod 5;

        // Adjust the vertical position so the cards appear above the HUD line.
        var _space_above_txt = -20;

        /*
            CHECK HOUSE OF CARDS COOLDOWN

            If cooldown_HOC is zero or less, the ability is ready
            and the GUI displays the player's progress toward
            earning the next attack.
        */
        if(cooldown_HOC <=0){

            /*
                DRAW THE CURRENT PROGRESS

                Draw one solid card for every kill the player
                has earned toward the next House of Cards attack.

                _current_kills determines how many cards are drawn.

                Each card is positioned using the spacing variable.
            */
            for(var i = 0;i<_current_kills;i++){

                // Calculate the horizontal position of this card.
                var space = space_between_cards_sa1 * i;

                // Draw a fully visible card representing progress.
                draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,1);
            }

            /*
                DRAW THE TOTAL CARD REQUIREMENT

                This second loop draws the complete row of cards
                needed for the ability.

                These cards are drawn with reduced transparency
                so that the player can see the total requirement
                while the solid cards show current progress.

                Since these are drawn AFTER the solid cards,
                they overlap them and create a faded background
                behind the current progress.
            */
            for(var i = 0;i<kill_number_HOC;i++){

                // Calculate the horizontal position of this card.
                var space = space_between_cards_sa1 * i;

                // Draw the card with 75% opacity.
                draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,.75);
            }

            // Calculate how many additional kills are required.
            var _num = 5- _current_kills;

            // Display the number of kills remaining before the next attack.
            draw_menu_text(gui_x_sa1+text_x_add_shift_sa1,gui_y_vtk+text_y_add,$"{_num} MORE KILLS",c_white,1.5,fa_center);
        }

        // House of Cards is currently on cooldown.
        else{

            /*
                COOLDOWN DISPLAY

                While House of Cards is cooling down, the player
                cannot build progress toward another attack.

                We display the entire row of faded cards to show
                the ability's total requirement, but do not display
                any solid progress cards.
            */
            for(var i = 0;i<kill_number_HOC;i++){

                // Calculate the horizontal position of this card.
                var space = space_between_cards_sa1 * i;

                // Draw the card at 75% opacity.
                draw_sprite_ext(card_deco_building_spr,12,gui_x_sa1 + space,gui_y_vtk +_space_above_txt,1,1,0,c_white,.75);
            }

            // Inform the player that House of Cards is cooling down.
            draw_menu_text(gui_x_sa1+text_x_add_shift_sa1,gui_y_vtk+text_y_add,$"COOLDOWN....",c_white,1.5,fa_center);
        }
    }


    /*
        SECTION 2: SWORD ART SELECTION GUI

        This section draws the Sword Art selection interface
        in the top-right corner of the screen.

        It helps the player understand:
            - Which Sword Arts they have unlocked.
            - Which Sword Art is currently equipped.
            - Which keyboard key corresponds to each Sword Art.
            - When a Sword Art is currently being equipped.

        The GUI changes depending on whether the player currently
        has a Sword Art equipped or is in the process of equipping one.
    */


    /*
        DEFINE THE INITIAL GUI POSITIONS AND SIZES

        These variables control the placement and appearance
        of the Sword Art selection icons.

        card_start_x and card_start_y determine the starting
        position of the first card.

        _card_adjust shifts the card sprites horizontally
        to account for their visual alignment.

        card_space determines the horizontal distance between
        the different Sword Art icons.

        card_scale controls the size of the card sprites.

        card_text_space and card_text_space_e determine where
        the text and keyboard instructions appear relative
        to the icons.

        card_text_space_x uses the width of the card sprite
        to position the keyboard numbers near the center
        of each icon.
    */

    var card_start_x = 715;
    var _card_adjust = -30;
    var card_start_y = 40;
    var card_space = 40;
    var card_scale = 2;

    var card_text_space =80;
    var card_text_space_e = -20;
    var card_text_space_x = sprite_get_width(card_deco_building_spr)/2 +5;


    /*
        CHECK WHETHER ANY SWORD ART IS CURRENTLY EQUIPPED

        If all three equipped variables are false, the player
        does not currently have a Sword Art equipped.

        The GUI will display the available Sword Arts and
        provide instructions for equipping one.

        Otherwise, the GUI will display instructions for
        changing between the currently available Sword Arts.
    */

    if(!vtk_on && !hoc_on && !flood_formation_on){

        /*
            CHECK IF A SWORD ART IS CURRENTLY BEING EQUIPPED

            The wait variables indicate that the player has
            initiated the process of equipping a Sword Art,
            but the process has not finished yet.

            While waiting, the GUI displays "Equipping..."
            and only displays the Sword Arts that are not
            currently in the process of being equipped.
        */

        if(vtk_wait_till_on || hoc_wait_till_on || sa3_wait_till_on){

            // Use reduced transparency to indicate an inactive state.
            var transparency = 0.5;
            var color = c_white;

            // Adjust the position and spacing for the equipping display.
            card_start_x =700;
            card_space = 10;

            // Display the equipping message above the Sword Art icons.
            draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"    Equipping....",c_white,1.5,fa_center);


            /*
                HOUSE OF CARDS

                Only draw this icon if House of Cards is unlocked
                and is NOT currently waiting to be equipped.

                The keyboard number 1 is displayed below the icon.
            */
            if(house_of_cards_unlock && !hoc_wait_till_on){

                // Draw the House of Cards selection icon.
                draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

                // Display the corresponding keyboard key.
                draw_menu_text(card_start_x+card_text_space_x,card_start_y+card_text_space,"1",c_white,1.5,fa_center);
            }


            /*
                VAMPIRE THROWING KNIVES

                Only draw this icon if the knives are unlocked
                and are NOT currently waiting to be equipped.

                The keyboard number 2 is displayed below the icon.
            */
            if(health_steal_knives_unlocked && !vtk_wait_till_on){

                // Draw the Vampire Throwing Knives selection icon.
                draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

                // Display the corresponding keyboard key.
                draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center);
            }


            /*
                FLASH FLOOD

                Only draw this icon if Flash Flood is unlocked
                and is NOT currently waiting to be equipped.

                The keyboard number 3 is displayed below the icon.
            */
            if(flood_formation_unlock && !sa3_wait_till_on){

                // Draw the Flash Flood selection icon.
                draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

                // Display the corresponding keyboard key.
                draw_menu_text(card_start_x - card_space*2+card_text_space_x,card_start_y+card_text_space,"3",c_white,1.5,fa_center);
            }
        }


        /*
            NO SWORD ART IS EQUIPPED AND NONE ARE CURRENTLY
            BEING EQUIPPED.

            Display the normal equipping interface.

            Each unlocked Sword Art is drawn with its own
            icon and corresponding keyboard number.

            Sword Arts that have not been unlocked are hidden.
        */
        else{

            // Tell the player that they can equip a Sword Art.
            draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"Equip Your Sword Art:",c_white,1.5,fa_center);


            // Display House of Cards if it has been unlocked.
            if(house_of_cards_unlock){

                // Draw the House of Cards icon with slight transparency.
                draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.80);

                // Display its keyboard shortcut: 1.
                draw_menu_text(card_start_x +card_text_space_x+_card_adjust,card_start_y+card_text_space,"1",c_white,1.5,fa_center);
            }


            // Display Vampire Throwing Knives if unlocked.
            if(health_steal_knives_unlocked){

                // Draw the Vampire Throwing Knives icon.
                draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.85);

                // Display its keyboard shortcut: 2.
                draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center);
            }


            // Display Flash Flood if it has been unlocked.
            if(flood_formation_unlock){

                // Draw the Flash Flood icon.
                draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,c_white,.90);

                // Display its keyboard shortcut: 3.
                draw_menu_text(card_start_x - card_space*2+card_text_space_x+_card_adjust,card_start_y+card_text_space,"3",c_white,1.5,fa_center);
            }
        }
    }


    /*
        AT LEAST ONE SWORD ART IS CURRENTLY EQUIPPED

        Instead of displaying "Equip Your Sword Art",
        the GUI now displays "Change Art's".

        This allows the player to see the other unlocked
        Sword Arts that they can switch to.

        The currently equipped Sword Art is intentionally
        excluded from the selection display.

        Each remaining unlocked Sword Art is displayed
        with reduced transparency to distinguish it
        from the currently equipped ability.
    */
    else{

        // Set the inactive icon appearance.
        var transparency = 0.5;
        var color = c_white;

        // Adjust the position and spacing for the selection display.
        card_start_x =700;
        card_space = 10;


        // Tell the player that they can switch to another Sword Art.
        draw_menu_text(card_start_x- card_text_space,card_start_y+card_text_space_e,"Change Art's:",c_white,1.5,fa_center);


        /*
            HOUSE OF CARDS

            Display the icon only if it is unlocked AND
            is not already the currently equipped Sword Art.
        */
        if(house_of_cards_unlock && !hoc_on){

            // Draw the House of Cards selection icon.
            draw_sprite_ext(card_deco_building_spr,11,card_start_x+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

            // Display its keyboard shortcut: 1.
            draw_menu_text(card_start_x+card_text_space_x+_card_adjust,card_start_y+card_text_space,"1",c_white,1.5,fa_center);
        }


        /*
            VAMPIRE THROWING KNIVES

            Display the icon only if the knives are unlocked
            AND are not currently equipped.
        */
        if(health_steal_knives_unlocked && !vtk_on){

            // Draw the Vampire Throwing Knives selection icon.
            draw_sprite_ext(vtk_card_spr,0,card_start_x - card_space+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

            // Display its keyboard shortcut: 2.
            draw_menu_text(card_start_x - card_space+card_text_space_x+_card_adjust,card_start_y+card_text_space,"2",c_white,1.5,fa_center);
        }


        /*
            FLASH FLOOD

            Display the icon only if Flash Flood is unlocked
            AND is not currently equipped.
        */
        if(flood_formation_unlock && !flood_formation_on){

            // Draw the Flash Flood selection icon.
            draw_sprite_ext(card_nautical_anchor_spr,11,card_start_x - card_space*2+_card_adjust,card_start_y,card_scale,card_scale,0,color,transparency);

            // Display its keyboard shortcut: 3.
            draw_menu_text(card_start_x - card_space*2+card_text_space_x+_card_adjust,card_start_y+card_text_space,"3",c_white,1.5,fa_center);
        }

    }

    /*
        END OF SWORD ART GUI

        At this point, the active Sword Art GUI has been drawn,
        along with the Sword Art selection interface.

        All actual Sword Art selection, equipping, attacks,
        and cooldown management are handled elsewhere.
    */

}
