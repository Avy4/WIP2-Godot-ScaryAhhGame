extends Node
class_name GameManager

@export var question_ui: QuestionUI

func _ready() -> void:
	question_ui.connect("questions_finished", end_game)
	question_ui.connect("ready_for_question", update_status)

func update_status() -> void:
	# Interviewer picture gets updated here based on your morality meter
	# Also play whatever dialogue is needed
	question_ui.next_question()

func end_game() -> void:
	# Game ends and you get whatever ending that you get based on your meter
	pass
