extends Area3D

var damage := -30
var intercourse := false

@onready var player = get_tree().get_first_node_in_group("player")

func _process(_delta: float) -> void:
	if intercourse and player.i_frame_timer.is_stopped():
		player.hit(damage)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		intercourse = true

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		intercourse = false
