extends Control

signal new_screen(new_state)
@onready var scroll_container: ScrollContainer = $ScrollContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_stats_screen_button_pressed() -> void:
	new_screen.emit(4)
