extends OmniLight3D


@export var min_energy = 1.0
@export var max_energy = 2.0
@export var flicker_speed = 15.0

var time_passed = 0.0
var noise = FastNoiseLite.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	noise.seed = randi()
	noise.frequency = 0.3


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_passed += delta * flicker_speed
	var noise_val = (noise.get_noise_1d(time_passed) + 1.0) * 0.5
	light_energy = lerp(min_energy, max_energy, noise_val)
