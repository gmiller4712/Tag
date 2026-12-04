// go right
if (keyboard_check(ord("D"))) {
    sprite_index = sRedStandRight
	x += runSpeed
}
// go left
if (keyboard_check(ord("A"))) {
    x -= runSpeed
	sprite_index = sRedStandLeft

}

vsp += grav

// Jump
if (place_meeting(x, y + 1, oStop) && keyboard_check_pressed(ord("W"))) {
    vsp = -jumpSpeed
}
y += vsp
// stopping
if (place_meeting(x, y + sign(vsp), oStop)) {
    while (place_meeting(x, y, oStop)) {
        y -= sign(vsp)
    }
    vsp = 0
}
if currentIt == true and created == false{
	instance_create_layer(x,y - 100, "Instances", oItArrowRed)	
	created = true
}
show_debug_message(currentIt)