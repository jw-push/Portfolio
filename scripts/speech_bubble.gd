extends Node3D
class_name SpeechBubble

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var stream : AudioStream
@onready var cooldown: Timer = $Cooldown

var on_cooldown : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if stream:
		audio_stream_player.stream = stream


func play_audio():
	if on_cooldown:
		return
	if audio_stream_player.playing:
		stop_audio()
		start_cooldown()
		return
	audio_stream_player.play()
	animation_player.play("Idle")
	start_cooldown()


func _on_audio_stream_player_finished() -> void:
	animation_player.stop()


func stop_audio():
	animation_player.stop()
	audio_stream_player.stop()


func _on_cooldown_timeout() -> void:
	on_cooldown = false


func start_cooldown():
	cooldown.start()
	on_cooldown = true
