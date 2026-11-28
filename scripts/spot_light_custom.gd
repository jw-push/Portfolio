extends SpotLight3D

@onready var light_bulb: MeshInstance3D = $LightBulb

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var material : Material = StandardMaterial3D.new()
	#var material : Material = light_bulb.get_active_material(0)
	material.emission_enabled = true
	material.emission = light_color
	light_bulb.set_surface_override_material(0, material)
	print(str(material.emission))	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
