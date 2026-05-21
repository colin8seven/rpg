class_name ItemInstance extends RefCounted

var data : ItemData = null
var count : int = 1

func _init(data_in : ItemData) -> void:
	if data:
		data = data_in
	else:
		data = ItemData.new()
