extends Node2D

@onready var gaster: Sprite2D = $CanvasLayer/Gaster

func _ready() -> void:
	AudioManager.play_music(preload("res://Audio/Music/Gaster's Waltz.mp3"), 1)
	await get_tree().create_timer(4).timeout
	TextBox.read_rate = 0.035
	TextBox.queue_text("After all this time...")
	await get_tree().create_timer(len("After all this time...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	gaster.modulate = Color(1.0, 1.0, 1.0, 0.0)
	gaster.show()
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(gaster, "modulate", Color(1.0, 1.0, 1.0, 0.11), 3)
	await tween.finished
	TextBox.queue_text("It seems you want to return to the realm of imagination.")
	await get_tree().create_timer(len("It seems you want to return to the realm of imagination.") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	await get_tree().create_timer(1).timeout
	TextBox.queue_text("Then...")
	await get_tree().create_timer(len("Then...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	TextBox.queue_text("A new world shall be created.")
	await get_tree().create_timer(len("A new world shall be created.") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	await get_tree().create_timer(0.5).timeout
	TextBox.queue_text("A new string of events will unfold.")
	await get_tree().create_timer(len("A new string of events will unfold.") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	TextBox.queue_text("The key players are to stay the same.")
	await get_tree().create_timer(len("The key players are to stay the same.") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	await get_tree().create_timer(2).timeout
	TextBox.queue_text("The nature of this very story is shrouded in darkness...")
	await get_tree().create_timer(len("The nature of this very story is shrouded in darkness...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	TextBox.queue_text("But, it shall begin on a lighter note...")
	await get_tree().create_timer(len("But, it shall begin on a lighter note...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	await get_tree().create_timer(1).timeout
	TextBox.queue_text("Our main character...")
	await get_tree().create_timer(len("Our main character...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	TextBox.queue_text("Who is fated to save the world...")
	await get_tree().create_timer(len("Who is fated to save the world...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	TextBox.queue_text("I wonder who that could be?")
	await get_tree().create_timer(len("I wonder who that could be?") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	$CanvasLayer/BenjoButton.show()
	$CanvasLayer/AzizButton.show()
	$CanvasLayer/AmarButton.show()

func _on_benjo_button_pressed() -> void:
	$CanvasLayer/BenjoButton.hide()
	$CanvasLayer/AzizButton.hide()
	$CanvasLayer/AmarButton.hide()
	TextBox.queue_text("Hehe...")
	await get_tree().create_timer(len("Hehe...") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	AudioManager.delete_all_sounds()
	gaster.modulate = Color(1.0, 1.0, 1.0, 1.0)
	$CanvasLayer/Gaster/Eye.show()
	$CanvasLayer/Gaster/Eye2.show()
	TextBox.read_rate = 0.11
	TextBox.queue_text("Since when was that your choice to make?")
	await get_tree().create_timer(len("Since when was that your choice to make?") * TextBox.read_rate).timeout
	while !Input.is_action_just_pressed(TextBox.ASSIGNED_KEY): await get_tree().process_frame
	AudioManager.play_sound_effect(preload("res://Audio/SFX/Ruins Door.mp3"), 1, 0)
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property($CanvasLayer/ColorRect2, "modulate", Color(1.0, 1.0, 1.0, 1.0), 4)
	await tween.finished
	await get_tree().create_timer(2).timeout
	SceneLoader.load_scene("res://Scenes/Levels/ep_1_level_1.tscn")
