class_name Test_Target

extends Node3D

@export var target: Target_Obj

signal report_click(score: float)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	target.clicked.connect(_on_target_clicked)
	target.faded.connect(_on_target_faded)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_target_clicked(score: float) -> void:
	report_click.emit(score)
	queue_free()

func _on_target_faded() -> void:
	report_click.emit(0.0)
	queue_free()
