/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 39B424A3
/// @DnDArgument : "var" "nextShotReady"
/// @DnDArgument : "value" "true"
if(nextShotReady == true){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 23CA6AEA
	/// @DnDParent : 39B424A3
	/// @DnDArgument : "expr" "false"
	/// @DnDArgument : "var" "nextShotReady"
	nextShotReady = false;

	/// @DnDAction : YoYo Games.Instances.Create_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 651A52B6
	/// @DnDParent : 39B424A3
	/// @DnDArgument : "xpos_relative" "1"
	/// @DnDArgument : "ypos_relative" "1"
	/// @DnDArgument : "var" "bullet"
	/// @DnDArgument : "var_temp" "1"
	/// @DnDArgument : "objectid" "o_bullet"
	/// @DnDSaveInfo : "objectid" "o_bullet"
	var bullet = instance_create_layer(x + 0, y + 0, "Instances", o_bullet);

	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 1327F30D
	/// @DnDParent : 39B424A3
	/// @DnDArgument : "code" "/// Set bullet properties$(13_10)bullet.direction = point_direction(x, y, mouse_x, mouse_y);$(13_10)bullet.speed = 7;$(13_10)bullet.image_angle = 270+point_direction(x, y, mouse_x, mouse_y);"
	/// Set bullet properties
	bullet.direction = point_direction(x, y, mouse_x, mouse_y);
	bullet.speed = 7;
	bullet.image_angle = 270+point_direction(x, y, mouse_x, mouse_y);

	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 15F0E542
	/// @DnDParent : 39B424A3
	/// @DnDArgument : "soundid" "sfx_blaster1"
	/// @DnDSaveInfo : "soundid" "sfx_blaster1"
	audio_play_sound(sfx_blaster1, 0, 0, 1.0, undefined, 1.0);}