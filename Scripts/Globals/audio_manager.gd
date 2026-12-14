extends Node3D

func play_sound_effect(sound: AudioStream, pitch: float, S_position):
	var audio_player

	if S_position is Vector3: audio_player = AudioStreamPlayer3D.new()
	else: audio_player = AudioStreamPlayer.new()

	add_child(audio_player)

	audio_player.bus = "SFX"
	audio_player.stream = sound
	audio_player.pitch_scale = pitch
	if audio_player is AudioStreamPlayer3D: audio_player.position = S_position

	audio_player.finished.connect(audio_player.queue_free)

	audio_player.play()

func play_music(sound: AudioStream, pitch: float):
	var audio_player = AudioStreamPlayer.new()

	add_child(audio_player)

	audio_player.bus = "Music"
	audio_player.stream = sound
	audio_player.pitch_scale = pitch

	audio_player.finished.connect(audio_player.queue_free)

	audio_player.play()

func delete_all_sounds():
	for child in get_children():
		child.queue_free()
