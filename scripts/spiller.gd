extends CharacterBody3D

const FART = 3.0
const MUS_FOLSOMHET = 0.003

@onready var kamera = $Camera3D

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * MUS_FOLSOMHET)
		kamera.rotate_x(-event.relative.y * MUS_FOLSOMHET)
		kamera.rotation.x = clamp(kamera.rotation.x, -1.4, 1.4)
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

	var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var retning = (transform.basis * Vector3(input.x, 0, input.y)).normalized()
	velocity.x = retning.x * FART
	velocity.z = retning.z * FART
	move_and_slide()
