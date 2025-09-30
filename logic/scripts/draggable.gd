extends Node2D

var dragging = false

func _on_area_2d_mouse_entered():
	pass

func _on_area_2d_mouse_exited():
	pass
	
func _process(delta: float) -> void:
	if dragging:
		global_position = global_position.lerp(get_viewport().get_mouse_position(), 0.5)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("click"):
		if !dragging:
			dragging = true
		else:
			dragging = false
			_snap_to_grid()

func _snap_to_grid():
	var areas = $Area2D.get_overlapping_areas()
	var nearest_position = null
	var min_distance = INF
	
	for area in areas:
		var distance = global_position.distance_to(area.global_position)
		if distance < min_distance:
			min_distance = distance
			nearest_position = area.global_position
	
	if nearest_position:
		global_position = nearest_position
