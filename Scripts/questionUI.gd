extends CanvasLayer
class_name QuestionUI

@export var questions: Array[Question] = []
@export var question_text: RichTextLabel
@export var answer_holder: Control 

signal questions_finished
signal ready_for_question

var answer_obj = preload("res://Scenes/answer_choice.tscn")

func _ready() -> void:
	next_question()

func next_question() -> void:
	var current_question = questions.pop_front()
	if current_question:
		question_text.text = current_question.question_string
		add_answers(current_question.answers)
	else:
		emit_signal("questions_finished")

func add_answers(answers: Array[Answer]) -> void:
	for a in answers:
		var new_child = answer_obj.instantiate()
		new_child.init(a)
		new_child.connect("question_answered", reset_question)
		answer_holder.add_child(new_child)

func reset_question() -> void:
	question_text.text = ""
	emit_signal("ready_for_question")
