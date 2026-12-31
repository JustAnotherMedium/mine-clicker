class_name Score_Keeper

extends Control

@export var spawner: Spawner

@export var label: Label

var total_score: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawner.report_score.connect(_add_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func _add_score(score: float) -> void:
	total_score += score
	label.text = "Score: " + str(total_score)
	
	
