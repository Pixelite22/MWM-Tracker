extends Control



var WR1_dict : Dictionary = {}
var WR2_dict : Dictionary = {}
var WR3_dict : Dictionary = {}
var WR4_dict : Dictionary = {}
var LR1_dict : Dictionary = {}
var LR2_dict : Dictionary = {}
var LR3_dict : Dictionary = {}
var LR4_dict : Dictionary = {}
var LR5_dict : Dictionary = {}
var LR6_dict : Dictionary = {}
var FR_dict : Dictionary = {}

@onready var WR1: Node2D = $"Bracket/Possible Positions/Winner's Bracket/WR1"
@onready var WR2: Node2D = $"Bracket/Possible Positions/Winner's Bracket/WR2"
@onready var WR3: Node2D = $"Bracket/Possible Positions/Winner's Bracket/WR3"
@onready var WR4: Node2D = $"Bracket/Possible Positions/Winner's Bracket/WR4"
@onready var LR1: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR1"
@onready var LR2: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR2"
@onready var LR3: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR3"
@onready var LR4: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR4"
@onready var LR5: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR5"
@onready var LR6: Node2D = $"Bracket/Possible Positions/Loser's Bracket/LR6"
@onready var FR: Node2D = $"Bracket/Possible Positions/Final Round"

var char_placement = {
	#This dictionary maps placement by going through array, 
	#with the first number being their start, and then using 1's as wins and 0's as losses
	"Neil Cipher" : [true, 23, 0, 1, 0],
	"Tyler & The Grinch": [true, 2, 0, 1, 1],
	"Kid Cobra" : [true, 29, 0, 0],
	"Detective Hat Kid" : [true, 17, 1, 0, 1],
	"Lil Darkie" : [true, 8, 0, 0],
	"PLAYING WITH POWER!" : [true, 13, 0, 0],
	"Head Chef Heavy" : [true, 16, 0, 1, 0],
	"Guzma" : [true, 18, 0, 0],
	"Heaven Ascension DIO" : [true, 31, 1, 1, 1, 1], #testing
	"Ruler of Everything" : [true, 9, 1, 0, 1],
	"Snailiens" : [true, 27, 0, 1, 1],
	"MONSTERMAU5" : [true, 28, 1, 1, 0], #testing
	"All-Star Barkley" : [true, 30, 1, 0, 0],
	"Ace D. Copular" : [true, 12, 1, 1, 1], #testing
	"gSports" : [true, 15, 1, 0, 0],
	"MTT! Tour" : [true, 10, 0, 0],
	"Scatman & Hatman" : [true, 24, 1, 1],
	"Bad Girlz" : [true, 26, 1, 0, 0],
	"Rick Hentai" : [true, 22, 1, 0, 0],
	"Cadence" : [true, 20, 0, 1, 1],
	"River City Girls" : [true, 32, 0, 1, 1],
	"Reanimatedd" : [true, 19, 1, 1],
	"Forum Freakshow" : [true, 21, 0, 0],
	"Black Mamba Farquaad" : [true, 1, 1, 0, 0],
	"Hot Ones" : [true, 4, 1, 1, 1, 0], #testing
	"Painful Dreamers" : [true, 7, 1, 1],
	"Netherrack Nightmares" : [true, 6, 1, 0, 0],
	"Elliana" : [true, 14, 1, 1],
	"MAD/EON" : [true, 5, 0, 1, 1, 1, 1, 1, 1, 1], #testing
	"lofi girl" : [true, 3, 0, 0],
	"Gustavo Rocque" : [true, 25, 0, 0],
	"Club Bangers" : [true, 11, 0, 1, 1],
}

var char_instances = {
	
}

const CHAR_ICON = preload("res://Scenes and Code/Scenes/Character Icons.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bracket_init(WR1, WR1_dict)
	bracket_init(WR2, WR2_dict)
	bracket_init(WR3, WR3_dict)
	bracket_init(WR4, WR4_dict)
	bracket_init(LR1, LR1_dict)
	bracket_init(LR2, LR2_dict)
	bracket_init(LR3, LR3_dict)
	bracket_init(LR4, LR4_dict)
	bracket_init(LR5, LR5_dict)
	bracket_init(LR6, LR6_dict)
	bracket_init(FR, FR_dict)
	bracket_fill()

func bracket_init(round : Node2D, dict : Dictionary):
	var pos = 0
	for child in round.get_children():
		if child is Marker2D:
			pos += 1
			dict.get_or_add(pos, child)
			

#Character needs to be scaled to 0.05
#Position needs to be moved to pos = Vector2(-600 * 0.05, -850 * 0.05 / 2)
func bracket_fill():
	var sca = 0.035
	
	for char in char_placement: #For character in character placement
		char_inst_add(char, WR1_dict) #Add the instance of the character to the screen and instance dict
	
	for char in char_placement: #Looping the char_placement again
		for result in char_placement[char].slice(2): #for each result in the characters results portion of their dictionary value
			var new_pos = (int(char_instances[char].get_parent().name) / 2) #Calc new pos by just dividing the name of their parent node (set up this way already to work) by 2, as they would jsut move to the position set up likje.... look it works
			var new_lose_round_pos = 2 * new_pos + 1
			match char_instances[char].get_parent().get_parent(): #Check what round they are in before moving
				#WRX:
				#	If loss:
				#		if considered still in the running:
				#			dim portrait
				#			send them to the loser bracket
				#			set their first value to false so they don't keep moving, taking them out of the running
				#	If won:
				#		reparent them to the new node they belong at
				#		fix the position
				WR1:
					if result == 0:
						if char_placement[char][0] == true:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
							char_inst_add(char, LR1_dict, new_pos)
							char_placement[char][0] = false
							#char_instances.erase(char)
							#break #temporary for now
						else:
							pass
					else:
						char_instances[char].reparent(get_node(str(WR2.get_path()) + "/" + str(new_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
				WR2:
					if result == 0:
						if char_placement[char][0] == true:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
							char_inst_add(char, LR2_dict, new_pos)
							char_placement[char][0] = false
							#char_instances.erase(char)
							#break #temporary for now
					else:
						char_instances[char].reparent(get_node(str(WR3.get_path()) + "/" + str(new_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
				WR3:
					if result == 0:
						if char_placement[char][0] == true:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
							char_inst_add(char, LR4_dict, new_pos)
							char_placement[char][0] = false#char_instances.erase(char)
							#break #temporary for now
					else:
						char_instances[char].reparent(get_node(str(WR4.get_path()) + "/" + str(new_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
				WR4:
					pass
					if result == 0:
						if char_placement[char][0] == true:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
							char_inst_add(char, LR6_dict, new_pos)
							char_placement[char][0] = false
							#char_instances.erase(char)
							#break #temporary for now
					else:
						char_instances[char].hide()
						char_inst_add(char, FR_dict, 0)
						
				LR1:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(LR2.get_path()) + "/" + str(new_lose_round_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
							
				LR2:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(LR3.get_path()) + "/" + str(new_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position + Vector2(-600 * sca / 2, -850 * sca / 2)
				LR3:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(LR4.get_path()) + "/" + str(new_lose_round_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
				LR4:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(LR5.get_path()) + "/" + str(new_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position + Vector2(-600 * sca / 2, -850 * sca / 2)
				LR5:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(LR6.get_path()) + "/" + str(new_lose_round_pos)))
						char_instances[char].global_position = char_instances[char].get_parent().global_position +  Vector2(-600 * sca / 2, -850 * sca / 2)
				LR6:
					if result == 0:
						if char_placement[char][0] == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].hide()
						char_inst_add(char, FR_dict, 1)
				FR:
					if result == 0:
						if char_placement == false:
							char_instances[char].modulate = Color(0.139, 0.139, 0.139, 1.0)
					else:
						char_instances[char].reparent(get_node(str(final_round.get_path())))
						char_instances[char].global_position = char_instances[char].get_parent().global_position + Vector2(-600 * sca / 2, -850 * sca / 2)
			
			
			
@onready var final_round: Node2D = $"Bracket/Possible Positions/Final Round"


func char_inst_add(char : String, bracket_dict : Dictionary, loc : int = 0):
	'''
	Adds an instance of a character to the screen, and makes them a child of a given node in a dictionary
	'''
	var sca = 0.035
	var char_inst : char_icon = CHAR_ICON.instantiate()
	char_inst.scale = Vector2(sca, sca)
	char_inst.character = char
	if bracket_dict == WR1_dict:
		bracket_dict[char_placement[char][1]].add_child(char_inst)
	elif bracket_dict == LR1_dict:
		bracket_dict[loc + 1].add_child(char_inst)
	elif bracket_dict == FR_dict:
		bracket_dict[loc + 1].add_child(char_inst)
	else:
		loc = 2 * (bracket_dict.size() / 2 - loc) - 1
		
		bracket_dict[loc].add_child(char_inst)
	char_inst.position = Vector2(-600 * sca / 2, -850 * sca / 2)
	char_inst.icon_setup()
	char_inst.text_boxes.hide()
	char_inst.nameplate.hide()
	if char in char_instances:
		char_instances[char] = char_inst
	else:
		char_instances.get_or_add(char, char_inst)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
