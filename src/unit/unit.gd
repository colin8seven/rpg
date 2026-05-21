class_name Unit extends Node2D

@export var data : UnitData

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D

var hp : int
var mp : int
#var statuses = Array(Status)

func _ready() -> void:
	hp = data.stats["max_health"]
	mp = data.stats["max_mana"]
