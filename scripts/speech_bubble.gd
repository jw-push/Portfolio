extends Node3D
class_name SpeechBubble

@onready var rig: Node3D = $RayCast3D/Rig
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var stream : AudioStream

var player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var players : Array = get_tree().get_nodes_in_group("player")
	player = players[0]
	
	if stream:
		audio_stream_player.stream = stream


func play_audio():
	if audio_stream_player.playing:
		return
	audio_stream_player.play()
	animation_player.play("Idle")


func _on_audio_stream_player_finished() -> void:
	animation_player.stop()
