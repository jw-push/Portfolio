extends CharacterBody3D

#Code teilweise von Brackeys Tutorial, teilweise von https://www.youtube.com/watch?v=egedSO9vWH4
@export var look_speed : float = 0.002

const SPEED = 5.0

var mouse_captured : bool = false
var look_rotation : Vector2
var currentvel = Vector3.ZERO

@onready var head: Node3D = $Head
@onready var ray_cast: RayCast3D = $Head/RayCast3D

func _ready() -> void:
	look_rotation.y = rotation.y
	look_rotation.x = head.rotation.x
	
func _unhandled_input(event: InputEvent) -> void:
	# Mouse capturing
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		capture_mouse()
	if Input.is_key_pressed(KEY_ESCAPE):
		release_mouse()
	
	# Look around
	if mouse_captured and event is InputEventMouseMotion:
		rotate_look(event.relative)
	
func rotate_look(rot_input : Vector2):
	look_rotation.x -= rot_input.y * look_speed
	look_rotation.x = clamp(look_rotation.x, deg_to_rad(-85), deg_to_rad(85))
	look_rotation.y -= rot_input.x * look_speed
	transform.basis = Basis()
	rotate_y(look_rotation.y)
	head.transform.basis = Basis()
	head.rotate_x(look_rotation.x)	
	
func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	if Input.is_action_pressed("interact"):
		interact()

func capture_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	mouse_captured = true

func release_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	mouse_captured = false


func interact():
	print("interact pressed")
	if ray_cast.is_colliding():
		var collider = ray_cast.get_collider()
		if collider.is_in_group("speech bubble"):
			collider = ray_cast.get_collider().get_parent().get_parent() # komplett Arsch aber geht
			collider.play_audio()
