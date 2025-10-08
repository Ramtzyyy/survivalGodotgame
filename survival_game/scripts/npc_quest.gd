extends Control

signal quest_menu_closed

var quest1_active = false
var quest1_completed = false
var stick = 0

var quest2_active = false
var quest2_completed = false
var apples = 0

var quest3_active = false
var quest3_completed = false
var slimes = 0

func _process(_delta):
	if quest1_active:
		if stick >= 3:
			print("quest 1 completed")
			quest1_active = false
			quest1_completed = true
			play_finished_quest1_anim()
	if quest2_active:
		if apples >= 3:
			print("quest 2 completed")
			quest2_active = false
			quest2_completed = true
			play_finished_quest2_anim()
	if quest3_active:
		if slimes >= 5:
			print("quest 3 completed")
			quest3_active = false
			quest3_completed = true
			play_finished_quest_anim()

func quest1_chat():
	$quest1_ui.visible = true

func next_quest():
	if quest1_active:
		$ongoing_quest.visible = true
		$ongoing_quest/Text.text = "Find 3 sticks and store it to your Inventory."
		await get_tree().create_timer(3).timeout
		$ongoing_quest.visible = false
	elif quest2_active:
		$ongoing_quest.visible = true
		$ongoing_quest/Text.text = "Pick up 3 apples and store in your Inventory."
		await get_tree().create_timer(3).timeout
		$ongoing_quest.visible = false
	elif quest3_active:
		$ongoing_quest.visible = true
		$ongoing_quest/Text.text = "Kill 5 Enemy Slimes and store it in your Inventory."
		await get_tree().create_timer(3).timeout
		$ongoing_quest.visible = false
	elif !quest1_active and !quest1_completed:
		quest1_chat()
	elif quest1_completed and !quest2_active and !quest2_completed:
		quest2_chat()
	elif quest2_completed and !quest3_active and !quest3_completed:
		quest3_chat()
	else:
		$no_quest.visible = true
		await get_tree().create_timer(3).timeout
		$no_quest.visible = false

func _on_yes_button_1_pressed():
	$quest1_ui.visible = false
	quest1_active = true
	stick = 0
	emit_signal("quest_menu_closed")

func quest2_chat():
		$quest2_ui2.visible = true
		
func _on_yes_button_2_pressed():
	$quest2_ui2.visible = false
	quest2_active = true
	apples = 0
	emit_signal("quest_menu_closed")

func quest3_chat():
	$quest3_ui3.visible = true
	

func _on_yes_button_3_pressed():
	$quest3_ui3.visible = false
	quest3_active = true
	slimes = 0
	emit_signal("quest_menu_closed")

func _on_no_button_1_pressed():
	$quest1_ui.visible = false
	quest1_active = false
	stick = 0
	emit_signal("quest_menu_closed")

func _on_no_button_2_pressed():
	if $quest2_ui2:
		$quest2_ui2.visible = false
	else:
		print("Error: quest2_ui node not found")
	quest2_active = false
	apples = 0
	emit_signal("quest_menu_closed")

func _on_no_button_3_pressed():
	if $quest3_ui:
		$quest3_ui.visible = false
	else:
		print("Error: quest3_ui node not found")
	quest3_active = false
	slimes = 0
	emit_signal("quest_menu_closed")

func stick_collected():
	stick += 1
	print("stick for quest")

func apple_collected():
	apples += 1
	print("apple for quest")

func slime_collected():
	slimes += 1
	print("slime for quest")

func play_finished_quest1_anim():
	$finished_quest1.visible = true
	await get_tree().create_timer(3).timeout
	$finished_quest1.visible = false

func play_finished_quest2_anim():
	$finished_quest2.visible = true
	await get_tree().create_timer(3).timeout
	$finished_quest2.visible = false

func play_finished_quest_anim():
	$finished_quest.visible = true
	await get_tree().create_timer(3).timeout
	$finished_quest.visible = false
