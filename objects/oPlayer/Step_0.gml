x_spd = 0;
y_spd += grav;

if keyboard_check(vk_right) {
	x_spd = mov_spd;
} else if keyboard_check(vk_left) {
	x_spd = -mov_spd;
}


if (place_meeting(x,y +1, oSolid)) {
	if (keyboard_check_pressed(vk_up)) {
		y_spd = -8;
	} else {
		y_spd = 0;
	}
}

move_and_collide(x_spd, y_spd, oSolid);

if (place_meeting(x,y, oSpikes)) {
	room_restart()
}

if (y > room_height or y < 0 or x > room_width or x <0) {
	room_restart();
}

if keyboard_check(vk_right) {
	x_spd = mov_spd;
	image_xscale = -1;
} else if keyboard_check(vk_left) {
	x_spd = -mov_spd;
	image_xscale = 1;
}