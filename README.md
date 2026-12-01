# Minuscript
Small language-based cryptic puzzle game, created for CS 193.

THE PROBLEM
I'm a huge fan of puzzle games. I also get really pedantic about people's spelling (even though I'm not great myself!) 
I want to create a small puzzle game that forces players to spell words, while also (hopefully) having fun!
- (The final product isn't great at solely testing spelling. While developing, I found it interesting to explore other aspects of language too, like reading, so tried to integrate those as well).

HOW IT WORKS
Minuscript is made in Godot 4.7, and utilizes all of its features. It has three main .gd scripts: player.gd, puzzle.gd, and GM.gd. 
 - The puzzles provide a base class for all puzzles in the game to extend from, and has a solution export string. It can be attached to any type or group of nodes.
    - There's also a door script that stores an array of Puzzle objects, and deletes itself along with all child nodes only after all of its Puzzle objects have been solved.
 - The player has movement controls explained in the game, as well as the ability to input words.
 - The main magic happens in the GM.gd (Global Manager/Game Manager) script.
    -  This script stores all of the puzzles in a word_dict Dictionary, and all correct inputted words stoed in a deleted_dict Dictionary.
    - GM gets called by the player script whenever a word is inputted, checks the word_dict, and outputs a global signal saying what word was found (if any). 
    - GM has a save_game and load_game functions for data storage; it can track what puzzles you've already solved, and remove them from the game upon next load using the data from deleted_dict. (Doesn't save the player's position).
  
  Overcomplicated updated system diagram:
<img width="646" height="542" alt="SystemDiagram drawio" src="https://github.com/user-attachments/assets/52fab94c-63e5-442b-8b69-2e1935120043" />

Tech Stack
- Godot 4.7; GDScript
- JSON for data storage.


CLONING INSTRUCTIONS
You should be able to simply download the Minuscript.exe file from the minuscript folder and run it on a Windows computer (Unless I've horribly messed up). If Windows blocks the game from running, hit 'run anyways'. It should tell you most of the controls in-game.
- Type "reset" to delete your user data and close the game.
- Hit ESC to toggle mouse locking.

Due to the nature of the program, I can't really give a text example of it working here... Consult the demo video for details!


DEMO
https://youtu.be/o0Us4fZFNik

ROADMAP
- [x] Set up the git repo and empty Godot project.
- [x] Get a basic player in with a camera and controls.
- [x] Let the player input a word that sends out a global signal.
- [x] Create a modular puzzle structure that lets puzzles individually respond to the global signal, and decide what to do.
    - No puzzles actually extend from the puzzle class, but there is a gate script that attaches to multiple puzzles and only deletes itself after they're all solved.
- [x] JSON data storage to save progress in-between runs.
- [x] Create basic level design with puzzle ideas included.
    - [x] Schedule Feature of further level design completed!
- [x] Very, very basic visual polish. (A skybox, the visuals needed for puzzle design)
- [] Textures & Particle Effects
- [] Cryptic Secrets
- [] Playtesting
