extends Control

signal kick_it
signal new_screen(new_state)

@onready var v_box_container: VBoxContainer = $ScrollContainer/VBoxContainer

var playlist_list = []
var button_dict = {} # {button : pressed bool}
var button_edited
@onready var held_timer: Timer = $Timer

@onready var name_change_popup: Control = $"Name Change Popup"
@onready var name_change_text: LineEdit = $"Name Change Popup/Name Change Text"
@onready var save_button: Button = $"Name Change Popup/Save Button"




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#connect relevant signals
	Global.saved_playlist_show.connect(load_em_up)
	held_timer.timeout.connect(name_changer)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#Simply to load the playlist and send it to the function that sorts out the relevant information
func load_em_up():
	#print("Load em up reached")
	await Global.load_playlists()
	release_da_buttons()

func release_da_buttons():
	#print("RDB reached")
	for playlist in Global.playlist_dict: #For each playlist in the global playlist dictionary
		var new_button = Button.new() #Create a new button
		
		if Global.playlist_dict[playlist] == "": #If the assigned name is blank
			new_button.text = playlist #Set the button text to the playlist link
		else: #If it isnt blank
			new_button.text = Global.playlist_dict[playlist] #Set the button text to the playlist name saved
		#Connect the two signals, change the alignment, and set the minimum size, before adding the button to the dictionary to be refered to later
		new_button.button_down.connect(button_down.bind(new_button, playlist))
		new_button.button_up.connect(button_up.bind(new_button, playlist))
		new_button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		new_button.custom_minimum_size = Vector2(444, 86)
		button_dict.get_or_add(new_button, false)
		
		v_box_container.add_child(new_button) #finally add the child to the container

var curr_focused_button : Array
func button_down(button, playlist): #wheen the button is pressed, access this function
	#print("Button Pushed Down")
	button_dict[button] = true #set the button pressed in the dictionary
	button_edited = button #Set the edited button to the current button for possible edits
	held_timer.wait_time = 1.5 #And start the timer with 1.5 seconds on the clock
	held_timer.start()
	
	curr_focused_button = [button, playlist] #set the current focused button and its corresponding playlist

func button_up(button, playlist): #when the button is released, this function is called
	#print("Button let go")
	button_dict[button] = false #Set the button unpressed in the dictionary
	held_timer.stop() #Stop the timer
	if not name_change_popup.visible: #As long as the name change popup isn't visible
		imma_firin_my_playzar(playlist) #move onto fetching the playlist


func _on_timer_timeout() -> void: #If the timer timesout before the button is released
	#print("Button held")
	for button in button_dict: #find the button being held
		if button_dict[button]: #if it exists in the dictionary
			name_changer() #change it's name


func imma_firin_my_playzar(playlist_link):
	#print("BLARG")
	var playlist_id_start = playlist_link.find("list=") + 5#Target the start of the playlist link
	if playlist_link.contains("&"): #If it contains & (aka the super duper epstien tracker)
		Global.playlist_id = playlist_link.substr(playlist_id_start, playlist_link.find("&") - 1) #copy only the link and delete the rest
	else: #otherwise
		Global.playlist_id = playlist_link.substr(playlist_id_start) #Just copy the id link
	
	new_screen.emit(3) #then emit the kick it signal for the rest of the program to handle

func name_changer():
	name_change_popup.show()



func _on_save_button_pressed() -> void: #When the name changer save button is pressed this is called
	if button_edited != null: #If the button_edited variable isn't empty
		for playlist in Global.playlist_dict: #Scrub the global playlist dictionary
			if button_edited.text == playlist or button_edited.text == Global.playlist_dict[playlist]: #and if that button corresponds to the playlist in the current loop
				Global.save_playlists(playlist, name_change_text.text) #Call the save function on the playlist, with the new nickname as the second variable
			else: #otherwise
				print("Playlist or playlist named: " + button_edited.text + " not found!") #print the debug message
			
		button_edited.text = name_change_text.text #Then set the button's text to the text entered into the name_changer popup text field
		name_change_text.text = "" #Then set the popup text to blank incase it is called again
		name_change_popup.hide() #hide the popup
