class_name UnitData extends Resource

#holds all data related to a unit, used as a resource to the actual ingame unit
@export var tag : String = "empty"

#@export var texture_atlas : AtlasTexture
@export var portrait_texture : Texture2D
@export var overworld_texture : Texture2D

#Skills
#@export var unit_skills : UnitSkills

#Spells
#@export var unit_spells : UnitSpells

#Inventory
@export var unit_inventory : UnitInventory

#MAIN STATS
var stats : Dictionary[String, int] = {
	max_health = 10,
	max_mana = 10,
	attack_skill = 10,
	defense_skill = 10,
	attack_power = 10,
	spell_power = 10
	}

#ATTRIBUTES 
@export var attributes : Dictionary[String, int] = {
	strength = 20,
	dexterity = 20,
	vitality = 20,
	intelligence = 20,
	speed = 20,
	luck = 20
	}

#ELEMENTAL RESISTANCES
@export var elemental_resistances : Dictionary[String, int] = {
	fire = 5,
	cloud = 5,
	earth = 5,
	light = 5,
	dark = 5
	}

#STATUS RESISTANCES
@export var status_resistances : Dictionary[String, int] = {
	confuse = 5,
	charm = 5,
	blind = 5,
	curse = 5,
	slow = 5,
	bleed = 5,
	poison = 5,
	fear = 10
	}

func refresh_stats() -> void:
	stats.max_health = get_max_health()
	stats.max_mana = get_max_mana()
	stats.attack_skill = get_attack_skill()
	stats.defense_skill = get_defense_skill()
	stats.attack_power = get_attack_power()
	stats.spell_power = get_spell_power()

func get_max_health() -> int:
	return (stats.vitality * 0.6) + (stats.strength * 0.2)
func get_max_mana() -> int:
	return (stats.intelligence * 0.6) + (stats.luck * 0.1)
func get_defense_skill() -> int:
	return (stats.speed * 0.3) + (stats.dexterity * 0.3) + (stats.luck * 0.1)
func get_attack_power() -> int:
	return (stats.strength * 0.2) + (stats.dexterity * 0.1)
func get_spell_power() -> int:
	return (stats.intelligence * 0.3)
func get_attack_skill() -> int:
	return (stats.dexterity * 0.4) + (stats.speed * 0.2) + (stats.luck * 0.1)
