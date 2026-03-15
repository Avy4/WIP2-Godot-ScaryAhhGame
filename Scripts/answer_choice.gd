extends Control
class_name AnswerChoice

const FADE_TIME: int = 5
# 1152 x 648, each answer is 160 x 160
const FROM_H: int = 200
const TO_H: int = 952
const FROM_V: int = 200
const TO_V: int = 448
var answer: Answer

signal question_answered

@export_group("Children")
@export var answer_button: TextureButton
@export var answer_text: Label
@export var timer_before_enter: Timer
@export var timer_before_exit: Timer

func _ready() -> void:
	add_to_group("Answer")
	self.modulate.a = 0
	
	# Figure out how to make them not overlap
	self.set_position(Vector2(randf_range(FROM_H, TO_H), randf_range(FROM_V, TO_V)))
	answer_button.disabled = true
	answer_text.text = answer.answer_string
	init_timers()
	
func init(a: Answer) -> void:
	if a:
		answer = a

func init_timers() -> void:
	timer_before_enter.wait_time = answer.time_before_fade_in
	timer_before_exit.wait_time = answer.time_before_fade_out
	timer_before_enter.start()

func _on_timer_before_enter_timeout() -> void:
	var fade_in = get_tree().create_tween()
	fade_in.tween_property(self, "modulate:a", 1, round(FADE_TIME/2))
	fade_in.tween_callback(self.fade_in_finished)

func fade_in_finished() -> void:
	answer_button.disabled = false
	if !answer.is_infinite:
		timer_before_exit.start()

func _on_timer_before_exit_timeout() -> void:
	var fade_out = get_tree().create_tween()
	fade_out.tween_property(self, "modulate:a", 0, FADE_TIME).set_ease(Tween.EASE_OUT)
	fade_out.tween_callback(self.queue_free)

func _on_answer_button_pressed() -> void:
	GlobalVars.global_morality_value += answer.morality_value
	print(GlobalVars.global_morality_value)
	emit_signal("question_answered")
	get_tree().call_group("Answer", "clear")

func clear() -> void:
	queue_free()

func _on_overlap_check_area_entered(area: Area2D) -> void:
	if (area.get_parent().is_in_group("Answer")):
		self.set_position(Vector2(randf_range(FROM_H, TO_H), randf_range(FROM_V, TO_V)))
