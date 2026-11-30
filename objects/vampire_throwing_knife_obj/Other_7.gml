// Animation End: the knife's animation finished
if(health_steal_line_timer >0  && !avert_this){   // still draining (and it didn't miss): keep it

}
else{
instance_destroy();   // otherwise remove it
}