LARCHROW - 16x16 NPCs & VILLAGERS
26 pixel-art townsfolk at 16x16 px for top-down RPG, farming and adventure games, each with 4-direction idle (2 frames)
and walk (4 frames) animations, plus 104 portraits (32x32, 4 expressions per NPC), 16 animated emote bubbles and
nine-slice dialogue boxes with name plate, portrait frame, choice bar and arrows. Same 32-colour palette and body size as
the other Larchrow 16x16 packs (Characters & Monsters, Interior, Dungeon, Farm & Crops, Overworld, HUD & UI Icons...).
Hard pixels only (alpha fully on or off), 1px dark outline on every sprite.

FILES
Tilesheets/larchrow_npcs_16x16.png                 tilesheet 384x496 (24 columns x 31 rows, 16x16 grid, no margin/spacing):
                                              one row per NPC, then emotes, then the dialogue pieces
Tilesheets/larchrow_npcs_32x32_2x.png / _48x48_3x.png   same sheet scaled 2x / 3x nearest-neighbour
Tilesheets/larchrow_npcs_portraits_32x32.png       portrait sheet 128x832 (4 expressions x 26 NPCs) + _64x64_2x and _96x96_3x
Sprites/npcs/<npc>/                           per NPC: <npc>_sheet_16x16.png (all 24 frames in one row) and one strip per
                                              animation (<npc>_<anim>_strip_<N>f.png), each also as _3x
Sprites/emotes/, Sprites/ui/                  emote, bubble pop-in, next-arrow and choice-cursor strips (+ _3x)
Sprites/sprites.json                          every strip: frames, frame size, ms per frame, loop, tile names, sheet rects
Tiles/                                        every emote and dialogue piece as its own 16x16 PNG
NineSlice/                                    6 nine-/three-slice textures (dialogue box light/dark/wood 48x48, portrait
                                              frame 48x48, name plate 48x16, choice bar 48x16) 1x and 3x + nine_slice.json
                                              (margins in px) + examples/ (the same boxes drawn at 240x64 etc.)
Portraits/32x32/, Portraits/96x96_3x/         every portrait as its own PNG: <npc>_<neutral|talk|happy|sad>.png
Godot4/larchrow_npcs/                         SpriteFrames .tres per NPC (8 animations each), emotes_ui.tres, portraits.tres,
                                              npc_wander.gd, dialogue_demo.gd and demo_village.tscn
Tiled/larchrow_npcs.tsx                           Tiled tileset with names, groups and all 227 animations + npc_lineup.tmx
Palette/                                      larchrow32 palette as .png, .gpl (GIMP/Aseprite) and .hex
Previews/                                     villagers on our village, tavern, shop, castle and world maps, GIFs
tile_index.csv / tile_index.json              id, name, column, row, x, y, category, group, animation, frame for every tile
animation_index.csv / animation_index.json    every animation: frames, ms per frame, loop, tile names, rects, strip file;
                                              the JSON also lists the NPCs (with descriptions) and all portraits
qa-report.json                                automatic quality check results

CONTENTS
- 26 NPCs: farmer, milkmaid, blacksmith, innkeeper, baker, priest, healer, boy, girl, grandma, fisher, noble lord, noble lady, bard, miner, lumberjack, scholar, maid, shepherd, herbalist, sailor, mayor, watchman, shopkeeper, traveler, monk
  (boy and girl are child-sized; right-facing frames are mirrored left frames)
- Per NPC 8 animations: idle_down, walk_down, idle_left, walk_left, idle_right, walk_right, idle_up, walk_up
  = 208 animations, 624 frames (idle 2 frames at 500 ms, walk 4 frames at 150 ms)
- 16 emote bubbles (16x16, 2-3 frames each): exclaim, question, heart, zzz, anger, music, sweat, idea, ellipsis, happy, sad, star, coin, check, cross, swirl; plus a 3-frame bubble pop-in
- 104 portraits: 26 NPCs x neutral, talk, happy, sad (32x32, opaque, two-tone background)
- Dialogue UI: 3 nine-slice dialogue boxes (light parchment, dark night-blue, wood), a portrait frame, a name plate,
  a choice bar, a bouncing next arrow (4 frames) and a choice cursor (2 frames)
- 227 animations, 666 frames in total

HOW TO USE
Sprites: use the per-NPC strips, or the sheet + animation_index.json (row = NPC, rects in px). The sprite stands on the
bottom of its 16x16 cell; feet at y = 15. Emotes go one cell above the NPC's head.
Dialogue box: draw dialog_<style>_48x48.png as a nine-slice with 6 px margins (corners fixed, edges and centre stretch
or repeat), or use the 3x3 tiles dialog_<style>_00 .. _22. Portrait frame: 8 px margins, 32x32 portrait inside at (8,8).
Name plate / choice bar: three-slice (left/middle/right). Talking portrait: switch neutral <-> talk every ~160 ms.

GODOT 4 (tested with Godot 4.3)
Copy the folder Godot4/larchrow_npcs into your project root so the path is res://larchrow_npcs/. Open demo_village.tscn:
14 villagers wander around (npc_wander.gd), an emote pops above the current speaker and a NinePatchRect dialogue box
shows the talking portrait, name and text (dialogue_demo.gd). AnimatedSprite2D: Sprite Frames = spriteframes/<npc>.tres,
animations idle_<dir> / walk_<dir>. Portraits: spriteframes/portraits.tres (<npc>_neutral, _talk, _happy, _sad and the
looping <npc>_talking). Emotes + UI: spriteframes/emotes_ui.tres (emote_<name>, bubble_pop, dialog_next, choice_cursor).
Tip: Project Settings -> Rendering -> Textures -> Default Texture Filter = Nearest.

OTHER ENGINES
Plain 16x16 grid: Unity (Sprite Mode Multiple, Grid by Cell Size 16, Filter Point, Compression None; nine-slice borders
from nine_slice.json), GameMaker, Defold, LÖVE, Construct, RPG-style engines, Tiled (Tiled/larchrow_npcs.tsx).
Sheets come in 1x, 2x and 3x; for 4x scale the 1x sheet with nearest-neighbour.

ORIGIN
Every pixel was generated by Larchrow's own Python code (numpy + Pillow) from a hand-picked 32-colour palette, on the body
"doll" of our Characters & Monsters pack. Drawn by code, no AI: no generative AI, no third-party assets, no traced or
copied sprites from existing games. The preview backgrounds are example maps from our own Larchrow packs.

LICENSE: see LICENSE.txt
