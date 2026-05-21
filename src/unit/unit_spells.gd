class_name UnitSpells extends Resource

@export var spells_known := Array(Spell)

func learn_spell(unit_spell : UnitSpell) -> int:
	if unit_spell:
		spells_known.push_back(unit_spell)
		return 1
	else:
		return 0

func unlearn_spell(unit_spell : UnitSpell) -> int:
	if unit_spell && spells_known.find(unit_spell):
		spells_known.remove_at(unit_spell)
		return 1
	else:
		return 0
