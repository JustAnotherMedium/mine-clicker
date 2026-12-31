extends Spawner

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	var target: Test_Target = target_interface.instantiate()
	targets.add_child(target)
	target.position = Vector3(randf_range(-x_area / 2, x_area / 2), randf_range(-y_area / 2, y_area / 2), 0.0)
	target.report_click.connect(_report_score)
	

	
