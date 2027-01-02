extends StateMachine
#@onready var id = parent.id

#Dictionary of possible state transitions, which will be set to true when the transition is meant to happen to them
#var where_to : Dictionary = {
#	#STATE : true/false for being transfered to
#}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_state("MAINMENU") #0
	add_state("ENTRY") #1
	add_state("SAVED") #2
	add_state("RESULTS") #3
	add_state("STATS") #4
	add_state("COMPOSERS") #5
	add_state("ARTISTS") #6
	add_state("LEGAL") #7
	call_deferred("set_state", states.MAINMENU)

func state_logic(delta):
	parent._process(delta)

#func get_transition(delta):
#	var valid_trans = []
#	match state:
#		#states.STATE:
#			#valid_trans = [list of states this state can go to as strings]
#			#for trans in where_to aka the transition dictionary
#				#if the transition is trying to happen and it is in the valid_trans variable
#					#set the value to false as we are taking care of it
#					#return the new state we are transitioning to
#		states.MAINMENU:
#			#Will go to:
#				#ENTRY
#				#SAVED
#				#ARTISTS
#				#LEGAL
#			valid_trans = ["ENTRY", "SAVED", "ARTISTS", "LEGAL"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.ENTRY:
#			#Will go to:
#				#MAINMENU
#				#RESULTS
#				#SAVED
#			valid_trans = ["MAINMENU", "RESULTS", "SAVED"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.SAVED:
#			#Will go to:
#				#MAINMENU
#				#ENTRY
#				#RESULTS
#			valid_trans = ["MAINMENU", "ENTRY", "RESULTS"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.RESULTS:
#			#Will go to:
#				#MAINMENU
#				#STATS
#			valid_trans = ["MAINMENU", "STATS"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.STATS:
#			#Will go to:
#				#RESULTS
#				#COMPOSERS
#			valid_trans = ["RESULTS", "COMPOSERS"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.COMPOSERS:
#			#Will go to:
#				#STATS
#			valid_trans = ["STATS"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.ARTISTS:
#			#Will go to:
#				#MAINMENU
#			valid_trans = ["MAINMENU"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]
#		
#		states.LEGAL:
#			#Will go to:
#				#MAINMENU
#			valid_trans = ["MAINMENU"]
#			for trans in where_to:
#				if where_to[trans] and trans in valid_trans:
#					where_to[trans] = false
#					return states[trans]

func enter_state(new_state, old_state):
	if new_state != states.COMPOSERS:
		for child in $"..".get_children(): #for child nodes
			if not child.is_in_group("Background and Other"): #if the child isn't a background or undisplayed node
				child.hide() #hide it
	match new_state:
		#states.STATE_NAME
		#	show proper screen
		#	Run function necissary
		states.MAINMENU:
			$"../Menu Screen".show()
		states.ENTRY:
			#Logic for the video transition
			$"../Playlist post screen".show() #Show the entry screen
			pass
		states.SAVED:
			#Logic for the video transition
			await parent.load_em_and_show_em() #not final code
			$"../Saved Playlist Screen".show()
		states.RESULTS:
			#Logic for the video transition
			if prev_state == states.SAVED or prev_state == states.ENTRY:
				for char in Global.char_dict:
					Global.char_dict[char] = [0, 0, 0] #reset stats so we don't overwrite and stack
				parent.start_the_show()#not final code
				await Global.scan_done
			$"../Display Screen".scroll_container.scroll_vertical = 0
			$"../Display Screen".show()
		states.STATS:
			if prev_state == states.RESULTS: 
				await parent.backstage_pass() #not final code
			$"../Stats Screen".stats_screen_proper.scroll_vertical = 0
			$"../Stats Screen".show() #Show the stats screen
		states.COMPOSERS:
			$"../Stats Screen".fav_composers_screen.scroll_vertical = 0
		states.ARTISTS:
			$"../Liscencing and credits Screen".scroll_container.scroll_vertical = 0
			$"../Liscencing and credits Screen".show() #Show the artist screen
		states.LEGAL:
			$"../Legal Stuffs".show() #Show Legal Screen
	
	super.enter_state(new_state, old_state) #Call higher order enter_state

func exit_state(old_state, new_state):
	super.exit_state(old_state, new_state) #Just call the higher order exit_state

func add_state(state_name):
	super.add_state(state_name) #adds state to the actual state dictionary as per the parent version of the function
#	where_to.get_or_add(state_name, false) #then adds that same state to the transition dictionary, with a boolian value defaulting at false
