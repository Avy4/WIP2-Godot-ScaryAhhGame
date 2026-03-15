extends Resource

class_name Answer
@export_group("Fillable")
@export var answer_string: String = ""
@export var morality_value: int = 0
@export var is_infinite: bool = false
@export_subgroup("Time Controls")
@export var time_before_fade_in: float = 1
@export var time_before_fade_out: float = 1
