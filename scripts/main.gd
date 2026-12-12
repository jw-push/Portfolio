extends Node3D

@onready var speaker_bar: AudioStreamPlayer3D = $Barkeeping/SpeakerBar
@onready var speaker_bar_2: AudioStreamPlayer3D = $Barkeeping/SpeakerBar2
@onready var speaker_hl_2: AudioStreamPlayer3D = $HalfLife2/SpeakerHL2
@onready var speaker_hl_22: AudioStreamPlayer3D = $HalfLife2/SpeakerHL22
@onready var speaker_kohmi: AudioStreamPlayer3D = $Kohmi/SpeakerKohmi
@onready var speaker_kohmi_2: AudioStreamPlayer3D = $Kohmi/SpeakerKohmi2
@onready var speaker_gj: AudioStreamPlayer3D = $"Game Jam/SpeakerGJ"
@onready var speaker_gd: AudioStreamPlayer3D = $"Game Design/SpeakerGD"

@onready var roof: MeshInstance3D = $World/Roof


@onready var collision_bar: CollisionShape3D = $AudioTrigger/TriggerBarkeeping/CollisionShape3D
@onready var collision_hl2: CollisionShape3D = $AudioTrigger/TriggerHL2/CollisionShape3D
@onready var collision_kohmi: CollisionShape3D = $AudioTrigger/TriggerKohmi/CollisionShape3D
@onready var collision_gd: CollisionShape3D = $AudioTrigger/TriggerGameDesign/CollisionShape3D
@onready var collision_gj: CollisionShape3D = $AudioTrigger/TriggerGameJam/CollisionShape3D
@onready var collision_end: CollisionShape3D = $AudioTrigger/TriggerEnd/CollisionShape3D



const VOLUME = -30.0
const VOLUE_ZERO = -80.0

func _ready() -> void:
	roof.visible = true



func _on_trigger_barkeeping_body_entered(body: Node3D) -> void:
	collision_bar.disabled = true
	
	print("barkeeping trigger false")
	var tween = get_tree().create_tween()
	var tween2 = get_tree().create_tween()
	
	tween.tween_property(speaker_bar, "volume_db", VOLUME, 1.0)
	tween2.tween_property(speaker_bar_2, "volume_db", VOLUME, 1.0)
	await tween.finished
	print("barkeeping trigger true")
	collision_bar.disabled = false


func _on_trigger_hl_2_body_entered(body: Node3D) -> void:
	collision_hl2.disabled = true
	
	var tween = get_tree().create_tween()
	var tween2 = get_tree().create_tween()
	
	#check from which room the player is coming
	if speaker_hl_2.volume_db == -20.0:
		tween.tween_property(speaker_bar, "volume_db", VOLUME, 1.0)
		tween2.tween_property(speaker_bar_2, "volume_db", VOLUME, 1.0)
		
		tween.tween_property(speaker_hl_2, "volume_db", VOLUE_ZERO, 1.0)
		tween2.tween_property(speaker_hl_22, "volume_db", VOLUE_ZERO, 1.0)
	
	else:
		tween.tween_property(speaker_hl_2, "volume_db", -20.0, 1.0)
		tween2.tween_property(speaker_hl_22, "volume_db", -20.0, 1.0)
		
		tween.tween_property(speaker_bar, "volume_db", VOLUE_ZERO, 1.0)
		tween2.tween_property(speaker_bar_2, "volume_db", VOLUE_ZERO, 1.0)
	
	await tween.finished
	collision_hl2.disabled = false



func _on_trigger_kohmi_body_entered(body: Node3D) -> void:
	collision_kohmi.disabled = true
	
	var tween = get_tree().create_tween()
	var tween2 = get_tree().create_tween()
	
	if speaker_kohmi.volume_db == -30.0:
		tween.tween_property(speaker_hl_2, "volume_db", -20.0, 1.0)
		tween2.tween_property(speaker_hl_22, "volume_db", -20.0, 1.0)
		
		tween.tween_property(speaker_kohmi, "volume_db", VOLUE_ZERO, 1.0)
		tween2.tween_property(speaker_kohmi_2, "volume_db", VOLUE_ZERO, 1.0)
	
	else:
		tween.tween_property(speaker_kohmi, "volume_db", VOLUME, 1.0)
		tween2.tween_property(speaker_kohmi_2, "volume_db", VOLUME, 1.0)
		
		tween.tween_property(speaker_hl_2, "volume_db", VOLUE_ZERO, 1.0)
		tween2.tween_property(speaker_hl_22, "volume_db", VOLUE_ZERO, 1.0)
	
	await tween.finished
	collision_kohmi.disabled = false


func _on_trigger_game_design_body_entered(body: Node3D) -> void:
	collision_gd.disabled = true
	
	var tween = get_tree().create_tween()
	var tween2 = get_tree().create_tween()
	
	if speaker_gd.volume_db == -30.0:
		tween.tween_property(speaker_gd, "volume_db", -80.0, 1.0)
		
		tween.tween_property(speaker_kohmi, "volume_db", VOLUME, 1.0)
		tween2.tween_property(speaker_kohmi_2, "volume_db", VOLUME, 1.0)
	
	else:
		tween.tween_property(speaker_gd, "volume_db", VOLUME, 1.0)
	
		tween.tween_property(speaker_kohmi, "volume_db", VOLUE_ZERO, 1.0)
		tween2.tween_property(speaker_kohmi_2, "volume_db", VOLUE_ZERO, 1.0)
	
	await tween.finished
	collision_gd.disabled = false


func _on_trigger_game_jam_body_entered(body: Node3D) -> void:
	collision_gj.disabled = true
	
	var tween = get_tree().create_tween()
	
	if speaker_gj.volume_db == -30.0:
		tween.tween_property(speaker_gj, "volume_db", VOLUE_ZERO, 1.0)
	
		tween.tween_property(speaker_gd, "volume_db", VOLUME, 1.0)
	
	else:
		tween.tween_property(speaker_gj, "volume_db", VOLUME, 1.0)
		
		tween.tween_property(speaker_gd, "volume_db", VOLUE_ZERO, 1.0)
	
	await tween.finished
	collision_gj.disabled = false


func _on_trigger_end_body_entered(body: Node3D) -> void:
	collision_end.disabled = true
	
	var tween = get_tree().create_tween()
	
	if speaker_gj.volume_db == -80.0:
		tween.tween_property(speaker_gj, "volume_db", VOLUME, 1.0)
	
	else:
		tween.tween_property(speaker_gj, "volume_db", VOLUE_ZERO, 1.0)
	
	await tween.finished
	collision_end.disabled = false
