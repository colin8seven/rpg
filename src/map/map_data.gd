class_name MapData extends Resource

#Holds all data related to the map's standard data, used as a resource to the actual map that holds game state

@export var tag : String = "empty"
@export var background : Texture2D
@export var overlay : Texture2D

@export var dimensions := Vector2i(8, 8)
@export var tile_data : Dictionary[Vector2i, TileData]
