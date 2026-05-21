class_name BattleUI extends Control

@onready var party_portraits : Array = $PartyPortraits.get_children()
@onready var enemy_portraits : Array = $EnemyPortraits.get_children()

var battle : Battle

func populate_portraits() -> void:
	var i = 0
	for unit in battle.party:
		party_portraits[i] = unit.data.portrait_texture
		i += 1
	i = 0
	for unit in battle.enemies:
		enemy_portraits[i] = unit.data.portrait_texture
		i += 1
