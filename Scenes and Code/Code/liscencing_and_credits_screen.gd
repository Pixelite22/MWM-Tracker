extends Control

var full_art_cred_dict = {
	#Artist : [Item1, Item2, ...]
	"TV Ghost" : [ #9
		"Ace D. Copular", 
		"All-Star Barkley",
		"Black Mamba Farquaad", 
		"Dexter's Dad",
		"Forum Freakshow",
		"gSports",
		"Head Chef Heavy",
		"Painful Dreamers",
		"Scatman & Hatman",
		],
	"EvKem" : [ #7
		"Bad Girls",
		"Cadence", 
		"Gustavo Rocque",
		"Head Chef Heavy",
		"MONSTERMAU5",
		"Cici",
		"Reanimatedd"
	],
	"5Kids" : [ #5
		"Garfield",
		"Elliana",
		"Gustavo Rocque",
		"Golisopod (Part of Guzma's Art)", 
		"Netherrack Nightmares",
	],
	"Rose Shrimp" : [ #4
		"Neil Cipher",
		"Ruler of Everything",
		"Scott The Woz",
		"Susie Haltmann",
	],
	"Pokopakku" : [ #4
		"Club Bangers",
		"Lil Darkie",
		"MTT! Tour",
		"Netherrack Nightmares"
	],
	"Deadhand" : [ #3
		"gSports",
		"Hot Ones",
		"Painful Dreamers",
	],
	"DiamondBrickZ" : [ #2
		"Kid Cobra",
		"MAD/EON",
	],
	"appo777yon" : [ #2
		"Hot Ones",
		"River City Girls",
	],
	"cinnamonspiders" : [ #2
		"Lofi Girl",
		"Snailiens",
	],
	"Crack Frost" : [ #1
		"Discoholic"
	],
	"FenzoFRFR" : [ #1
		"Playing With Power"
	],
	"Speed_Wielder" : [ #1
		"Cadence",
	],
	"Teleportato" : [ #1
		"Reanimatedd",
	],
	"Lazer Chicken" : [ #1
		"Guzma",
	],
	"RedHeartPink" : [ #1
		"Guzma",
	],
	"Anonymous" : [ #5, ignoring sort as it is possibly other people
		"Detective Hat Kid",
		"Heaven Ascension DIO",
		"Rick Hentai",
		"Susie Haltmann",
		"Tyler & The Grinch",
	],
}

var stock_icon_cred_dict = {
	"FenzoFRFR" : [ #13
		"Ace D. Copular",
		"All-Star Barkley",
		"gSports",
		"Gustavo Rocque",
		"Guzma",
		"Kid Cobra",
		"MAD/EON",
		"MONSTERMAU5",
		"Netherrack Nightmares",
		"Playing with Power",
		"Susie Haltmann",
		"Tony Stark",
		"Tyler & The Grinch",
	],
	"aeiouko" : [ #6
		"Bad Girlz",
		"Heaven Ascension DIO",
		"Hot Ones",
		"Painful Dreamers",
		"Rick Hentai",
		"Snailiens",
	],
	"TV Ghost" : [ #5
		"Black Mamba Farquaad",
		"Forum Freakshow",
		"Painful Dreamers",
		"Scatman & Hatman",
		"Tyler & The Grinch",
	],
	"MS360" : [ #4
		"Club Bangers",
		"Dexter's Dad",
		"MTT! Tour",
		"Reanimatedd",
	],
	"5Kids" : [ #3
		"Elliana",
		"Head Chef Heavy",
		"Scatman & Hatman",
	],
	"Speed_Wielder" : [ #3
		"Cadence",
		"Lofi Girl",
		"River City Girls",
	],
	"Rose Shrimp" : [ #2
		"Neil Cipher",
		"Scott the Woz",
	],
	"Pokopakku" : [ #2
		"Lil Darkie",
		"Ruler of Everything"
	],
	"Coach" : [ #2
		"Netherrack Nightmares",
		"Tyler & The Grinch",
	],
	"Crack Frost" : [ #1
		"Discoholic",
	],
	"DiamondBrickZ" : [ #1
		"Cici",
	],
	"cinnamonspiders" : [ #1
		"Lofi Girl",
	],
	"Anonymous" : [ #2
		"Detective Hat Kid",
		"MONSTERMAU5",
	],
	"???" : [ #1, need to be at end
		"Misc. Icon Base (Megamix Discord Icon without background)"
	],
}

var other_art_cred_dict = {
	"Parsee" : [ #7
		"Baba Dance Animation",
		"Fatman Scoops Dance Animation",
		"Flat Eric Dance Animation 1",
		"Flat Eric Dance Animation 2",
		"Keitai Dance Animation",
		"Rick Hentai Dance Animation 1",
		"Rick Hentai Dance Animation 2",
	],
	"HughMann" : [ #7
		"Baba Dance Animation",
		"Fatman Scoops Dance Animation",
		"Flat Eric Dance Animation 1",
		"Flat Eric Dance Animation 2",
		"Keitai Dance Animation",
		"Rick Hentai Dance Animation 1",
		"Rick Hentai Dance Animation 2",
	],
	"theguy" : [ #4... or like 9
		"GIFfany Neil Cipher Fight Animation",
		"Rumble McSkirmish Ruler of Everything Fight Animation",
		"All 5 versions of the Split Desicion Animations",
		"Probable Spamton Head Art (Pulled from Secam to the Pipis and was Used in the Misc. Stock Icon)"
	],
	"Crack Frost" : [ #3
		"Farquaad Silouhette Run Animation",
		"Kyoko Silouhette Run Animation",
		"Misako Silouhette Run Animation",
	],
	"quack-sol" : [ #2
		"Forum Freakshow Dance Animation",
		"Lil Darkie Dance Animation",
	],
	"aeiouko" : [ #2
		"Tony Stark (Pulled from Remix Week art and was used in the Misc. Stock Icon)",
		"Garfield Phone (Pulled from Remix Week art and was used in the Misc. Stock Icon)",
		],
	"5Kids" : [ #1
		"Spinel Guest Art (Used in the Misc. Stock Icon)",
	],
	"Speed_Wielder" : [ #2... or like 6?
		"All 5 versions of the Split Desicion Animations",
		"Mashup Week Megamix Logo (Used as Misc. Nameplate)",
		"Bracket Design",
		"Background Image (also from Full Bracket)"
	],
	"Rose Shrimp" : [ #1
		"Lemon Demon (Pulled from Take Back The Hall Pt. 5 and was used in the Misc. Stock Icon)",
		"Bracket Design",
		"Background Image (also from Full Bracket)"
	],
	"EvKem" : [ #1
		"Manbo! (Pulled from Super Samba RPG and was Used in the Misc. Stock Icon)"
	],
	"autumn.left" : [ #1
		"Cici Running Animation"
	],
	#"Dylan Espada" : [
	#	"App Boot-Up logo editing editing using the Godot logo and Essence of Week logo"
	#],
	"???" : [ #2 but stays at end
		"Character Nameplates",
		"Background Image (Pulled from Bracket Winners Round 2 which credits practically everyone on the art team)"
		],
}

var artist_cred_link = {
	#Artist : link
	"tvghost" : "https://x.com/TVGhost__",
	"evkem" : "https://x.com/EvKemJams",
	"5kids" : "https://x.com/Beat5Kids",
	"roseshrimp" : "https://x.com/Rosello_shrimp",
	"pokopakku" : "x.com/pokopakku",
	"deadhand" : "https://x.com/DeadhandD",
	"diamondbrickz" : "https://x.com/DiamondBrickZ",
	"appo777yon" : "https://x.com/appo777yon",
	"cinnamonspiders" : "https://x.com/CinnaSpiders",
	"crackfrost" : "https://linktr.ee/crackfrost",
	"fenzofrfr" : "https://bsky.app/profile/did:plc:kfmvsd7co2otnkpggbtzzl6n",
	"speed_wielder" : "https://bsky.app/profile/did:plc:vdcvyaj4ixhnl3fi37ny74wv", # or https://x.com/Speed_Wielder
	"teleportato" : "https://x.com/telepotato",
	"lazerchicken" : "https://x.com/LazerChickenX",
	"redheartpink" : "https://discord.com/channels/812489856038862888/823642849962491914/1532831615498059967",
	"sunhatgirl" : "https://x.com/sunhatgirl",
	"ms360" : "N/A", #I CAN'T FIND ANYTHING ON THEM
	"coach" : "N/A", #I CAN'T FIND ANYTHING ON THEM
	"parsee" : "N/A", #I CAN'T FIND ANYTHING ON THEM
	"hughmann" : "https://x.com/HughMann33",
	"theguy" : "https://www.youtube.com/channel/UCYI8yPBefQ9oiNcUzQRlPCQ",
	"quack-sol" : "https://x.com/quackdashsol",
	"aeiouko" : "https://x.com/sunhatgirl",
	"autumn.left" : "https://x.com/_autumn_left",
	"???" : "N/A",
	"anonymous" : "N/A",
	#"dylanespada" : "N/A",
}

@onready var artist_credits_screen: Control = $"Artist Credits Screen"
@onready var scroll_container: ScrollContainer = $"Artist Credits Screen/ScrollContainer"
@onready var art_box_container: VBoxContainer = $"Artist Credits Screen/ScrollContainer/VBoxContainer"
@onready var full_art_credits: Label = $"Artist Credits Screen/ScrollContainer/VBoxContainer/Full Art Credits"
@onready var stock_icon_credits: Label = $"Artist Credits Screen/ScrollContainer/VBoxContainer/Stock Icon Credits"
@onready var other_art_credits: Label = $"Artist Credits Screen/ScrollContainer/VBoxContainer/Other Art Credits"
@onready var end_of_box: Label = $"Artist Credits Screen/ScrollContainer/VBoxContainer/End of box"


func _ready() -> void:
#	take_a_bow(full_art_cred_dict)
#	take_a_bow(stock_icon_cred_dict)
#	take_a_bow(other_art_cred_dict)
	print_credits()

func print_credits():
	#Loop through the art dictionaries passing the person viewed each loop into the create_new_credit function
	for cred in full_art_cred_dict.keys():
		create_new_credit(cred, "Full Art")
	for cred in stock_icon_cred_dict.keys():
		create_new_credit(cred, "Stock Icon")
	for cred in other_art_cred_dict.keys():
		create_new_credit(cred, "Other")
	end_of_box.queue_free()

var art_rep = []
#called when needing to make a new artist credit
func create_new_credit(artist : String, type : String):
#	print("Printing " + artist + " for their work in " + type)
	var artist_link = LinkButton.new() #Create a new linkbutton for the artist site to be linked to
	var art_label = Label.new() #Create a new label to write credits in
	var arts = "" #empty string for credits
	var placement : int #integer to assign order
#	musician_label.autowrap_mode = 2
	#Set up musician credit font styles
	print(artist + " trying to be sorted")
	artist_link.add_theme_color_override("font_outline_color", Color.BLACK)
	artist_link.add_theme_constant_override("outline_size", 10)
	artist_link.add_theme_font_size_override("font_size", 36)
	artist_link.text = artist + ": " #set the link button to say the name of the artist
	if artist.to_lower().replace(" ", "") in artist_cred_link.keys() and artist_cred_link[artist.to_lower().replace(" ", "")] != "N/A": #if the artist is within the keys dictionary
		artist_link.uri = artist_cred_link[artist.to_lower().replace(" ", "")] #connect his link to this link button
		#print(artist + " uri successfully set as: " + artist_link.uri)
	if artist.to_lower().replace(" ", "") in artist_cred_link.keys(): #again check if in keys
		match type:
			#"Category of art"
			#	if artist is in that category dictionary:
			#		for all art credited to them:
			#			add the art credits to the art var, with newlines to not put them all on the same row
			#		remove the final newline on the arts var 
			#		Set placement to the amount of credits, which will make equal creded people vary but still
			"Full Art":
				if artist in full_art_cred_dict.keys():
					for art in full_art_cred_dict[artist]:
						
						arts += " - " + art + "\n"
					arts = arts.rstrip("\n") 
					#print("They did: " + arts)
					placement = stock_icon_credits.get_index()
					#print(placement)
			"Stock Icon":
				if artist in stock_icon_cred_dict.keys():
					for art in stock_icon_cred_dict[artist]:
						arts +=  " - " + art + "\n"
					arts = arts.rstrip("\n") 
					#print("They did: " + arts)
					placement = other_art_credits.get_index()
					#print(placement)
			"Other":
				if artist in other_art_cred_dict.keys():
					for art in other_art_cred_dict[artist]:
						print(artist + " from other was found")
						arts +=  " - " + art + "\n"
					arts = arts.rstrip("\n") 
					#print("They did: " + arts)
					placement = end_of_box.get_index()
					#print(placement)
	
	art_label.text = arts #set the art label to arts
	#label settings
	art_label.autowrap_mode = 2 
	art_label.add_theme_color_override("font_outline_color", Color.BLACK)
	art_label.add_theme_constant_override("outline_size", 10)
	art_label.add_theme_font_size_override("font_size", 27)
	
	#set up the art credit
	art_box_container.add_child(art_label)
	art_box_container.move_child(art_label, placement)
	art_box_container.add_child(artist_link)
	art_box_container.move_child(artist_link, placement)


func take_a_bow(art_dict):
	var label
	var label_inst
	var i = 0
	for artist in art_dict.keys(): #For each artist in the the art_dictionary
		i += 1
		label_inst = Label.new() #Add a new label
		#label_inst = label.instantiate()
		#Format the label
		label_inst.autowrap_mode = 2
		label_inst.add_theme_color_override("font_outline_color", Color.BLACK)
		label_inst.add_theme_constant_override("outline_size", 10)
		label_inst.add_theme_font_size_override("font_size", 13.5)
		label_inst.text = artist + ": "
		#For art meant to be credited to the artist
		for art in art_dict[artist]:
			label_inst.text += art + ", " #add that art to the label, and add a comma for the next one
		label_inst.text = label_inst.text.rstrip(", ") #Remove the final one
		art_box_container.add_child(label_inst) #Add the child to the art_box 
		#Find which of the three boxes it belongs in and move it into there
		if art_dict == full_art_cred_dict:
			art_box_container.move_child(label_inst, full_art_credits.get_index() + i)
		elif art_dict == stock_icon_cred_dict:
			art_box_container.move_child(label_inst, stock_icon_credits.get_index() + i)
		else:
			art_box_container.move_child(label_inst, other_art_credits.get_index() + i)
