extends Control

#Variables representing all the nodes in the main scene
@onready var menu_screen: Control = $"Menu Screen"
@onready var playlist_post_screen: Control = $"Playlist post screen"
@onready var display_screen: Control = $"Display Screen"
@onready var saved_playlist_screen: Control = $"Saved Playlist Screen"
@onready var loading_screen: Control = $"Loading Screen"
@onready var stats_screen: Control = $"Stats Screen"
@onready var transition_animations: Control = $"Transition Animations"
@onready var icon_container: VBoxContainer = $"Display Screen/ScrollContainer/Icon Container"

#Seperated this one as it is for the httprequest which is imperative for the app and needs to be referred back to later
@onready var http_request: HTTPRequest = $HTTPRequest

#Seperated this as well as this is for the state machine and i dont want it getting lost in the mess of other variables
@onready var states := $"State Machine"

#VERY IMPORTANT: This variable will store the link of the page the app is looking at and is what the app uses to know what page it is on
var page

#Mostly unneeded due to the state machine but haven't refactored yet
var screen_tracking = [] #current, prev

#App States
const STATE = ["Display", "Entry", "Saved", "Menu", "Loading", "Stats"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Screen State Transitions
	playlist_post_screen.new_screen.connect(states.set_state)
	menu_screen.new_screen.connect(states.set_state)
	saved_playlist_screen.new_screen.connect(states.set_state)
	display_screen.new_screen.connect(states.set_state)
	
	#Other needed signals
	stats_screen.song_check.connect(mic_check)
	Global.scan_done.connect(shows_over)

func start_the_show():
	'''
	Handles transfering from current screen to the results screen.
	Also kicks off the meat of the app by calling request page function at the end.
	'''
	transition_animations.video_call()
	await transition_animations.transition_hiding
	
	for child in get_children(): #for child nodes
		if not child.is_in_group("Background and Other"): #if the node isn't the background or the internet grabber
			child.hide() #hide the child
	loading_screen.show() #show the display screen
	loading_screen.curr_state = loading_screen.load_states.values().pick_random()
	loading_screen.load_screen()
	screen_tracking = [display_screen, playlist_post_screen]
	icon_container.song_reset()
	#print("Link for debug: " + Global.link) #print the link for debug
	Global.set_playlist() #builds the starting link to the webpage we need to pull the info from
	
	request_page() #Call the request page func

func load_em_and_show_em():
	'''
	Handles reloading the saved playlists into the app
	'''
	transition_animations.video_call() #Play the animation
	await transition_animations.transition_hiding #wait for the transtition to end
	
	for child in get_children(): #for all child nodes
		if child is not TextureRect and child is not HTTPRequest and not child == transition_animations and not child.is_in_group("Background and Other"): #if node isnt background or internet grabber
			child.hide() #hide it
	if saved_playlist_screen.find_child("VBoxContainer", true): #Search the whole saved playlist tree for the first VBoxContainer
		for button in saved_playlist_screen.find_child("VBoxContainer", true).get_children(): #for each button in the tree
			button.queue_free() #delete it
	await Global.load_playlists() #wait for the playlist to stop loading
	saved_playlist_screen.release_da_buttons() #sort_em_out(Global.playlist_dict) #start the sorting function on the loaded playlist 

var last_link
func request_page():
	'''
	Actually handles starting the meat of the app
	Requests the http_request node to actually search the web for the app to the worker middle man, which will then get the information for the app
	'''
	if not http_request.request_completed.is_connected(page_read): #if the webpage hasn't already been connected
		http_request.request_completed.connect(page_read) #set the signal to this function to activate when the request is complete
	if Global.link != last_link:
		http_request.request(Global.link) #Get the request moving
	else:
		print("ERROR:  Link is unchanged")
	last_link = Global.link #Set the last link to the link in global

func _process(delta: float) -> void:
	'''
	Runs every frame
	in this case, it will handle:
		screen tracking when on display screen
		what happens when pressing the back button
	'''
	if display_screen.visible: #if we can see the display screen
		screen_tracking = [display_screen, playlist_post_screen] #set up the screen tracking
	if Input.is_action_just_pressed("Backout"): #if the back button is pressed
		if not states.state_map.is_empty(): #If not at the first screen of the app
			states.set_state(states.state_map[-1]) #set the state back to the previous screen in the map
		else: #If on the first screen
			get_tree().quit() #close the app

func page_read(result, response_code, headers, body):
	'''
	This function handles reading the page the data recieved from the middle man
	The middle man handles the inputs and aren't needed to be worried about by a reader or coder
	that being said, the body is the main thing we care about specifically in this case, as it holds the important data
	It also will attempt to move to the next page of the playlists
	'''
	page = JSON.parse_string(body.get_string_from_utf8())#JSON.parse_string(body.get_string_from_utf8()) #Set the page to a JSON made of all text on the page
	
	song_catcher() #Call this to catch and record song info
	#print(str(Global.composer_dict))
	icon_container.update_stats() #Have the stats actually update on screnn
	next_page() #move to the next webpage

func song_catcher():
	'''
	This function actually scrolls the data recived from the JSON
	specifically, it looks in the items section of the data, pulling out the description,
	ensuring there is at least one character the song is credited to, then extracts that character
	and sends the song to the character incrementer function to give that point to the chatacter
	and then sends it to the misc catcher to see if there is an unknown character credited to the song 
	(See Garfield, Tony Stark, fan-made characters, or other tournament songs that structured the character id the same way MWM did)
	Then search the description for who the credited musician is, and credit them in the credit page
	'''
	#The way tthe api page is structured, you need to narrow down where the description is stroed for each video
	for descrips in page["items"]: #This loop runs over every song on the api page (about 5)
		var description = descrips["snippet"]["description"] #This variable targets the description text only
		var str_start #this is used for the string slicing later
		var str_end #As is this
		var song_found = false #this keeps track if a song places correctly
		#print("Song Found is: " + descrips["snippet"]["title"])
		if description.contains("Character Represented: "): #If the description contains the string listed
			str_start = description.find("Character Represented: ") + 23  #Set the start of the string we want to that phrase
			str_end = description.find("\n", str_start) #Then the end to the newline
			song_found = character_increment(description.substr(str_start, str_end - (str_start)), descrips["snippet"]["title"]) #And pull out just the characters, passing them to the character increment function
			misc_catcher(song_found, str_start, str_end, description, descrips["snippet"]["title"])
		elif description.contains("Characters Represented: "): #This is a repeat of above but on colab tracks
			str_start = description.find("Characters Represented: ") + 24
			str_end = description.find("\n", str_start)
			song_found = character_increment(description.substr(str_start, str_end - (str_start)), descrips["snippet"]["title"])
			misc_catcher(song_found, str_start, str_end, description, descrips["snippet"]["title"])
		elif description.contains("Character: "):
			str_start = description.find("Character: ") + 11
			str_end = description.find("\n", str_start)
			song_found = character_increment(description.substr(str_start, str_end - (str_start)), descrips["snippet"]["title"])
			misc_catcher(song_found, str_start, str_end, description, descrips["snippet"]["title"])
		elif description.contains("Characters: "):
			str_start = description.find("Characters: ") + 12
			str_end = description.find("\n", str_start)
			song_found = character_increment(description.substr(str_start, str_end - str_start), descrips["snippet"]["title"])
			misc_catcher(song_found, str_start, str_end, description, descrips["snippet"]["title"])
		
		var musician_found
		if description.contains("Musician: "):
			str_start = description.find("Musician: ")
			str_end = description.find("\n", str_start)
			musician_credit(description.substr(str_start + 10, str_end - (str_start + 10)), descrips["snippet"]["title"])

func musician_credit(composer : String, song : String):
	'''
	Function to credit musicians
	Composer = Username(s) of the composer as a string
	Song = Name of song they are credited on as a string
	The function will take multiple composers in one string, and search the string for common seperator words
	it will then cut the multiple names apart and credit the single song to all people listed on the song
	It does so recursively.
	It dynamically adds musicians, so if one isn't seen before, it will create a brand new credit section for them
	Because of this, it can also mistakenly add the same user twice if they use a different name or are mispelled.
	To combat this, it uses another function defined later named musician variant catcher which will search through
	 known errors and renames and fix the credits as needed.
	'''
	var seperators = [", ", " ft. ", " & "] #list of seperations used
	var splits = 0
	
	var comps_available = {
		#translated key : OG Key
	}
	for key in Global.composer_dict.keys(): #for each key in the global composer dict
		comps_available.get_or_add(key.to_lower().replace(" ", ""), key) #add them to the comps available dictionary, removing capitals and spaces
	
	
	for sep in seperators: #For each kind of seperator
		if (composer.contains(sep)) and (not composer == "CrunkJesus & NWG"): #If the current passed in composer has the seperator (excluding one specific pair)
			splits += composer.count(sep) #increment the split var to the amount that appear
			print("Musician contains " + sep + " " + str(splits) + " times!")
			var comp_list = musician_split(composer, splits, sep) #create a list of the represented composers after the split
			for comp in comp_list: #and then iterate through  them
				musician_credit(comp, song) #giving them the proper credit
			return #end the function here
	
	#after checking and seeing there are no seperatons
	var fixed_comp = musician_variant_catcher(composer) #set this var to the composer that had an issue, all detailed in the functon called
	if fixed_comp is String: #if the returned value is a string
		composer = fixed_comp #Set it to the composer for the rest of the code to look through
	else: #If it isn't a string, this means it will be an array
		for comp in fixed_comp: #for each composer in the array
			musician_credit(comp, song) #give them credit individually
		return #and end the function early
	
	if composer.to_lower().replace(" ", "") in comps_available.keys(): #if the composer is in the keys available
		if not song in Global.composer_dict[comps_available[composer.to_lower().replace(" ", "")]]: #if the song isn't in the composer dict
			Global.composer_dict[comps_available[composer.to_lower().replace(" ", "")]].append(song) #Add it to the correct composer
			Global.composer_times[comps_available[composer.to_lower().replace(" ", "")]] += 1 #increase the composer quantities
	else: #if they aren't
		Global.composer_dict.get_or_add(composer, [song]) #add the composer and their first song to the dictionary
		Global.composer_times[composer] = 1 #and initialize the composer

func musician_variant_catcher(composer):
	'''
	Handles checking the composer passed in to correct or match:
		messups (none really shown),
		name variations (lil gniRob, Ore, etc.), 
		and combo names (Weekyard, anything made by Mayo and another composer), 
	'''
	match composer:
		#Name catch:
		#	return newname
		"Ore":
			return "OreLover"
		"lil gniRob":
			return "gnirob"
		"MaYosh":
			return ["Mayo", "Yosh"]
		"Weekyard":
			return ["ieslarPKE", "theguy", "KidWhomHasAHat", "gnirob", "FenzoFRFR", "DiamondBrickZ"]
		"R.A.M.":
			return ["Mayo", "Some Random Account"]
		"Anonymous":
			return "Anonymous (Per Request)"
		_:
			return composer

func musician_split(composer : String, splits : int, sep_char : String):
	'''
	Splits the musicians when there is more then one in a song
	Composer = string of multiple composers with the splits within
	Splits = placement of split characters in the greater composer string
	sep_char = the character used to seperate the composers
	Returns a list of all composers, now seperated
	'''
	var comp_list = []
	for i in range(splits + 1): #For i in the amount of split characters found in the string
		comp_list.append(composer.substr(0, composer.find(sep_char))) #add the first composer to the comp_list
		composer = composer.substr(composer.find(sep_char) + 2).trim_prefix("t. ").lstrip(" ") #then set the composer to the remaining composers to continue the loop
	
	return comp_list #Return the list of seperated composers

#One error is this won't catch collabs with unidentified characters (holy fuck scott the woz) having tony being a big example
func misc_catcher(song_found, str_start, str_end, description, song_name):
	'''
	This is to catch songs that fall through the cracks and aren't correctly credited to a character
	This can be due to a character not being a part of the app's internal character dictionary
	song_found = a boolian signaling if the song has or has not been credited
	str_start = the start of the mysterious characters name
	str_end = the end of the mysterious characters name
	description = the description of the song from the youtube pull
	song_name = self explanatory
	'''
	if not song_found or description.contains("Tony Stark"): #Bad fix and should rework this but for now Tony is the only exception where he appears in a collab with scott
		#print(song_name + " Not found ")
		var character_found = []
		Global.char_dict["Misc."][0] += 1
		if description.substr(str_start, str_end - str_start).contains(",") or description.substr(str_start, str_end - str_start).contains("All"):
			Global.char_dict["Misc."][2] += 1
			if description.substr(str_start, str_end - str_start).contains(","):
				var com_ctr = 0
				for char in description.substr(str_start, str_end - str_start):
					if char == ",":
						com_ctr += 1
				var curr_string = description.substr(str_start, str_end - str_start)
				for i in range(com_ctr + 1):
					var char_split = curr_string.find(", ")
					if not curr_string.substr(0, char_split) in Global.char_dict.keys():
						character_found.append(curr_string.substr(0, char_split))
					curr_string = curr_string.substr(char_split + 2)
			else:
				character_found.append(description.substr(str_start, str_end - str_start))
		else:
			Global.char_dict["Misc."][1] += 1
		icon_container.song_sorter("Misc.", song_name, true, character_found)

func character_increment(chars_repped, song_name):
	'''
	Simply here to increment the character counters when they are found in a song
	Will increment the total, and either the solo or collab ctr depending on if they
	are repped by them selves or with another contestant
	Will also pass the song to the song sorter on the icon containers, which will add the name of an unseen character to the song name as well
	chars_repped = string containing the characters represented
	song_name = name of the song that the char is on
	'''
	var song_placed = false
	var i = 0
	for character in Global.char_dict: #This searches the character dictionary
		if chars_repped.to_lower().contains(character.to_lower()): #and if a character passed in the string matches one of the characters in the dictionary
			#print(character + " found!")
			song_placed = true
			Global.char_dict[character][0] += 1 #increment that characters total songs
			if not chars_repped.contains(",") and not chars_repped.contains(" - "): #and if this string doesn't contain the , character, signalling there is no other rep
				Global.char_dict[character][1] += 1 #increment the solo songs
			else: #otherwise
				Global.char_dict[character][2] += 1 #increment the collabs
			icon_container.song_sorter(character, song_name)
	
	song_placed = found_misspellings_and_special_cases(chars_repped, song_placed)
	
	return song_placed

func found_misspellings_and_special_cases(chars_repped, song_placed):
	'''
	Handles fixing misspellings and special cases on character names
	Examples Include:
		misspelling of Dio
		Charles Barkley sometimes being repped with his "all star" midfix?  presuffix? infix?  I think this is called an infix?
	'''
	#Heaven ascenscion dio instead of heaven ascension dio
	if chars_repped.to_lower().contains("heaven ascenscion dio"):
		#print("Heaven Ascension DIO found, even with a mispelling")
		song_placed = true
		Global.char_dict["Heaven Ascension DIO"][0] += 1
		if not chars_repped.contains(","): #and if this string doesn't contain the , character, signalling there is no other rep
			Global.char_dict["Heaven Ascension DIO"][1] += 1 #increment the solo songs
		else: #otherwise
			Global.char_dict["Heaven Ascension DIO"][2] += 1 #increment the collabs
	
	#This is specifically for Charles Barkley which changed to "All-Star Barkley" post his first song
	if chars_repped.to_lower().contains("charles \"all-star\" barkley"):
		song_placed = true
		Global.char_dict["All-Star Barkley"][0] += 1
		if not chars_repped.contains(","): #and if this string doesn't contain the , character, signalling there is no other rep
			Global.char_dict["All-Star Barkley"][1] += 1 #increment the solo songs
		else: #otherwise
			Global.char_dict["All-Star Barkley"][2] += 1 #increment the collabs
	
	return song_placed

var i = 0
func next_page():
	'''
	Handles moving the youtube api to the next page, by essentially telling
	global it's time to turn the page, and what the page number to turn to is
	'''
	if not page.has("nextPageToken") : #If there is a nextPageToken on the page
		Global.scan_done.emit()
	else:
		i += 1
		Global.next_page_key = page["nextPageToken"] #Set the next_page_key to it
		await Global.next_page() #and call the global version of this function
		request_page() #then loop back into request page

func shows_over():
	'''
	Might not exactly work as intended anymore now that we have a statemachine BUT
	meant to hide the loading screen, show the display screen, and get the stat screen running
	'''
	#$"Display Screen/End Message".show()
	#await get_tree().create_timer(1.0).timeout
	#$"Display Screen/End Message".hide()
	loading_screen.hide()
	display_screen.show()
	stats_screen.setup()

func backstage_pass():
	'''
	Handles transition to the stats screen
	'''
	if stats_screen.favs.size() > 1: #if you have tying favorites
		transition_animations.video_call("Split 1") #call the split desicion 1 vote video
		await transition_animations.transition_hiding #await the signal that tells the program the video is hiding the screen
	else: #otherwise
		match (stats_screen.favs[0][1] - stats_screen.runner_ups[0][1]): #Check the distance in songs between your favorite and runner up
			#Song difference between fav and runner-up:
			#	call correct video
			#	await the transition hiding signal
			1: 
				transition_animations.video_call("Split 1")
				await transition_animations.transition_hiding
			2:
				transition_animations.video_call("Split 2")
				await transition_animations.transition_hiding
			3:
				transition_animations.video_call("Split 3")
				await transition_animations.transition_hiding
			4:
				transition_animations.video_call("Split 4")
				await transition_animations.transition_hiding
			5:
				transition_animations.video_call("Split 5")
				await transition_animations.transition_hiding
			var n when n > 5: #or if it isn't close enough
				print("No Split decisions") #print a no spit decision message
	
	
	display_screen.hide() #then hide the display
	stats_screen.show() #and show the stats
	screen_tracking = [stats_screen, display_screen] #and update screen tracking as needed



#TEMPORARY FOR ARTIST CREDITS
@onready var liscencing_and_credits_screen: Control = $"Liscencing and credits Screen"
@onready var button: Button = $Button
func _on_button_pressed() -> void:
	'''
	Handles the temporary Artist Credit button and scene switch
	'''
	liscencing_and_credits_screen.show()
	playlist_post_screen.hide()
	button.hide()
	screen_tracking = [liscencing_and_credits_screen, playlist_post_screen]

#signal check_1_2(character_array)

func mic_check(song):
	'''
	Checks each character's icon container against the passed in song
	to see if it is included in their songs, appending that icon to the chars array and sending that array
	into the stats screen music_rep dict
	'''
	var chars = []
	for child in icon_container.get_children():
		if child is char_icon:
			if song in child.songs_included:
				chars.append(child.char_img_dict[child.character])
	
	stats_screen.char_music_rep = chars
	
	return
