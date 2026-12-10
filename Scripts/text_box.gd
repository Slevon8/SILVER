extends CanvasLayer

var read_rate := 0.035
const ASSIGNED_KEY := "jump"

@onready var textbox_container: MarginContainer = $TextboxContainer
@onready var start_symbol: Label = $TextboxContainer/Panel/MarginContainer/HBoxContainer/Start
@onready var label: Label = $TextboxContainer/Panel/MarginContainer/HBoxContainer/Label
@onready var end_symbol: Label = $TextboxContainer/Panel/MarginContainer/HBoxContainer/End

enum State {
	READY,
	READING,
	FINISHED
}

var current_state = State.READY
var text_queue = []

func _ready() -> void:
	hide_textbox()

func _process(delta: float) -> void:
	match current_state:
		State.READY:
			if !text_queue.is_empty():
				display_text()
		State.READING:
			if Input.is_action_just_pressed(ASSIGNED_KEY):
				pass
				#label.visible_characters = -1
				#end_symbol.text = "v"
				#change_state(State.FINISHED)
		State.FINISHED:
			if Input.is_action_just_pressed(ASSIGNED_KEY):
				change_state(State.READY)
				hide_textbox()

func queue_text(next_text):
	text_queue.push_back(next_text)

func hide_textbox():
	start_symbol.text = ""
	end_symbol.text = ""
	label.text = ""
	textbox_container.hide()

func show_textbox():
	start_symbol.text = "* "
	textbox_container.show()

func display_text():
	var next_text = text_queue.pop_front()
	label.text = next_text
	label.visible_characters = 1
	change_state(State.READING)
	show_textbox()
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(label, "visible_characters", len(next_text), len(next_text) * read_rate).from(0)
	tween.connect("finished", on_tween_finished)

func on_tween_finished():
	end_symbol.text = "v"
	change_state(State.FINISHED)

func change_state(next_state):
	current_state = next_state
	match current_state:
		State.READY:
			print("Changing state to ready!")
		State.READING:
			print("Changing state to reading!")
		State.FINISHED:
			print("Changing state to finished!")
