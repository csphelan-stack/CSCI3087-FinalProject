/// @desc - UI Dimmer

if (surface_exists(orb_surf)) surface_free(orb_surf);   // free the cooldown orbs' surface (made in Draw GUI) so its memory isn't leaked