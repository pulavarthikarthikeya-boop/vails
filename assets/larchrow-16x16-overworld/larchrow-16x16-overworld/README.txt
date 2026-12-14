LARCHROW - 16x16 OVERWORLD & WORLD MAP TILESET
428 top-down tiles, 16x16 px, for JRPG-style world maps, travel maps and strategy overviews: terrain autotiles,
sea and coast, mountains, forests, rivers, roads, bridges, 20 landmarks (castle, towns, villages, caves, towers, port,
ruins, shrine...) and map markers. Same 32-colour palette as the other Larchrow 16x16 packs (Packs 6-13: Interior,
Dungeon, Characters & Monsters, Effects & Projectiles, Farm & Crops...). Hard pixels only (alpha fully on or off),
1px dark outline on every free-standing sprite; ground tiles are fully opaque.

FILES
Tilesheets/larchrow_ow_16x16.png          tilesheet 256x544 (16 columns x 34 rows, 16x16 grid, no margin/spacing)
Tilesheets/larchrow_ow_32x32_2x.png       same sheet scaled 2x nearest-neighbour (32x32 grid)
Tiles/                                    every tile as its own 16x16 PNG, file name = tile name
Sprites/                                  cursor, markers and ships as horizontal strips (<name>_strip_<N>f.png)
                                          + sprites.json (frames, frame size, ms per frame)
Tiled/larchrow_ow.tsx                     Tiled tileset: tile names + categories, 51 animations, collision boxes,
                                          Wang corner set "world ground" (Plains, Sand, Snow, Swamp, Forest,
                                          Pine forest, Shallow sea, Deep sea) and Wang edge set "rivers & roads"
                                          (River, Dirt road, Stone road, Sea route)
Tiled/example_map.tmx                     example world map 64x40 (kingdom, snowy north, desert coast, western swamp,
                                          volcano isle), 4 layers: Ground, Paths, Objects, Markers
Godot4/larchrow_ow/                       Godot 4 TileSet (.tres) with physics layer (collisions), 2 terrain sets
                                          (ground = Match Corners, rivers & roads = Match Sides), animations and a
                                          "name" custom data layer + demo_world_map.tscn (the example map)
Palette/                                  larchrow32 palette as .png, .gpl (GIMP/Aseprite) and .hex
Previews/                                 example map 1x and 2x, animated GIF of the kingdom, GIF of all animations
tile_index.csv / tile_index.json          id, name, column, row, category, group, solid, animation for every tile;
                                          the JSON also lists animations, terrain codes, multi-tile objects and
                                          collision boxes
qa-report.json                            automatic quality check results

CONTENTS
- Grass (4 variants) and floor variants: flowery plains, desert stones and bones, snow tracks, ice, swamp lilies,
  shallow rocks and kelp
- Land autotiles (Wang corner, 15 pieces each): plains, desert sand, snow, swamp, broadleaf forest, pine forest -
  all of them blend into grass
- Sea: shallow water with sandy coast (15 pieces, animated waves), deep sea on shallow water (15 pieces, the open
  sea is animated), whirlpool (animated)
- Rivers (16 side pieces, animated) + 4 river mouths that flow into the sea, wood and stone bridges (h/v)
- Roads (16 side pieces each): dirt road, stone road; dotted sea route (16 pieces) for ship lanes
- Mountains: single peaks (grey, snow, brown), twin peaks, crags, 2x2 mountains (grey, snow, brown), 3x2 range,
  3x3 big mountain, 2x2 volcano with animated smoke, hills, dunes, mesa, rocks, boulder
- Trees: round, pine, snow pine and palm groups, bushes
- Landmarks: castle (3x3, animated flag), town (2x2), village, windmill, port, lighthouse, dungeon tower, cave,
  mountain cave (2x2), mine, ruins, big ruins, shrine, obelisk, oasis, igloo, swamp hut, camp (animated fire),
  portal (animated), signpost
- Markers: map cursor (blinking), arrow, flag, quest marker (animated), pin, X mark, star, path dots, level nodes
  (open, visited, current, locked, boss), boat, ships east/west (animated)
- UI: compass (2x2), banner (3x1), parchment frame (3x3 nine-slice)
- 51 animations (2-3 frames, 147 frames total); all water tiles share one 3-frame cycle, so coast, sea and rivers
  stay in sync

HOW THE GROUND WORKS
1. Ground layer: fill with grass (grass_0 and its variants).
2. Draw plains, sand, snow, swamp, forests and the sea with the "world ground" terrain. Names end in 01-15 =
   corner code: top-left x1 + top-right x2 + bottom-left x4 + bottom-right x8 (set bit = terrain). Code 0 = grass.
   Land terrains and the shallow sea sit on grass; deep sea sits on shallow sea (deep_xx tiles have shallow water
   drawn in, so always keep a ring of shallow water between deep sea and land). Keep one grass tile between two
   different land terrains; within one terrain everything connects.
3. Rivers go on the Ground layer (opaque pieces with grass drawn in), using the "rivers & roads" terrain. Names end
   in 00-15 = sides that connect: north x1 + east x2 + south x4 + west x8. A river ends in the sea with
   river_mouth_n/e/s/w (the letter = side the river comes from), which replaces the matching coast piece.
   Paths layer: dirt roads, stone roads and sea routes (transparent overlays, same side code). Dirt and stone road
   pieces join each other. Where a road crosses a river, put a bridge on the Paths layer over the straight river
   piece (bridge_*_h over river_05, bridge_*_v over river_10).
4. Objects layer: mountains, trees, landmarks; Markers layer on top (cursor, flags, ships).
Multi-tile objects: name_ji = row j, column i (mountain_00..11, castle_00..22), name_l/_m/_r, name_top/_bottom.

COLLISIONS
Solid tiles (sea, coast water, rivers, mountains, mesa, boulder, obelisk, mountain cave rock) have collision boxes in
Tiled (tile collision editor) and in the Godot TileSet (physics layer 0). Coast and deep pieces use quadrant boxes
that follow the autotile shape; rivers follow their band. Bridges, roads, landmarks (towns, castle, caves... so the
player can walk onto them and enter), trees and markers are walkable. Use the tile name (custom data "name" in Godot,
property "name" in Tiled) to trigger town or dungeon entrances.

TILED (tested with the Tiled 1.12 command line tools)
Open Tiled/example_map.tmx. Keep the folder structure (the .tsx points to ../Tilesheets/larchrow_ow_16x16.png).

GODOT 4 (tested with Godot 4.3)
Copy the folder Godot4/larchrow_ow into your project root so the path is res://larchrow_ow/.
Open demo_world_map.tscn, or add a TileMapLayer and set Tile Set = res://larchrow_ow/larchrow_ow.tres.
Terrain set 0 (Match Corners): Plains, Sand, Snow, Swamp, Forest, Pine forest, Shallow sea, Deep sea.
Terrain set 1 (Match Sides): River, Dirt road, Stone road, Sea route.
Godot shows 332 tiles because the extra frames of the 51 animations belong to their animated tile.
Tip: Project Settings -> Rendering -> Textures -> Default Texture Filter = Nearest.

OTHER ENGINES
Plain 16x16 grid: Unity (Sprite Mode Multiple, Grid by Cell Size 16, Filter Point, Compression None), GameMaker,
Defold, LDtk, RPG-style engines. Animation frames are next to each other in one row (name, name_f1, name_f2, ...);
cursor, markers and ships are also in Sprites/ as strips. Sheets come in 1x and 2x; for 3x or 4x scale the 1x sheet
with nearest-neighbour.

ORIGIN
Every pixel was generated by Larchrow's own Python code (numpy + Pillow) from a hand-picked 32-colour palette.
Drawn by code, no AI: no generative AI, no third-party assets, no traced or copied tiles from existing games.

LICENSE: see LICENSE.txt
