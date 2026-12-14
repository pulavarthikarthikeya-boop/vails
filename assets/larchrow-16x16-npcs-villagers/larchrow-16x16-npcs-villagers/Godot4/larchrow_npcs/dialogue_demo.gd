# Larchrow NPCs & Villagers - tiny dialogue demo for Godot 4: cycles through speakers, shows their portrait,
# name and text, and pops an emote over the speaking NPC.
extends Node2D

const LINES := [
	["farmer", "Farmer", "The rain came just in time for the turnips.", "happy"],
	["baker", "Baker", "Fresh bread! Still warm from the oven.", "heart"],
	["blacksmith", "Smith", "Bring me iron and I will make you a blade.", "exclaim"],
	["healer", "Healer", "Rest a while, the herbs need time.", "music"],
	["grandma", "Grandma", "In my day the bridge was made of wood.", "ellipsis"],
	["mayor", "Mayor", "The harvest fair starts tomorrow!", "star"]
]
var i := -1
var t := 0.0

func _ready() -> void:
	_next()

func _process(delta: float) -> void:
	t += delta
	if t > 3.0:
		t = 0.0
		_next()

func _next() -> void:
	i = (i + 1) % LINES.size()
	var l: Array = LINES[i]
	$Dialogue/Portrait.play(l[0] + "_talking")
	$Dialogue/Name.text = l[1]
	$Dialogue/Text.text = l[2]
	var npc := get_node_or_null("NPCs/" + l[0].capitalize().replace(" ", ""))
	if npc:
		$Emote.position = npc.position + Vector2(0, -14)
		$Emote.play("emote_" + l[3])
