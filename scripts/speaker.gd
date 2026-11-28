extends AudioStreamPlayer3D

@export var audio: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if audio:
		stream = audio
	#audio_stream_player_3d.looping = true
	play()
