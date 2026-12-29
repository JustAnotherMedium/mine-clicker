extends Node3D

@export var x_area: float
@export var y_area: float
@export var speed: float

@export var spawn_timer: Timer
@export var targets: Node3D

@export var target_interface: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.wait_time = spawn_timer.wait_time / speed


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	var target: Node3D = target_interface.instantiate()
	targets.add_child(target)
	target.position = Vector3(randf_range(-x_area / 2, x_area / 2), randf_range(-y_area / 2, y_area / 2), 0.0)
