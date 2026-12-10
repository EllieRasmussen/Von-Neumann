extends Panel

@export var hover_panel: Panel

@export var property_to_alter: String:
	set(new_val):
		property_to_alter = new_val
		
var sample_delta: float = 0.1
@export var max_upgrades: int = 1

@export var curve: Curve

@export var property_name: String:
	set(new_val):
		property_name = new_val
		
var current_sample: float = 0:
	set(new_val):
		current_sample = new_val
		
var next_sample: float = 1:
	set(new_val):
		next_sample = new_val
		
@export var unit: String:
	set(new_val):
		unit = new_val

func _on_mouse_entered() -> void:
	print("boer")
	hover_panel.visible = true


func _on_mouse_exited() -> void:
	hover_panel.visible = false
