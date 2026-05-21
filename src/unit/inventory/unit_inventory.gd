class_name UnitInventory extends Resource

var equipped_items : Dictionary[String, ItemInstance] = {
	weapon1 = ItemInstance.new(null),
	weapon2 = ItemInstance.new(null),
	head = ItemInstance.new(null),
	torso = ItemInstance.new(null),
	arms = ItemInstance.new(null),
	hands = ItemInstance.new(null),
	legs = ItemInstance.new(null),
	feet = ItemInstance.new(null),
	acc1 = ItemInstance.new(null),
	acc2 = ItemInstance.new(null)
}
var backpack_items : Array

func add_to_backpack(item : ItemInstance) -> int:
	if item:
		backpack_items.push_back(item)
		return 1
	else:
		print("Item being added to inventory is null")
		return 0

func remove_from_backpack(item : ItemInstance) -> int:
	if item && backpack_items.has(item):
		backpack_items.erase(item)
		return 1
	else:
		print("Item being removed from inventory is null")
		return 0

func equip_item(item : ItemInstance) -> int:
	if item:
		if equipped_items[item.type]:
			#add confirmation
			add_to_backpack(equipped_items[item.type])
		equipped_items[item.type] = item
		return 1
	else:
		print("Item could not be equipped")
		return 0

func unequip_item(item : ItemInstance) -> int:
	var old_item_loc = equipped_items.find_key(item)
	if old_item_loc:
		add_to_backpack(item)
		equipped_items[old_item_loc] = ItemInstance.new(null)
		return 1
	else:
		print("Item could not be unequipped")
		return 0
