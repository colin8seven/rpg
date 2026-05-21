class_name TileData extends Resource

#Holds all data related to a type of tile, to be used as a resource on actual tiles that hold the game state

@export var tag : String = "empty"
#OVERWORLD
@export var texture_overworld : Texture2D

@export var isWalkable : bool = false
@export var isFlyable : bool = false

#BATTLE
@export var texture_battle : Texture2D

##ONLY FOR RANDOM MAP GENERATION
@export var likelihood : float = 0.0
