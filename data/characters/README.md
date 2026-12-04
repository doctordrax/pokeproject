How do I add a custom character sprite?

1. duplicate a .tres file in /data/characters (right click --> Duplicate...)
2. open the inspector for the new .tres file in Godot
3. drag over your character spritesheet into Texture
4. specify the frame size e.g. 32, 32
5. for each frame (e.g. idle, walk1, walk2), specify the top left pixel
6. for each frame, check the box if it needs to be mirrored (for example, if 
   you only have left-facing sprites, use the top left corner of the 
   left-facing sprites for the Right values, and check all three boxes under 
   Right Mirror. Same idea if you need to mirror an up/down walk1 frame to get 
   the walk2 frame).
7. save using the floppy disk symbol in the inspector
8. drag your new .tres file into your new character's "Sheet" in the Inspector.

Different frame patterns? You can:
- Edit the sequence of frames under Walk Frames in the .tres Inspector
	make sure to add/remove corner elements and mirror elements for each dir.
	Default frame pattern is [1, 0, 2, 0], i.e. walk1, idle, walk2, idle.
- Edit the Frame Per Tile value
