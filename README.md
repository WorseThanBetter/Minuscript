# Minuscript
Spelling-based cryptic puzzle game, created for CS 193.

THE PROBLEM
I'm a huge fan of puzzle games. I also get really pedantic about people's spelling (even though I'm not great myself!) I want to create a small puzzle game that forces players to spell words, while also (hopefully) having fun!

HOW IT WORKS
Minuscript is made in Godot 4.7, and utilizes all of its features. It has three main .gd scripts: player.gd, puzzle.gd, and GM.gd. The puzzles provide a base class for all puzzles in the game to extend from, and has a solution export string. The player has movement controls explained in the game, as well as the ability to input words.
The main magic happens in the GM.gd (Global Manager/Game Manager) script. This script stores all of the puzzles in a dictionary. It also gets called by the player script whenever a word is inputted, and outputs a global signal saying what word was found. GM has a save_game and load_game functions for data storage; it can track what puzzles you've already solved, and remove them from the game upon next load.

Tech Stack
- Godot 4.7; GDScript
- JSON for data storage.

CLONING INSTRUCTIONS
Unless I've horribly messed up, you should be able to simply download the Minuscript.exe file from the minuscript folder and run it. It should tell you most of the controls. type "reset" to close the game and delete your user data. (Also, hit ESC to toggle mouse locking).
Can't really give a text example of it working here. Consult the demo video for details!


DEMO
https://youtu.be/cAk7UleudoM

ROADMAP
- [x] Set up the git repo and empty Godot project.
- [x] Get a basic player in with a camera and controls.
- [x] Let the player input a word that sends out a global signal.
- [x]* Create a modular puzzle structure that lets puzzles individually respond to the global signal, and decide what to do.
    Didn't end up creating any puzzle varieties, but the base is there.
- [x] JSON data storage to save progress in-between runs.
- [x]* Create basic level design with puzzle ideas included.
    Only one puzzle type included
- [] Refine the level with basic visual polish.
