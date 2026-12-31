class_name Spawner

extends Node3D

@export var x_area: float
@export var y_area: float
@export var speed: float

@export var spawn_timer: Timer
@export var targets: Node3D

@export var target_interface: PackedScene

signal report_score(score: float)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.wait_time = spawn_timer.wait_time / speed

func _report_score(score: float) -> void:
	print(score)
	report_score.emit(score)
