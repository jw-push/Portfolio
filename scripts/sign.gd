extends MeshInstance3D

@export var text : String = "Test"
@onready var label_3d: Label3D = $Label3D
@onready var text_mesh: MeshInstance3D = $TextMesh

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_3d.text = text
	
	var custom_mesh = TextMesh.new()
	var text_material = StandardMaterial3D.new()
	
	text_material.emission_enabled = true
	text_material.emission = Color(1.0, 1.0, 1.0)
	custom_mesh.text = text
	#custom_mesh.surface_set_material(1, text_material)
	
	text_mesh.mesh = custom_mesh
