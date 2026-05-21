class_name UnitPortrait extends VBoxContainer

var unit : Unit = null

@onready var name_label : ProgressBar = $NameLabel
@onready var texture_rect : TextureRect = $TextureRect
@onready var hp_bar : ProgressBar = $HealthBar
@onready var mp_bar : ProgressBar = $ManaBar
#var st_bar : ProgressBar = $StaminaBar
@onready var status : FlowContainer = $StatusAilments

func add_unit(unit_in : Unit) -> void:
	unit = unit_in

func refresh() -> void:
	if unit:
		name_label.text = unit.tag
		texture_rect.texture = unit.portrait_texture
	
		hp_bar.max_value = unit.hp
		hp_bar.value = unit.hp
	
		mp_bar.max_value = unit.mp
		mp_bar.value = unit.mp
