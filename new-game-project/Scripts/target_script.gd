class_name Target_Base

extends Area3D

# Nodes
@export var behaviour: Timer
@export var color: Color
@export var mesh: MeshInstance3D

# Parameters
@export var grow_time: float
@export var wait_time: float
@export var fade_time: float


@export var base_size: float
@export var grow_size: float
@export var fade_size: float
const height = 0.001

# 0 - load, 1 - grow, 2 - wait, 3 - fade
var state: int
var material: StandardMaterial3D

signal clicked(score: float)
signal faded

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale = Vector3(base_size, base_size, base_size)
	
	material = StandardMaterial3D.new()
	# these two may be changed with models
	material.albedo_color = color
	material.metallic = 0.8
	material.transparency =BaseMaterial3D.TRANSPARENCY_ALPHA # but this step is very important
	mesh.material_override = material # this is to give each instance its own material so that the fade effect doesnt copy to everything else
	state = 0
	behaviour.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match(state):
		0:
			pass
		1:
			var size = lerp(grow_size, base_size, behaviour.time_left / grow_time)
			scale = Vector3(size, size, size)
		2:
			pass
		3:
			var size = lerp(fade_size, grow_size, behaviour.time_left / fade_time)
			scale = Vector3(size, size, size)
			material.albedo_color.a = lerp(0.0, 1.0, behaviour.time_left / fade_time)
		4:
			pass


func _on_behaviour_timeout() -> void:
	match(state):
		0:
			state = 1
			behaviour.wait_time = grow_time
			behaviour.start()
		1:
			state = 2
			behaviour.wait_time = wait_time
			behaviour.start()
		2:
			state = 3
			behaviour.wait_time = fade_time
			behaviour.start()
		3:
			state = 4
			faded.emit()

func _input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	var eventMouse = event as InputEventMouseButton
	if (eventMouse != null and eventMouse.button_index == MOUSE_BUTTON_LEFT and eventMouse.pressed):
		var dist = global_position.distance_to(event_position)
		var score = 0
		if (state == 1 or state == 2):
			if (dist <= 0.5 * base_size):
				score = 1.5
			else:
				score = 1
		else:
			score = 0.75
		
		clicked.emit(score) 
		
