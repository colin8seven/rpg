class_name UnitSkills extends Resource

@export var skills_known := Array(Skill)

func learn_skill(unit_skill : UnitSkill) -> int:
	if unit_skill:
		skills_known.push_back(unit_skill)
		return 1
	else:
		return 0

func unlearn_skill(unit_skill : UnitSkill) -> int:
	if unit_skill && skills_known.find(unit_skill):
		skills_known.remove_at(unit_skill)
		return 1
	else:
		return 0
