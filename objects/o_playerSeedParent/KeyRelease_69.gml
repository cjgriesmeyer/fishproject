/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 11B3BDAB
/// @DnDArgument : "code" "if (global.playerHasMissiles = true && missileCooldown = 0){$(13_10)	missile = instance_create_depth(x,y, depth+1, o_missile);$(13_10)	missile.direction = point_direction(x, y, mouse_x, mouse_y);$(13_10)	missile.speed = 7;$(13_10)	missile.image_angle = 270+point_direction(x, y, mouse_x, mouse_y);$(13_10)	audio_play_sound(sfx_missileDeploy, 1 , false);$(13_10)	missileCooldown = 120;$(13_10)}$(13_10)"
if (global.playerHasMissiles = true && missileCooldown = 0){
	missile = instance_create_depth(x,y, depth+1, o_missile);
	missile.direction = point_direction(x, y, mouse_x, mouse_y);
	missile.speed = 7;
	missile.image_angle = 270+point_direction(x, y, mouse_x, mouse_y);
	audio_play_sound(sfx_missileDeploy, 1 , false);
	missileCooldown = 120;
}