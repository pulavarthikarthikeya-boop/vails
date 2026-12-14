LARCHROW - 16x16 HUD & UI ICONS
500 pixel-art interface icons, 16x16 px, for RPG, action and adventure games: hearts, mana/health orbs, health/mana
bars (frames + fills, 3-slice), status effects and buffs/debuffs, coins, gems, keys, inventory slots, 9-slice panels,
buttons, checkboxes, radio buttons, toggles, sliders, cursors, arrows, quest and minimap markers, a pixel digit font
and menu icons. Same 32-colour palette as the other Larchrow 16x16 packs (Packs 6-14: Interior, Dungeon, Characters &
Monsters, Effects & Projectiles, Farm & Crops, Overworld...). Hard pixels only (alpha fully on or off), 1px dark
outline on every free-standing icon.

FILES
Tilesheets/larchrow_hud_16x16.png          tilesheet 256x656 (16 columns x 41 rows, 16x16 grid, no margin/spacing)
Tilesheets/larchrow_hud_32x32_2x.png       same sheet scaled 2x nearest-neighbour (32x32 grid)
Tilesheets/larchrow_hud_48x48_3x.png       same sheet scaled 3x nearest-neighbour (48x48 grid)
Tiles/                                 every icon as its own 16x16 PNG, file name = icon name
Sprites/                               the 12 animations as horizontal strips (<name>_strip_<N>f.png, plus _3x versions)
                                       + sprites.json (frames, frame size, ms per frame, loop)
NineSlice/                             26 ready-made nine-slice / three-slice textures (panels 48x48, buttons 48x16,
                                       bars 64x16, vertical bars 16x64, toggles, slider) 1x and 3x + nine_slice.json
                                       (margins in px for Godot NinePatchRect, Unity sprite borders, GameMaker 9-slice)
Godot4/larchrow_hud/                   Godot 4 Theme (.tres: Button, Panel, PanelContainer, CheckBox incl. radio,
                                       CheckButton, HSlider, ProgressBar), SpriteFrames (.tres, all 12 animations),
                                       larchrow_hud_icons.gd (get_icon("name") -> AtlasTexture, cursor hotspots) and
                                       demo_hud.tscn (hearts, HP/MP/SP bars, coins, minimap, hotbar, options panel)
Palette/                               larchrow32 palette as .png, .gpl (GIMP/Aseprite) and .hex
Previews/                              example HUD, inventory and settings mock-ups, animated GIFs
tile_index.csv / tile_index.json       id, name, column, row, x, y, category, group, animation, frame for every icon;
                                       the JSON also lists animations, multi-tile groups, nine-slice margins and the
                                       cursor hotspots
qa-report.json                         automatic quality check results

CONTENTS (500 icons)
- Hearts (36): red, blue, gold, green, purple and silver in full, 3/4, half and 1/4, empty, broken, container+,
  locked, small and mini hearts, heartbeat and blink animations
- Orbs (28): red, blue, green, gold and purple liquid in 4 fill levels + empty, mana bubble and health pulse
  animations
- Bars (37): stone, gold and wood frames, red, blue, green, gold and purple fills (3-slice l/m/r), vertical
  frame + fills (t/m/b), HP/MP/SP/XP labels
- Status effects (38): poison, burn, freeze, stun, sleep, bleed, curse, silence, slow, haste, regen, shield,
  broken shield, immune, buff, debuff, attack/defense/speed/magic up and down, confusion, blind, stealth, charm,
  shock, wet, rage, luck, blessed, weak, doom; animated burn
- Currency & keys (47): gold/silver/copper coins, stacks, pile, bag, 6 gems (rough + cut), crystal,
  soul shard, star token, ticket, spinning coin, sparkling gem, 9 keys, locks, keyhole
- Slots (20): normal, hover, selected, disabled, locked, 5 rarity frames, 10 equipment slots
- Panels (36): dark, parchment, wood and stone 9-slice (3x3 pieces each)
- Buttons & widgets (64): blue/green/red 3-slice buttons in normal, hover, pressed + disabled,
  square buttons, checkboxes (on, off, cross, partial, hover, disabled), radio buttons, toggles, slider
- Cursors (19) with hotspots, arrows (26), quest markers (23), minimap markers + frame (33),
  digits 0-9 in white, gold, red and green + symbols (46), menu icons (47): gear, sound on/off, music on/off,
  pause, play, stop, save, load, home, close, map, backpack, quest book and many more
- 12 animations (43 frames): heart_beat, heart_blink, orb_mana_bubble, orb_health_pulse, status_burn_flicker, coin_spin,
  gem_sparkle, cursor_wait_anim, cursor_click, arrow_bounce, marker_pulse, quest_bounce

HOW TO USE
Single icons: Tiles/<name>.png, or the sheet + tile_index.json. Animation frames sit next to each other in one row
(name, name_f1, name_f2, ...) and as strips in Sprites/.
Bars: draw the frame (bar_frame_*_l, _m repeated, _r), then the fill (bar_fill_*) on top at the same position and
crop it to the value. Panels: corner pieces _00 _02 _20 _22, edges _01 _10 _12 _21 (repeat), centre _11 (repeat).
All middle pieces tile seamlessly. Digits are 6 px wide inside the 16x16 cell; advance 9 px per digit.
Cursors: hotspot (x, y) per cursor in tile_index.json -> cursor_hotspots.

GODOT 4 (tested with Godot 4.3)
Copy the folder Godot4/larchrow_hud into your project root so the path is res://larchrow_hud/.
Open demo_hud.tscn. Set a Control's Theme to res://larchrow_hud/larchrow_hud_theme.tres for themed Buttons, Panels,
CheckBoxes, CheckButtons, HSliders and ProgressBars. AnimatedSprite2D: Sprite Frames = larchrow_hud_anims.tres.
In code: LarchrowHUD.get_icon("coin_gold") returns an AtlasTexture;
Input.set_custom_mouse_cursor(LarchrowHUD.get_icon("cursor_pointer"), Input.CURSOR_ARROW, LarchrowHUD.hotspot("cursor_pointer"))
(scale the 3x sheet for larger cursors). For TextureProgressBar use nine_patch_stretch with left/right margin 6.
Tip: Project Settings -> Rendering -> Textures -> Default Texture Filter = Nearest.

OTHER ENGINES
Plain 16x16 grid: Unity (Sprite Mode Multiple, Grid by Cell Size 16, Filter Point, Compression None; borders from
nine_slice.json), GameMaker (9-slice in the sprite editor), Defold, LÖVE, Construct, RPG-style engines. Sheets come
in 1x, 2x and 3x; for 4x scale the 1x sheet with nearest-neighbour.

ORIGIN
Every pixel was generated by Larchrow's own Python code (numpy + Pillow) from a hand-picked 32-colour palette.
Drawn by code, no AI: no generative AI, no third-party assets or fonts (the digits are our own pixel font), no traced or copied icons from existing games.

LICENSE: see LICENSE.txt
