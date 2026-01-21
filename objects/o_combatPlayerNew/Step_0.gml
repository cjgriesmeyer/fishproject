/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 2CFB6B20
/// @DnDArgument : "code" "//Point ship at mouse$(13_10)image_angle = 270+point_direction(x, y, mouse_x, mouse_y);$(13_10)$(13_10)//Kill ship if health reaches zero$(13_10)if (global.playerCurrentShipHealth <= 0) {$(13_10)	room_goto(r_gameOver);$(13_10)	instance_destroy(self);$(13_10)}$(13_10)$(13_10)//Missile cooldown$(13_10)if (missileCooldown > 0){$(13_10)	missileCooldown--;$(13_10)}$(13_10)$(13_10)//Sets fire rate for main laser gun$(13_10)if(nextShotTimer = 3){$(13_10)	nextShotReady = true;$(13_10)	nextShotTimer = 0;$(13_10)}$(13_10)$(13_10)nextShotTimer = nextShotTimer + 1;$(13_10)$(13_10)//Set as listening point for 2D positional audio$(13_10)audio_listener_position(x,y,0);$(13_10)$(13_10)//Shield recharge$(13_10)if(global.playerDropshieldHealth <= 0){$(13_10)	global.playerDropshieldHealth = 0;$(13_10)} if(global.playerDropshieldActive = false && global.playerDropshieldHealth < 100){$(13_10)	++global.playerDropshieldHealth;$(13_10)}"
//Point ship at mouse
image_angle = 270+point_direction(x, y, mouse_x, mouse_y);

//Kill ship if health reaches zero
if (global.playerCurrentShipHealth <= 0) {
	room_goto(r_gameOver);
	instance_destroy(self);
}

//Missile cooldown
if (missileCooldown > 0){
	missileCooldown--;
}

//Sets fire rate for main laser gun
if(nextShotTimer = 3){
	nextShotReady = true;
	nextShotTimer = 0;
}

nextShotTimer = nextShotTimer + 1;

//Set as listening point for 2D positional audio
audio_listener_position(x,y,0);

//Shield recharge
if(global.playerDropshieldHealth <= 0){
	global.playerDropshieldHealth = 0;
} if(global.playerDropshieldActive = false && global.playerDropshieldHealth < 100){
	++global.playerDropshieldHealth;
}