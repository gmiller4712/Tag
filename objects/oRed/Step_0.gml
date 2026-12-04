if (keyboard_check(ord("D"))){
	x = x + runSpeed	
}
if (keyboard_check(ord("A"))){
	x = x - runSpeed	
}
y += gravity
if (keyboard_check_pressed(vk_space)){
	y += jumpSpeed	
}
grav = 0.8;

if (place_meeting(x, y + 1, oStop)) {
    grav = 0;
} else {
    y += grav;
}

y += grav;
