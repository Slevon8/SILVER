extends Control

@onready var main_buttons: VBoxContainer = $MainButtons
@onready var play_button: Button = $MainButtons/PlayButton
@onready var options_button: Button = $MainButtons/OptionsButton
@onready var quit_button: Button = $MainButtons/QuitButton

@onready var play_panel: Panel = $PlayPanel
@onready var episode_background: TextureRect = $PlayPanel/EpisodeBackground
@onready var final_play_button: Button = $PlayPanel/Panel/FinalPlayButton
@onready var play_back_button: Button = $PlayPanel/Panel/PlayBackButton

var selected_episode := 2
@onready var episode_number: Label = $PlayPanel/VBoxContainer/EpisodeNumber
@onready var episode_title: Label = $PlayPanel/VBoxContainer/EpisodeTitle

@onready var options_panel: Panel = $OptionsPanel
@onready var back_button: Button = $OptionsPanel/BackButton
@onready var apply_button: Button = $OptionsPanel/ApplyButton
@onready var music_slider: HSlider = $OptionsPanel/SliderContainer/MusicContainer/MusicSlider
@onready var sfx_slider: HSlider = $OptionsPanel/SliderContainer/SFXContainer/SFXSlider
@onready var fullscreen_button: CheckButton = $OptionsPanel/FullscreenButton

var music_bus_index = AudioServer.get_bus_index("Music")
var sfx_bus_index = AudioServer.get_bus_index("SFX")

func ready():
	main_buttons.show()
	play_button.disabled = false
	options_button.disabled = false
	quit_button.disabled = false

	play_panel.hide()
	final_play_button.disabled = true
	play_back_button.disabled = true

	options_panel.hide()
	back_button.disabled = true
	apply_button.disabled = true
	music_slider.editable = false
	sfx_slider.editable = false
	fullscreen_button.disabled = true

func _on_play_button_pressed() -> void:
	$Background.hide()
	$Title.hide()
	main_buttons.hide()
	play_button.disabled = true
	options_button.disabled = true
	quit_button.disabled = true

	play_panel.show()
	final_play_button.disabled = false
	play_back_button.disabled = false

func _on_options_button_pressed() -> void:
	play_button.disabled = true
	options_button.disabled = true
	quit_button.disabled = true

	options_panel.show()
	back_button.disabled = false
	apply_button.disabled = false
	music_slider.editable = true
	sfx_slider.editable = true
	fullscreen_button.disabled = false

	music_slider.value = AudioServer.get_bus_volume_db(music_bus_index)
	sfx_slider.value = AudioServer.get_bus_volume_db(sfx_bus_index)

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_back_button_pressed() -> void:
	play_button.disabled = false
	options_button.disabled = false
	quit_button.disabled = false

	options_panel.hide()
	back_button.disabled = true
	apply_button.disabled = true
	music_slider.editable = false
	sfx_slider.editable = false
	fullscreen_button.disabled = true

func _on_apply_button_pressed() -> void:
	AudioServer.set_bus_volume_db(music_bus_index, music_slider.value)
	AudioServer.set_bus_volume_db(sfx_bus_index, sfx_slider.value)

func _on_fullscreen_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_final_play_button_pressed() -> void:
	match selected_episode:
		1:
			SceneLoader.load_scene("res://Scenes/episode_1_intro_cutscene.tscn")
		2:
			SceneLoader.load_scene("res://Scenes/world.tscn")

func _on_play_back_button_pressed() -> void:
	$Background.show()
	$Title.show()
	main_buttons.show()
	play_button.disabled = false
	options_button.disabled = false
	quit_button.disabled = false

	play_panel.hide()
	final_play_button.disabled = true
	play_back_button.disabled = true

func _process(delta: float) -> void:
	if selected_episode == 1:
		episode_number.text = "EPISODE 1"
		episode_title.text = "A quiet tempest"
	if selected_episode == 2:
		episode_number.text = "EPISODE 2"
		episode_title.text = "Finding comfort"
	if selected_episode == 3:
		episode_number.text = "EPISODE 3"
		episode_title.text = "Ride like the wind"
	if selected_episode == 4:
		episode_number.text = "EPISODE 4"
		episode_title.text = "Everything you've 
		ever dreamed"

func _on_one_button_pressed() -> void:
	selected_episode = 1

func _on_two_button_pressed() -> void:
	selected_episode = 2

func _on_three_button_pressed() -> void:
	selected_episode = 3

func _on_four_button_pressed() -> void:
	selected_episode = 4

func _on_right_pressed() -> void:
	$PlayPanel/Episodes.hide()
	$PlayPanel/Episodes2.show()

func _on_left_pressed() -> void:
	$PlayPanel/Episodes.show()
	$PlayPanel/Episodes2.hide()

func _on_play_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_options_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_quit_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_one_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_two_button_mouse_entered() -> void:
	pass
	#AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_three_button_mouse_entered() -> void:
	pass
	#AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_four_button_mouse_entered() -> void:
	pass
	#AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_final_play_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_play_back_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_back_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
func _on_apply_button_mouse_entered() -> void:
	AudioManager.play_sound_effect(preload("res://Audio/SFX/button_hover.wav"), randf_range(0.9, 1.1), 0)
