extends Node2D

# Main game script for Survival Game

func _ready():
	print("Survival Game Started!")
	
func _process(_delta):
	if Input.is_action_just_pressed("ui_accept"):
		print("Game started - Space pressed!")
