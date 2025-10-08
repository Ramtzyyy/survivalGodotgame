# Place your background music file (e.g., bgm.ogg) in the art/environment or a new sounds/ folder.
# This script should be attached to an AudioStreamPlayer node in your world.tscn scene.
extends AudioStreamPlayer

var looping: bool = false

func _ready():
	stream_paused = false
	looping = true
	play()
