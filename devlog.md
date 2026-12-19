Devlog written by me to document my progress through the project, notes from it will be used in the thesis document and to help with learning Godot more in-depth.
## 2026-12-12
Created a git repository with the game project directory. Created three scenes in Godot - test room, which is used for testing changes; player, which is the controlled character, and door, which is an interactable object.
Added 2 GDScript scripts for scenes.
### player.gd
Script attached to the Player scene, responsible mainly for movement and interaction.
- Added keyboard input mapping for movement and interacting.
- Added mouse movement tracking for moving the camera.
- Added a `RayCast3D` child node for the camera that checks for colliders in 1.5m in front of the player, used for interacting with objects.
- If the interact button is pressed while `RayCast3D` is detecting a collider - the script will look for said target's `interact()` method, then calls it if it exists.
### door.gd
Script attached to a Door scene, responsible for handling "opening" the door. Script stores a boolean `_is_open` variable (`false` by default), which is responsible for blocking the door from being interacted with after it's been opened, and an `interact()` method which simulates the door opening.

At first I've tried doing a simple rotation + position change in the method, due to the fact that simply rotating the door uses its origin as the pivot point, however that was more complicated than it needed to be, so instead of that I've
changed the position of `CollisionShape3D` and `MeshInstance3D`, but left the root Door `StaticBody3D` node unchanged, which resulted in the Door node's origin point being on the edge of the door, and it made the script much simpler - it only required the rotation at that point.

Opening the door looked instant with this implementation, so instead of doing a simple `rotate_y` method I've used a `Tween` object, which in Godot is used for making 'animations requiring a numerical property to be 
interpolated over a range of values' ([Godot Docs: Tween](https://docs.godotengine.org/en/4.7/classes/class_tween.html)). The result ended up being the door having an opening animation. The line of code ended up being `create_tween().tween_property(self, "rotation", Vector3(0, deg_to_rad(90),0), 0.75).as_relative()`. Explanation of parameters:
- `self` refers to the object being changed, in this case it's the root Door `StaticBody3D` node
- `"rotation"` refers to the value being changed, in this case its rotation value `Vector3(x,y,z)`, other examples could be `color` or `scale`
- `Vector3(0, deg_to_rad(90),0)` refers to the target value, in this case its rotation by 90 degrees on the Y axis
- `0.75` refers to time it takes for the value to change to its target, in this case it's 0.75s which results in the animation lasting that long.

The `as_relative()` makes the tween add 90 degrees to the door's current Y rotation, instead of rotating it to exactly 90 degrees.

## 2026-12-13
Added a Pixelify Sans font for the text.
### Door
Added an option for a door to be locked with exported variable `required_key` that doesn't allow the player to open the door if they don't have a key. For now the key is just a simple flag in the player script, however it will be changed into and actual key item in the near future with the full inventory system.
### Key
An interactable object that changes the player's `has_key` variable to true, allowing them to open locked doors. For now it's just a simple flag, in the future it will function as a key item and only be able to open specific doors requiring it. When picked up, the script calls `queue_free()` which removes the key object from the map.
### Gate and Lever
Works similarly to a door, but the player can't interact with it. Instead, there is a lever object which sends a `signal` to it when interacted with, telling it to open the gate. Thanks to the fact the signal is using a signal instead of a reference to the gate object, it can not only be used for multiple different gate objects, but also for activating other actions, such as possibly traps.
### UI
First HUD element was also added - messages. A text message appears at the top of the screen, it's content depends on interaction - for example trying to interact with a locked door shows a message saying that a key is required.
### Localization
A CSV file was created with english and polish language for the text, allowing the player to change it in the future.

## 2026-12-14
Implemented a part of inventory system - owned key is no longer determined by a single flag, instead I've createda generic pickup item scene with a script, which can be reused by any item available for picking up by player by creating an inherited scene with its own collision shape and mesh.
A resource called `ItemData` was created, which is used for defining items that can go into player's inventory. `ItemData` contains: `type` (enum defining the type of the item, for example a weapon or a key item), `id`, `name`, `description`, `icon` and `model` which is going to be shown in the menu for it. Name and description both point to a key in the translation .csv file.
An `Inventory` node was created and it serves as the system for player's inventory. It stores an array for items the player has picked up and a dictionary for the amount of each consumable item.
A change in the `Door` script - now it uses an ItemData for the required key, that way each door can require a different key to open it.
A `pickup`'s static body node was changed to `Area3D`, that way it doesn't collide with the player and doesn't block movement.

## 2026-12-16
Implemented a consumable system for the inventory and added a potion resource, potions restore health and mana based on assigned values.
## 2026-12-17
Added a pause menu activated by `ESC` during gameplay. It pauses the rest of the game (blocks inputs and stops physics) and has three buttons. Continue unpauses the game(can also be done with pressing `ESC` again), Settings opens the settings menu(not done yet), quit button closes the game(it will move to main menu later). Buttons can grab focus from keyboard and gamepad inputs.
Added Mana node which holds player's mana values and a Stats node which holds player's stats, level and experience values. There are 4 stat types a player has defined by the enum: `PHYS_ATK`, `PHYS_DEF`, `MAG_ATK`, `MAG_DEF`, level value and current exp value the player has. Script also defines a class used for each stat's value and experience - stats level up indepedently of each other based on combat (dealing damage increases a ATK stat exp, taking damage increases a DEF stat exp). Player's stats are stored in a `dictionary` created during `_init()`. The `Stat` class also has functions responsible for adding exp, stats level up when they reach a certain threshold: 
`floori(100 * (pow(1.25, self.level-1)))`. Increasing player level works in a similar way, and also increases player's max health and mana values. Signals are emitted after every change in exp and levels, so that the UI may update accordingly.
## 2026-12-18
Added HUD parts for level, health and mana bars. Health and level bars are bar nodes, mana bar on the other hand is a colorrect with a shader that adds animated waves at the top of it.
