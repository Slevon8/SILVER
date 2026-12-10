extends Node3D

@onready var player = get_tree().get_first_node_in_group("player")

func _on_enter_bush_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.disable_move()
		AudioManager.play_sound_effect(preload("res://Audio/SFX/SE_tree_rustle.ogg"), 1, 0)
		SceneLoader.load_scene("res://Scenes/Levels/ep_1_abandoned_house_1.tscn")
