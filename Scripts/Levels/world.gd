extends Node3D

func _on_pistol_pickup_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		$PistolPickup.queue_free()
		SaveFile.unlocked_weapons.append("pistol")
		body.swap_weapon("pistol")
