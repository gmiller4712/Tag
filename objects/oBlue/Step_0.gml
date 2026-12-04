// go right
if (keyboard_check(vk_right)) {
    sprite_index = sBlueStandRight
	x += runSpeed
}
// go left
if (keyboard_check(vk_left)) {
    x -= runSpeed
	sprite_index = sBlueStandLeft

}

vsp += grav

// Jump
if (place_meeting(x, y + 1, oStop) && keyboard_check_pressed(vk_up)) {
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
	instance_create_layer(x,y - 100, "Instances", oItArrowBlue)	
	created = true
}