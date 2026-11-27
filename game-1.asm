#####################################################################
#
# CSCB58 Winter 2025 Assembly Final Project
# University of Toronto, Scarborough
#
# Student: Rosa Mystica Luna Bertha, 1010179762, bertharo, luna.bertha@mail.utoronto.ca
# # Bitmap Display
#Configuration:
# - Unit width in pixels: 4 (update this as needed)
# - Unit height in pixels: 4 (update this as needed)
# - Display width in pixels: 512 (update this as needed)
# - Display height in pixels: 256 (update this as needed)
# - Base Address for Display: 0x10008000 ($gp)
#
# Which milestoneshave been reached in this submission?
# (See the assignment handout for descriptions of the milestones)
# - Milestone 1/2/3/4
#
# Which approved features have been implemented for milestone 3?
# (See the assignment handout for the list of additional features)
# 1. Pick-up effects [2 marks]
#     - Jetpack (enable with 'w' inputs), Cake (inc. score turn capy blue), Double jump enabler
# 2. JetPack [2 marks]. fuel last 20 frames, jetpack joyride ala mechanics
# 3. Double Jump [1 marks] (Must get the pick up first!!)

# # Link to video demonstration for final
#submission:
# - https://drive.google.com/drive/folders/1iG78xEdQbKoJkg6ZB8fxMKNJ-ryWkajc?usp=sharing 
#Make sure we can view it!
# # Are you OK with us sharing the video with people outside course
#staff? # -yes and please share this project github link as
#well!

# # Any additional information that the TA needs to
#know:
#RUN DOWN FOR EVERY MILESTONE POINTS:
#MILESTONE 1: Basic Graphics, 
#  a. Draw the levels with platforms ceillings, ladders, caves, water tiles (capy will die if hit this)
#  b. Draw the player character, a cute capy!
#  c. 7 Cakes, 1 pick up for double jump, 1 jetpack
#MILESTONE 2: Basic Controls
# a. capy can move left with "a" right with "d", capy can jump with "k", once capy obtain jetpack can move with "w"
# b. Platform collision and gravity, capy can jump, capy can climb ladders, capy can jump to other platforms to get the cakes.
# c. Vertical Movements: Ladders, Jetpack, jump, double jump (enabled)
# d. collision with objects. objects now small as a dot. if collided
# e. press r to restart, q to quit
#MILESTONE 3: 
# a. Score bar on top left, will fill up as capy eat more cakes!
# b. Fail condition, if capy hits waterTiles, capy will die (yes he cant swim here sadly)
# c. Win condition, capy needs to collect at least 5 cakes to win
#MILESTONE 4:
# a. Pick-up effects: 
#     - cake : capy change color
#     - purple block: capy can now double jump
#     - jetpack: capy fly
# b. Double jump: 
#     - Press "k" twice! no more than twice jump though
# c. Jetpack: 
#     - Fuel lasts 20 blinking frames, plenty time for capy to get the cakes higher up
#     - Use "w" to use jetpack, similar to how jetpacks in jetpack joyride works
##################################################################### 


.eqv BASE_ADDRESS     0x10008000
.eqv SCREEN_WIDTH     128
.eqv SCREEN_HEIGHT    64
.eqv PIXEL_SIZE       4

.eqv BACKGROUND_COLOR 0x00FFA5C4    # Peach/Pink Background
.eqv CAPY_COLOR       0x00A1655D    # Capybara Brownsss
.eqv PLATFORM_COLOR   0x00C56E33    # Warm Brown Ground
.eqv PLAYER_COLOR     0x00A1655D    # Capybara Brown
.eqv APPLE_COLOR      0x00FF4D4D    # Bright Red Apple
.eqv CAKE2_COLOR      0x00683A68    # Purple Chompy Monster
.eqv CAKE_COLOR       0x00FFD580    # Cake for powerup 
.eqv CEILING_COLOR    0x00C0C0C0    # Ceiling color
.eqv WATER_COLOR 0x000000FF
.eqv NOSE_COLOR 0x0055423C  # darker brown for nose
.eqv LADDER_COLOR 0x00FF0000   # Bright red for ladder
.eqv LADDER_WIDTH 3     # in framebusffer units (i.e. 12 pixels)
.eqv CAVE_COLOR 0x00000000
.eqv YELLOW_COLOR 0xFFFF00

.eqv BLACK_COLOR 0x00000000  # Black for background
.eqv RED,   0xFF0000   # Red for score units

.eqv JETPACK_COLOR 0x00808080


.data
.align 2          # ensures 4-byte alignment

# Capybara posssition and dimenssions: x, y, width, height
capy:
    .word 10 44    # Capybara collision box at (10, 44)
    .word  4 4     # Capy's width and height

# Platforms: each defined as (x, y, width, height)
.align 2
platforms:
    .word 1   49  127 15
    .word 45  32   6   17
    .word 58  32   5   17
    .word 1   49   1   1
    .word 0   49   1   15
    .word 63  39   5   10
    .word 73  39   23  10
    .word 90  35   6   4
    .word 78  26   6   9   # drawn
    .word 68  22   9   3   # drawn


# Total count of rectangle entries.
rectCount:       .word 5
# Ceiling tiles (overhead blocks)
ceiling:
    .word 0   0   3   49   # block on left side
    .word 3   27  11  4    # small left platform
    #.word 5   38  29  2    # block above capy
   # .word 19  30  18  3    # block with enemy
    .word 3   0   126 11   # big ceiling
    .word 104 11  13  6
    .word 104 25  13  24
    
floors: 
    .word 1   49  127 15
    .word 45  32   6   17	
    .word 58  32   5   17
    .word 1   49   1   1
    .word 0   49   1   15
    .word 63  39   5   10
    .word 73  39   23  10
    .word 90  35   6   4
    .word 78  26   6   9   # drawn
    .word 68  22   9   3   # drawn

    .word 104 25  13  24
   
   
   
# Water tiles (drawn in blue)
waterTiles:
    .word 25  49  3  13 #first water
    .word 118 49  4   15 #rightmost water
    .word 51  39  7   10 # 2n water from left
    .word 63  39  10   10 #3rd water from left

# Cave tiles (drawn in black)	
caveTiles:
    .word 78  35  6   4
    .word 104 16  13  9
#jetpack loc:
jetpack: 
    .word 106 18 3 5
jetpackColor:
    .word 0x00808080
    
doubleJumpEnablerColor: 
    .word 0x00683A68
#cakes locationss
cakes:
    .word 8 11  3 3
    .word 8 25 3 3
    .word 24 28 3 3

    .word 60 27 3 3
    .word 72 19 3 3
    .word 93 31 3 3
    .word 80 35 3 3
    
double_jump_enabler: 
    .word 14 35 3 3
    
ladders:
    .word 42 29 20   # Ladder 1
    .word 101 22 27  # Ladder 2
    .word 4 20 17    # Ladder 3
    
capyColor: 
    .word 0x00FFA5C4
    
 capyGraphicColor: 
    .word 0x00A1655D
    
blackColor: 
    .word 0x00000000

redColor:  
    .word 0xFF0000
gameOverData:
    # G
    .word 29, 20, 6, 2
    .word 27, 22, 2, 6
    .word 29, 28, 6, 2 
    .word 32, 26, 3, 1

    # A
    .word 36, 20, 7, 2
    .word 36, 22, 2, 8 
    .word 41, 22, 2, 8
    .word 38, 25, 3, 2

    # M
    .word 44, 20, 2, 10
    .word 52, 20, 2, 10
    .word 48, 23, 2, 1
    .word 46, 20, 2, 2
    .word 51, 20, 1, 2

    # E
    .word 55, 20, 2, 10 
    .word 57, 28, 4, 2 
    .word 57, 25, 4, 1
    .word 57, 20, 4, 2

    # O
    .word 64, 34, 6, 2
    .word 64, 42, 6, 2
    .word 62, 36, 2, 6
    .word 70, 36, 2, 6

    # V
    .word 77, 42, 3, 2
    .word 73, 34, 2, 2
    .word 74, 36, 2, 2 
    .word 75, 38, 2, 2
    .word 76, 40, 2, 2

    .word 83, 34, 2, 2
    .word 82, 36, 2, 2
    .word 81, 38, 2, 2
    .word 80, 40, 2, 2

    # E
    .word 86, 34, 2, 10
    .word 88, 34, 4, 2
    .word 88, 42, 4, 2

    # R
    .word 93, 34, 2, 10
    .word 95, 34, 5, 2
    .word 98, 36, 2, 3
    .word 95, 38, 3, 1
    .word 96, 39, 2, 2 
    .word 98, 41, 1, 1
    .word 99, 42, 1, 1
    .word 100, 43, 1, 1
    
gameWinData:
    .word 26, 12, 2, 6
    .word 32, 12, 2, 6
    .word 27, 18, 5, 2
    .word 28, 20, 3, 6
    # O
    .word 36, 13, 2, 12
    .word 44, 13, 2, 12
    .word 38, 11, 6, 2
    .word 38, 24, 6, 2
    # U
    .word 48, 11, 2, 14
    .word 56, 11, 2, 14
    .word 50, 24, 6, 2
    # W
    .word 54, 32, 2, 14
    .word 59, 32, 2, 14
    .word 64, 32, 2, 14
    .word 56, 46, 3, 2
    .word 61, 46, 3, 2
    # I
    .word 68, 32, 5, 2
    .word 68, 47, 5, 2
    .word 69, 34, 3, 12
    # N
    .word 75, 32, 2, 16
    .word 84, 32, 2, 15
    .word 77, 32, 1, 3
    .word 78, 34, 1, 3
    .word 79, 37, 1, 3
    .word 80, 39, 1, 3
    .word 81, 41, 1, 3
    .word 82, 43, 1, 3
    .word 83, 45, 1, 3

gameOverCount:  .word 41
 
health: 
    .word 10
    
# Score variable (e.g., number of cakes collected).
score:            .word 0

scoreBar:
 .word 5 4 23 5
 
scoreBarIn:
 .word 6 5 4 3

# Jump-related variables:
vel:        .word 0      # vertical velocity
jumped:     .word 0      # flag: 0 = not jumped, 1 = jumped

climbFlag: .word 0

jetpack_collided: .word 0

jetpack_timer:    .word 0

double_jump_enabled: .word 0

.align 2
capy_graphics:
    .word 2, -1, 2, 2  # head (drawn at capy.x+1, capy.y+0, size 2x2)
    .word 0, 1, 4, 2  # body (covers entire bottom half)
    .word 0, 3, 1, 1  # leg1 (bottom-left)
    .word 3, 3, 1, 1  # leg2 (bottom-right)
    .word 3, 0, 1, 1  # nose (on the head)   

.text
.globl main
main:
    jal clear_screen
    jal check_platform_collision
    jal draw_capy

    
    j game_loop

game_loop:
    jal check_keyboard    # Update capy's position if a key is pressed
    jal clear_screen
    jal check_cake_collision
    jal check_jetpack_collision
    jal check_platform_collision
    jal check_water_collision
    jal check_doubleJumpEnabler_collision
    jal check_capy_alive
    jal check_capy_win
    jal update_physics
    jal climb_to_top
    jal draw_capy
    jal draw_capy_graphic

    jal draw_jetpack
    jal draw_doubleJumpEnabler
    jal draw_scoreBar
    jal update_scoreBar
    
    #---------POINTER TO PLATFORM ARRAY-------------
    la   $s0, platforms     
    li   $s1, 10        
#----------then platform loop called here------
draw_platforms_loop:
    beqz $s1, after_platforms
    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal  draw_platform
    addi $s0, $s0, 16      
    addi $s1, $s1, -1
    j    draw_platforms_loop
after_platforms:
#--------after finihsh drawing platform pass pointer to ceilling
    #jal draw_capy         
    la   $s0, ceiling      
    li   $s1, 5          
ceiling_loop:
    beqz $s1, after_ceiling
    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal  draw_ceiling
    addi $s0, $s0, 16      
    addi $s1, $s1, -1
    j    ceiling_loop
after_ceiling:

    la $s0, waterTiles
    li $s1, 4
              
water_loop:
    beqz $s1, after_water
    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal draw_water
    addi $s0, $s0, 16
    addi $s1, $s1, -1
    j    water_loop
    
after_water:
    la   $s0, caveTiles    
    li   $s1, 2            
cave_loop:
    beqz $s1, after_cave
    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal  draw_cave
    addi $s0, $s0, 16
    addi $s1, $s1, -1
    j    cave_loop
after_cave:
    #-----------after drawing cave, draw cakes pass pointer to cake-----
    la $s0, cakes
    li $s1, 7 
cake_loop:
    beqz $s1, after_cake
    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal  draw_cake
    addi $s0, $s0, 16
    addi $s1, $s1, -1
    j    cake_loop
after_cake:
    jal draw_ladders
    
    #FINISHED DRAWING ALL ELEMENTS ONE LOOP
    
    li   $v0, 32         # Delay syscall to slow the frame rate
    li   $a0, 20
    syscall
    j game_loop

#-----------------------------------
#--------DRAWING FUNCTIONALITIES----
#-----------------------------------
# -- Draw Platform --
draw_platform:
li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2

    li $t7, PLATFORM_COLOR
    li $t4, 0

draw_platform_row: 
    move $t3, $t0
    li $t5, 0
draw_platform_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_platform_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_platform_row
    jr $ra
    

# -- Draw Ceiling --
draw_ceiling:
li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2
    li $t7, CEILING_COLOR
    li $t4, 0
draw_ceiling_row:
    move $t3, $t0
    li $t5, 0
draw_ceiling_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_ceiling_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_ceiling_row
    jr $ra
#--------draw_water----------
draw_water:
li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2
    li $t7, WATER_COLOR
    li $t4, 0
draw_water_row:
    move $t3, $t0
    li $t5, 0
draw_water_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_water_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_water_row
    jr $ra

#--------draw_cave----------
draw_cave:
li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2
    li $t7, CAVE_COLOR
    li $t4, 0
draw_cave_row:
    move $t3, $t0
    li $t5, 0
draw_cave_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_cave_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_cave_row
    jr $ra
    
#--------draw_cake----------
draw_cake:
    li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2
    li $t7, CAKE_COLOR
    li $t4, 0
draw_cake_row:
    move $t3, $t0
    li $t5, 0
draw_cake_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_cake_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_cake_row
    jr $ra
    


draw_ladders:
    addi $sp, $sp, -4     # Allocate stack space for $ra
    sw   $ra, 0($sp)      # Save $ra

    # Ladder 1
    li   $a0, 42         # x
    li   $a1, 29         # y
    li   $a2, 20         # height
    jal  draw_ladder

    # Ladder 2
    li   $a0, 101
    li   $a1, 22
    li   $a2, 27
    jal  draw_ladder

    # Ladder 3
    li   $a0, 4
    li   $a1, 11
    li   $a2, 17
    jal  draw_ladder

    lw   $ra, 0($sp)      
    addi $sp, $sp, 4      
    jr   $ra

# a0 = x, a1 = y, a2 = height
draw_ladder:
    li   $t7, LADDER_COLOR        
    li   $t8, BACKGROUND_COLOR    
    li   $t9, 0                   

ladder_row_loop:
    bge  $t9, $a2, ladder_done_row  # Exit if row >= height

    # Calculate base address for this row: BASE + (y + t9) * SCREEN_WIDTH * PIXEL_SIZE
    li   $t0, BASE_ADDRESS       
    add  $t1, $a1, $t9              
    li   $t2, SCREEN_WIDTH
    mul  $t1, $t1, $t2              
    mul  $t1, $t1, PIXEL_SIZE       
    add  $t0, $t0, $t1              

    # Draw 3 pixels at (x), (x+1), (x+2)
    li   $t3, 0
ladder_col_loop:
    add  $t4, $a0, $t3              # column = x + col_index
    mul  $t4, $t4, PIXEL_SIZE
    add  $t5, $t0, $t4              # pixel address

    # Middle column (x+1)? Alternate:
    li   $t6, 1
    beq  $t3, $t6, draw_middle
    sw   $t7, 0($t5)               # Side rails: always red
    j    next_ladder_col

draw_middle:
    andi $t6, $t9, 1               # t6 = t9 % 2
    beqz $t6, draw_middle_red      # if even row ? red
    sw   $t8, 0($t5)               # odd row ? background
    j    next_ladder_col

draw_middle_red:
    sw   $t7, 0($t5)

next_ladder_col:
    addi $t3, $t3, 1
    blt  $t3, 3, ladder_col_loop

    addi $t9, $t9, 1
    j ladder_row_loop

ladder_done_row:
    jr $ra


#-----------------------------------------------------------
# clear_screen: Fill the framebuffer with the background color.
#-----------------------------------------------------------

clear_screen:
    li   $t0, BASE_ADDRESS
    li   $t1, BACKGROUND_COLOR
    li   $t2, SCREEN_WIDTH
    li   $t3, SCREEN_HEIGHT
    li   $t4, 0
clear_row:
    li   $t5, 0
clear_col:
    sw   $t1, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt  $t5, $t2, clear_col
    addi $t4, $t4, 1
    blt  $t4, $t3, clear_row
    jr   $ra

# -- Draw Capybara Graphics --
draw_capy_graphic:

    la   $t1, capy
    lw   $s0, 0($t1)      # base x (stored in $s0)
    lw   $s1, 4($t1)      # base y (stored in $s1)


    la   $t4, capy_graphics
    li   $t5, 5           # number of parts
    li   $s5, 0           # part index counter

draw_capy_graphic_loop:
    beqz $t5, draw_capy_graphic_done 


    lw   $t6, 0($t4)      # offset x
    lw   $t7, 4($t4)      # offset y
    lw   $t8, 8($t4)      # part width
    lw   $t9, 12($t4)     # part height


    add  $a0, $s0, $t6    # drawing x = base x + offset x
    add  $a1, $s1, $t7    # drawing y = base y + offset y
    move $a2, $t8        # rectangle width = part width
    move $a3, $t9        # rectangle height = part height


    li   $s6, 4         # if part index equals 4...
    beq  $s5, $s6, use_nose_color
    li   $t7, PLAYER_COLOR
    
    la   $t8, capyGraphicColor   # load address of capyColor
    lw   $t7, 0($t8)      # load the current capyColor from memory
    
    j    skip_color_switch
use_nose_color:
    li   $t7, NOSE_COLOR
skip_color_switch:

    # --- Inline rectangle drawing for the current part ---
    li   $t0, BASE_ADDRESS       # $t0 = framebuffer base address.
    # Compute the starting pixel address based on (x, y)
    mul  $t1, $a1, SCREEN_WIDTH    # t1 = y * SCREEN_WIDTH.
    mul  $t1, $t1, PIXEL_SIZE      # convert row offset to bytes.
    mul  $t2, $a0, PIXEL_SIZE      # t2 = x * PIXEL_SIZE.
    add  $t0, $t0, $t1            # add row offset.
    add  $t0, $t0, $t2            # add column offset.


    move $s2, $a3    # s2  the number of rows (height of part)
draw_capy_graphic_row:
    beqz $s2, finish_capy_graphic_part  # if no rows remain, finish drawing this part
    move $t3, $t0     # t3 holds the starting address of the current row.
    move $s3, $a2     # s3 holds the width (number of columns) for the current row.
draw_capy_graphic_col:
    beqz $s3, next_capy_graphic_row    # if finished current row, go to next row
    sw   $t7, 0($t0)  # draw a pixel using the chosen color in $t7
    addi $t0, $t0, PIXEL_SIZE  # move pointer to next pixel in the row
    addi $s3, $s3, -1         # decrement column counter
    j draw_capy_graphic_col

next_capy_graphic_row:
    move $t0, $t3     # reset pointer to start of the current row
    li   $s4, SCREEN_WIDTH
    mul  $s4, $s4, PIXEL_SIZE  # compute full row width in bytes
    add  $t0, $t0, $s4        # move pointer to the beginning of the next row
    addi $s2, $s2, -1         # decrement row counter
    j draw_capy_graphic_row

finish_capy_graphic_part:
    addi $t4, $t4, 16       # move pointer to the next graphic part (each part is 16 bytes)
    addi $t5, $t5, -1       # decrement parts counter
    addi $s5, $s5, 1        # increment part index counter
    j draw_capy_graphic_loop

draw_capy_graphic_done:
    jr $ra

draw_capy:
    la   $t0, capy
    lw   $a0, 0($t0)      # x
    lw   $a1, 4($t0)      # y
    lw   $a2, 8($t0)      # width
    lw   $a3, 12($t0)     # height
    la   $t8, capyColor   # load address of capyColor
    lw   $t7, 0($t8)      # load the current capyColor from memory
    li   $t4, 0          # row counter

    li   $t0, BASE_ADDRESS
    mul  $t1, $a1, SCREEN_WIDTH
    mul  $t1, $t1, PIXEL_SIZE
    mul  $t2, $a0, PIXEL_SIZE
    add  $t0, $t0, $t1
    add  $t0, $t0, $t2

draw_capy_row:
    move $t3, $t0        
    li   $t5, 0          # column counter
draw_capy_col:
    sw   $t7, 0($t0)  
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt  $t5, $a2, draw_capy_col

    move $t0, $t3        
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE
    add  $t0, $t0, $t6  
    addi $t4, $t4, 1
    blt  $t4, $a3, draw_capy_row
    jr   $ra
   
draw_doubleJumpEnabler:
    la   $t0, double_jump_enabler
    lw   $a0, 0($t0)      # x
    lw   $a1, 4($t0)      # y
    lw   $a2, 8($t0)      # width
    lw   $a3, 12($t0)     # height
    la   $t8, doubleJumpEnablerColor   
    lw   $t7, 0($t8)      
    li   $t4, 0          # row counter

    li   $t0, BASE_ADDRESS
    mul  $t1, $a1, SCREEN_WIDTH
    mul  $t1, $t1, PIXEL_SIZE
    mul  $t2, $a0, PIXEL_SIZE
    add  $t0, $t0, $t1
    add  $t0, $t0, $t2

draw_doubleJumpEnabler_row:
    move $t3, $t0        
    li   $t5, 0          
draw_doubleJumpEnabler_col:
    sw   $t7, 0($t0)     
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt  $t5, $a2, draw_doubleJumpEnabler_col

    move $t0, $t3        
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE
    add  $t0, $t0, $t6    
    addi $t4, $t4, 1
    blt  $t4, $a3, draw_doubleJumpEnabler_row
    jr   $ra 

draw_jetpack:
    la   $t0, jetpack
    lw   $a0, 0($t0)      # x
    lw   $a1, 4($t0)      # y
    lw   $a2, 8($t0)      # width
    lw   $a3, 12($t0)     # height
    la   $t8, jetpackColor   # load address of capyColor
    lw   $t7, 0($t8)      # load the current capyColor from memory
    li   $t4, 0          # row counter

    li   $t0, BASE_ADDRESS
    mul  $t1, $a1, SCREEN_WIDTH
    mul  $t1, $t1, PIXEL_SIZE
    mul  $t2, $a0, PIXEL_SIZE
    add  $t0, $t0, $t1
    add  $t0, $t0, $t2

draw_jetpack_row:
    move $t3, $t0        
    li   $t5, 0          # column counter
draw_jetpack_col:
    sw   $t7, 0($t0)     # a pixel using the loaded capyColor
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt  $t5, $a2, draw_jetpack_col

    move $t0, $t3        # Reset to row start
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE
    add  $t0, $t0, $t6    # Move down one row
    addi $t4, $t4, 1
    blt  $t4, $a3, draw_jetpack_row
    jr   $ra

draw_scoreBar:
    la   $t0, scoreBar
    lw   $a0, 0($t0)      # x
    lw   $a1, 4($t0)      # y
    lw   $a2, 8($t0)      # width
    lw   $a3, 12($t0)     # height
    la   $t8, blackColor  # load address of capyColor
    lw   $t7, 0($t8)      # load the current capyColor from memory
    li   $t4, 0          # row counter

    li   $t0, BASE_ADDRESS
    mul  $t1, $a1, SCREEN_WIDTH
    mul  $t1, $t1, PIXEL_SIZE
    mul  $t2, $a0, PIXEL_SIZE
    add  $t0, $t0, $t1
    add  $t0, $t0, $t2

draw_scoreBar_row:
    move $t3, $t0        
    li   $t5, 0   
draw_scoreBar_col:
    sw   $t7, 0($t0)    
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt  $t5, $a2, draw_scoreBar_col

    move $t0, $t3       
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE
    add  $t0, $t0, $t6   
    addi $t4, $t4, 1
    blt  $t4, $a3, draw_scoreBar_row
    jr   $ra

update_scoreBar:
    la   $t0, scoreBarIn      
    lw   $a0, 0($t0)          # x coordinate.
    lw   $a1, 4($t0)          # y coordinate.
    lw   $a2, 8($t0)          # original width.
    lw   $a3, 12($t0)         # height.
    la   $t8, redColor        # load address of redColor.
    lw   $t7, 0($t8)          # load redColor value from memory.


    la   $t9, score         
    lw   $t9, 0($t9)        
    mult $a2, $t9          
    mflo $t5               # t5 = (a2 * score).
    addi $a2, $t5, 1       # a2 = 1 + (a2 * score).

    li   $t4, 0          

    li   $t0, BASE_ADDRESS
    mul  $t1, $a1, SCREEN_WIDTH   
    mul  $t1, $t1, PIXEL_SIZE      
    mul  $t2, $a0, PIXEL_SIZE     
    add  $t0, $t0, $t1           
    add  $t0, $t0, $t2            

draw_scoreBarIn_row:
    move $t3, $t0        
    li   $t5, 0         
draw_scoreBarIn_col:
    sw   $t7, 0($t0)     
    addi $t0, $t0, PIXEL_SIZE  
    addi $t5, $t5, 1     
    blt  $t5, $a2, draw_scoreBarIn_col  #

    move $t0, $t3        
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE  
    add  $t0, $t0, $t6  
    addi $t4, $t4, 1     
    blt  $t4, $a3, draw_scoreBarIn_row 
    jr   $ra

    
#CHECK CAPY ALIVE
check_capy_alive:
    la   $t0, health
    # Check if health is 0.
    lw   $t2, 0($t0)
    bnez $t2, continue_game  # if health != 0, skip game over
    
    jal game_over
    
 continue_game:
    #jal game_loop 
    jr $ra

#CHECK CAPY WIN
check_capy_win:
    la   $t0, score         # load address of score
    lw   $t2, 0($t0)        # load score value into $t2
    li   $t3, 5             # set 5 in $t3 for comparison
    bne  $t2, $t3, continue_game_win   # if score != 5, continue game
    jal  game_win           # if score == 5, call game_win
continue_game_win:
    jr   $ra                # return to caller

game_win:
    jal clear_screen         
    la   $s0, gameWinData    
    li   $s1, 28             # 28

game_win_loop:
    beqz $s1, after_game_win  # When count reaches 0, finish.
    
    lw   $a0, 0($s0)         # x coordinate.
    lw   $a1, 4($s0)         # y coordinate.
    lw   $a2, 8($s0)         # width.
    lw   $a3, 12($s0)        # height.
    jal  draw_game_win       
    
    addi $s0, $s0, 16       
    addi $s1, $s1, -1      
    j    game_win_loop

after_game_win:
    li   $v0, 10            
    syscall
    
    
draw_game_win:
    li   $t0, BASE_ADDRESS         
    mul  $t1, $a1, SCREEN_WIDTH      # t1 = y * SCREEN_WIDTH.
    mul  $t1, $t1, PIXEL_SIZE        # Scale row offset.
    mul  $t2, $a0, PIXEL_SIZE        # t2 = x * PIXEL_SIZE.
    add  $t0, $t0, $t1              
    add  $t0, $t0, $t2              
    
    li   $t7, YELLOW_COLOR         
    li   $t4, 0                    
draw_game_win_row:
    move $t3, $t0                  
    li   $t5, 0                    
draw_game_win_col:
    sw   $t7, 0($t0)               
    addi $t0, $t0, PIXEL_SIZE      
    addi $t5, $t5, 1               
    blt  $t5, $a2, draw_game_win_col  
    
    move $t0, $t3                  # row.
    li   $t6, SCREEN_WIDTH
    mul  $t6, $t6, PIXEL_SIZE      #  bytes per row.
    add  $t0, $t0, $t6            #  pointer to the next row.
    addi $t4, $t4, 1              #  row counter.
    blt  $t4, $a3, draw_game_win_row  #  cont
    jr   $ra

game_over:
        jal clear_screen
    la   $s0, gameOverData    
    li   $s1, 41  
    
game_over_loop:
    beqz $s1, after_game_over
    

    lw   $a0, 0($s0)       # x
    lw   $a1, 4($s0)       # y
    lw   $a2, 8($s0)       # width
    lw   $a3, 12($s0)      # height
    jal  draw_game_over
    addi $s0, $s0, 16
    addi $s1, $s1, -1
    j    game_over_loop

after_game_over:
    # Exit program.
    li   $v0, 10
    syscall
    

    
#--------draw_GAMEOVER----------
draw_game_over:
li $t0, BASE_ADDRESS 
    mul $t1, $a1, SCREEN_WIDTH
    mul $t1, $t1, PIXEL_SIZE
    mul $t2, $a0, PIXEL_SIZE
    add $t0, $t0, $t1
    add $t0, $t0, $t2
    li $t7, YELLOW_COLOR
    li $t4, 0
draw_game_over_row:
    move $t3, $t0
    li $t5, 0
draw_game_over_col:
    sw  $t7, 0($t0)
    addi $t0, $t0, PIXEL_SIZE
    addi $t5, $t5, 1
    blt $t5, $a2, draw_game_over_col

    move $t0, $t3
    li $t6, SCREEN_WIDTH
    mul $t6, $t6, PIXEL_SIZE
    add $t0, $t0, $t6
    addi $t4, $t4, 1
    blt $t4, $a3, draw_game_over_row
    jr $ra
    

check_cake_collision:
    # Load Capy's data: x, y, width, height.
    la   $t0, capy
    lw   $t1, 0($t0)    # capy.x
    lw   $t2, 4($t0)    # capy.y
    lw   $t3, 8($t0)    # capy.width
    lw   $t4, 12($t0)   # capy.height


    la   $s2, cakes    # $s2 points to the current cake.
    li   $s3, 7        # Number of cakes.

cake_collision_loop:
    beqz $s3, cake_collision_done


    lw   $t5, 0($s2)   # cake.x
    lw   $t6, 4($s2)   # cake.y
    lw   $t7, 8($s2)   # cake.width
    lw   $t8, 12($s2)  # cake.height


    beqz $t7, next_cake_collision

    #  horizontal overlap: capy.x < (cake.x + cake.width).
    add  $s4, $t5, $t7    # s4 = cake.x + cake.width.
    slt  $s5, $t1, $s4    # s5 = 1 if capy.x < cake_right.
    beqz $s5, next_cake_collision

    #  horizontal overlap: cake.x < (capy.x + capy.width).
    add  $s4, $t1, $t3    # s4 = capy.x + capy.width.
    slt  $s5, $t5, $s4    # s5 = 1 if cake.x < capy_right.
    beqz $s5, next_cake_collision

    #  vertical overlap: capy.y < (cake.y + cake.height).
    add  $s4, $t6, $t8    # s4 = cake.y + cake.height.
    slt  $s5, $t2, $s4    # s5 = 1 if capy.y < cake_bottom.
    beqz $s5, next_cake_collision

    #  vertical overlap: cake.y < (capy.y + capy.height).
    add  $s4, $t2, $t4    # s4 = capy.y + capy.height.
    slt  $s5, $t6, $s4    # s5 = 1 if cake.y < capy_bottom.
    beqz $s5, next_cake_collision

    # If we reach here, a collision is detected for this cake.
#    li   $v0, 4
 #   la   $a0, collision_msg
  #  syscall

    #  score.
    la   $t9, score
    lw   $t0, 0($t9)
    addi $t0, $t0, 1
    sw   $t0, 0($t9)

    #  capyColor
    la   $t0, capyGraphicColor
    li   $t1, 0xA020F0
    sw   $t1, 0($t0)

    # "Remove" the cake by setting its width and height to 0.
    sw   $zero, 8($s2)
    sw   $zero, 12($s2)

next_cake_collision:
    addi $s2, $s2, 16    #  pointer to the next cake ( 16 bytes).
    addi $s3, $s3, -1
    j cake_collision_loop

cake_collision_done:
    jr $ra
    
check_jetpack_collision:

    la   $t0, capy
    lw   $t1, 0($t0)    # capy.x
    lw   $t2, 4($t0)    # capy.y
    lw   $t3, 8($t0)    # capy.width
    lw   $t4, 12($t0)   # capy.height


    la   $s2, jetpack   #
    lw   $t5, 0($s2)    # jetpack.x
    lw   $t6, 4($s2)    # jetpack.y
    lw   $t7, 8($s2)    # jetpack.width
    lw   $t8, 12($s2)   # jetpack.height


    beqz $t7, jetpack_collision_done


    #  if capy.x < (jetpack.x + jetpack.width)
    add  $t9, $t5, $t7   # jetpack_right = jetpack.x + jetpack.width.
    slt  $at, $t1, $t9   # if capy.x < jetpack_right then $at = 1.
    beqz $at, jetpack_collision_done

    #  if jetpack.x < (capy.x + capy.width)
    add  $t9, $t1, $t3   # capy_right = capy.x + capy.width.
    slt  $at, $t5, $t9   # if jetpack.x < capy_right then $at = 1.
    beqz $at, jetpack_collision_done

    #  if capy.y < (jetpack.y + jetpack.height)
    add  $t9, $t6, $t8   # jetpack_bottom = jetpack.y + jetpack.height.
    slt  $at, $t2, $t9   # if capy.y < jetpack_bottom then $at = 1.
    beqz $at, jetpack_collision_done

    #  if jetpack.y < (capy.y + capy.height)
    add  $t9, $t2, $t4   # capy_bottom = capy.y + capy.height.
    slt  $at, $t6, $t9   # if jetpack.y < capy_bottom then $at = 1.
    beqz $at, jetpack_collision_done

    # Set jetpack_collided to 1.
    la   $t9, jetpack_collided
    li   $s0, 1
    sw   $s0, 0($t9)

    # "Remove" the jetpack by setting its width and height to 0.
    sw   $zero, 8($s2)
    sw   $zero, 12($s2)

jetpack_collision_done:
    jr   $ra


check_doubleJumpEnabler_collision:

    la   $t0, capy
    lw   $t1, 0($t0)    # capy.x
    lw   $t2, 4($t0)    # capy.y
    lw   $t3, 8($t0)    # capy.width
    lw   $t4, 12($t0)   # capy.height


    la   $s2, double_jump_enabler   
    lw   $t5, 0($s2)    # jetpack.x
    lw   $t6, 4($s2)    # jetpack.y
    lw   $t7, 8($s2)    # jetpack.width
    lw   $t8, 12($s2)   # jetpack.height


    beqz $t7, doubleJumpEnabler_collision_done

 
    add  $t9, $t5, $t7   # jetpack_right = jetpack.x + jetpack.width.
    slt  $at, $t1, $t9   # if capy.x < jetpack_right then $at = 1.
    beqz $at, doubleJumpEnabler_collision_done

    # Check if jetpack.x < (capy.x + capy.width)
    add  $t9, $t1, $t3   # capy_right = capy.x + capy.width.
    slt  $at, $t5, $t9   # if jetpack.x < capy_right then $at = 1.
    beqz $at, doubleJumpEnabler_collision_done

    # Vertical overlap check:
    # Check if capy.y < (jetpack.y + jetpack.height)
    add  $t9, $t6, $t8   # jetpack_bottom = jetpack.y + jetpack.height.
    slt  $at, $t2, $t9   # if capy.y < jetpack_bottom then $at = 1.
    beqz $at, doubleJumpEnabler_collision_done

    # Check if jetpack.y < (capy.y + capy.height)
    add  $t9, $t2, $t4   # capy_bottom = capy.y + capy.height.
    slt  $at, $t6, $t9   # if jetpack.y < capy_bottom then $at = 1.
    beqz $at, doubleJumpEnabler_collision_done

    # If we reach here, a collision is detected.
    # Set jetpack_collided to 1.
    la   $t9, double_jump_enabled
    li   $s0, 1
    sw   $s0, 0($t9)

    # "Remove" the jetpack by setting its width and height to 0.
    sw   $zero, 8($s2)
    sw   $zero, 12($s2)

doubleJumpEnabler_collision_done:
    jr   $ra

check_platform_collision:
    # Load capy's data.
    la   $t0, capy
    lw   $s0, 0($t0)    # capy x
    lw   $s1, 4($t0)    # capy y
    lw   $s2, 8($t0)    # capy width
    lw   $s3, 12($t0)   # capy height

    li   $t3, 0         # collision flag = 0

    # Set up pointer to platforms and number of platforms.
    la   $t7, floors
    li   $t8, 11         # Number of platforms (adjust if more platforms are added)

platform_loop:
    beqz $t8, plat_loop_end

    # Load current platform data: x, y, width, height.
    lw   $t4, 0($t7)    # platform x
    lw   $t5, 4($t7)    # platform y
    lw   $t6, 8($t7)    # platform width
    lw   $t9, 12($t7)   # platform height

    # --- Horizontal overlap check ---
    # Check if capy.x < (platform.x + platform.width)
    add  $t2, $t4, $t6  # platform right edge = platform.x + platform.width
    slt  $at, $s0, $t2  # if capy.x < platform.right then $at = 1
    beqz $at, plat_next

    # Check if platform.x < (capy.x + capy.width)
    add  $t2, $s0, $s2  # capy right edge = capy.x + capy.width
    slt  $at, $t4, $t2  # if platform.x < capy.right then $at = 1
    beqz $at, plat_next

    # --- Vertical collision check ---
    # Compute capy's bottom = capy.y + capy.height.
    add  $t2, $s1, $s3
    # If capy's bottom is already below the platform, skip this platform.
    slt  $at, $t5, $t2  # if platform.y < capy.bottom then $at = 1
    bnez $at, plat_next

    # Simulate the next gravity step: if (capy.bottom + 1) >= platform.y then collision.
    addi $t2, $t2, 1   # capy.bottom + 1
    slt  $at, $t2, $t5  # if (capy.bottom + 1) < platform.y then $at = 1
    bnez $at, plat_next

    # Collision detected: snap capy's y to (platform.y - capy.height).
    sub  $s1, $t5, $s3      # new capy.y = platform.y - capy.height
    li   $t3, 1           # set collision flag

    j    plat_loop_end


plat_next:
    addi $t7, $t7, 16  # Move pointer to next platform (each platform is 16 bytes)
    addi $t8, $t8, -1
    j    platform_loop

plat_loop_end:
    beqz $t3, apply_gravity
    j    store_capy

apply_gravity:
    addi $s1, $s1, 1

store_capy:
    la   $t0, capy
    sw   $s0, 0($t0)
    sw   $s1, 4($t0)
    sw   $s2, 8($t0)
    sw   $s3, 12($t0)
    jr $ra
    

update_physics:
    # --- Load capy's parameters ---
    la   $t0, capy         # $t0 = address of capy
    lw   $t1, 0($t0)       # t1 = capy.x
    lw   $t2, 4($t0)       # t2 = capy.y
    lw   $t3, 8($t0)       # t3 = capy.width
    lw   $t4, 12($t0)      # t4 = capy.height

    addi $sp, $sp, -4
    sw   $t4, 0($sp)

    la   $t5, vel         # pointer to vel
    lw   $t6, 0($t5)      # t6 = vertical velocity
    add  $t2, $t2, $t6    # new y = old y + velocity
    sw   $t2, 4($t0)      # store updated capy.y

    addi $t6, $t6, 1
    sw   $t6, 0($t5)

    add  $t7, $t2, $t4    # t7 = capy.bottom (y + height)

    la   $t8, floors   # pointer to platforms array
    li   $t9, 11          # number of platforms

collision_loop:
    beqz $t9, collision_end

    # Load current platform data.
    lw   $s0, 0($t8)      # s0 = platform.x
    lw   $s1, 4($t8)      # s1 = platform.y
    lw   $s2, 8($t8)      # s2 = platform.width
    # (Platform height not needed for this collision test.)

    # --- Horizontal collision check ---
    # Condition 1: capy.x < (platform.x + platform.width)
    add  $s3, $s0, $s2    # s3 = platform.x + platform.width (right edge)
    slt  $at, $t1, $s3    # if capy.x < platform right edge, then at = 1
    beqz $at, next_platform

    # Condition 2: platform.x < (capy.x + capy.width)
    add  $s3, $t1, $t3    # s3 = capy.x + capy.width (capy right edge)
    slt  $at, $s0, $s3    # if platform.x < capy right edge, then at = 1
    beqz $at, next_platform

    # --- Vertical collision check ---
    # Check if (capy.bottom + 1) is >= platform.y.
    addi $s3, $t7, 1      # s3 = capy.bottom + 1
    slt  $at, $s3, $s1    # if (capy.bottom+1) < platform.y, then no collision
    bnez $at, next_platform

    # --- Collision detected: snap capy onto the platform ---
    sub  $t2, $s1, $t4       # new capy.y = platform.y - capy.height
    la   $s5, capy
    sw   $t2, 4($s5)         # update capy's y (using a register loaded with capy address)
    # Reset vertical velocity to 0.
    la   $t5, vel
    li   $t6, 0
    sw   $t6, 0($t5)
    # *** Reset jumped flag so that future jump inputs are allowed ***
    la   $t7, jumped
    li   $t8, 0
    sw   $t8, 0($t7)
    j    collision_end

next_platform:
    addi $t8, $t8, 16     # move to next platform (each platform is 16 bytes)
    addi $t9, $t9, -1
    j collision_loop

collision_end:
    # --- Restore capy's height from the stack ---
    lw   $t4, 0($sp)
    addi $sp, $sp, 4
    jr $ra
    

check_water_collision:
    # Load capy's properties.
    la   $t0, capy
    lw   $t1, 0($t0)       # capy.x
    lw   $t2, 4($t0)       # capy.y
    lw   $t4, 12($t0)      # capy.height
    add  $s1, $t2, $t4     # s1 = capy's bottom (y + height)
    move $s0, $t1         # s0 = capy's x

    # Set up iteration over waterTiles.
    la   $t5, waterTiles   # pointer to waterTiles array
    li   $t6, 4           # number of water tiles

water_collision_loop:
    beqz $t6, water_collision_done   # if no more tiles, finish

    lw   $t7, 0($t5)      # water_x
    lw   $t8, 4($t5)      # water_y (top of water tile)
    lw   $t9, 8($t5)      # water_width
    # (Water tile height is not needed in the collision test.)
    add  $t1, $t7, $t9    # water_right = water_x + water_width

    # Horizontal check:
    # If capy's x < water_x, then capy is to the right of the water tile's left edge.
    slt  $at, $s0, $t7
    bnez $at, next_water_tile    # if true, skip to next tile
    # If water_right <= capy's x, then capy is to the left of the tile.
    slt  $at, $t1, $s0
    bnez $at, next_water_tile

    # Vertical check: if capy's bottom equals water tile's y.
    beq  $s1, $t8, water_collision_found
    # Otherwise, proceed to next water tile.
next_water_tile:
    addi $t5, $t5, 16     # next water tile (each tile = 16 bytes)
    addi $t6, $t6, -1     # decrement count
    j    water_collision_loop

water_collision_found:
    # Collision detected: set health = 0.
    la   $t2, health
    li   $t3, 0
    sw   $t3, 0($t2)

water_collision_done:
    jr $ra
    
climb_to_top:
    # Load capy's data.
    la   $t0, capy         # $t0 = pointer to capy
    lw   $t1, 0($t0)       # $t1 = capy's x
    lw   $t2, 4($t0)       # $t2 = capy's y
    lw   $t3, 8($t0)       # $t3 = capy's width (not used)
    lw   $t4, 12($t0)      # $t4 = capy's height
    add  $t5, $t2, $t4     # $t5 = capy's bottom (y + height)
    
    # Save capy's x, bottom, and pointer into saved registers.
    move $s0, $t1         # $s0 = capy's x
    move $s1, $t5         # $s1 = capy's bottom
    move $s2, $t0         # $s2 = pointer to capy

    # Set up pointer to the ladders array and the number of ladders.
    la   $t6, ladders     # $t6 = pointer to ladders array
    li   $t7, 3           # $t7 = number of ladders

climb_loop:
    beqz $t7, climb_done  # If no more ladders, exit

    # Load current ladder data.
    lw   $t8, 0($t6)      # $t8 = ladder.x
    lw   $t9, 4($t6)      # $t9 = ladder.top
    lw   $t0, 8($t6)      # $t0 = ladder.height

    # Compute ladder.bottom = ladder.top + ladder.height.
    add  $t0, $t9, $t0    # $t0 now holds ladder.bottom

    # Compute ladder.right edge = ladder.x + LADDER_WIDTH (LADDER_WIDTH = 3).
    move $t2, $t8         # $t2 = ladder.x
    addi $t2, $t2, 3      # $t2 = ladder right edge

    # Horizontal check: require capy's x is within [ladder.x, ladder.x+3].
    slt  $at, $s0, $t8    # if (capy_x < ladder.x)
    bnez $at, next_ladder # then skip this ladder.
    slt  $at, $t2, $s0    # if (ladder_right < capy_x)
    bnez $at, next_ladder # then skip this ladder.

    # Vertical check: does capy's bottom equal ladder.bottom?
    beq  $s1, $t0, ladder_match  # if yes, we have a match.
    j    next_ladder             # otherwise, continue to next ladder.

ladder_match:
    # Update capy's y to the ladder's top.
    sw   $t9, 4($s2)      # *capy.y = ladder.top
    j    climb_done

next_ladder:
    addi $t6, $t6, 12     # Move pointer to the next ladder (each ladder is 12 bytes)
    addi $t7, $t7, -1     # Decrement number of ladders.
    j    climb_loop

climb_done:
    jr   $ra             # Return to caller


check_keyboard:
    li   $t0, 0xffff0000      # Keyboard status register address
    lw   $t1, 0($t0)          # Read status

    beqz $t1, jetpack_reset_check
    addi $t0, $t0, 4 
    lw   $t2, 0($t0)          # ASCII code in $t2

    la   $t3, capy            # Load Capy's address
    lw   $t4, 0($t3)          # Load current x (for left/right)
    lw $t5, 4($t3)
   
    
    # 'a' for left movement (0x61)
    li   $t6, 0x61
    beq  $t2, $t6, move_left

    # 'd' for right movement (0x64)
    li   $t6, 0x64
    beq  $t2, $t6, move_right
    
    #'k' for jump movement (0x6B)
    li   $t6, 0x6B      
    beq  $t2, $t6, jump_handler
    
    # 'w' for jetpack upward movement (0x77)
    li   $t6, 0x77
    beq  $t2, $t6, do_jet_up
    
    # Check if key is 'q' (0x71) to quit.
    li   $t6, 0x71
    beq  $t2, $t6, quit_game

    # Check if key is 'r' (0x72) to restart.
    li   $t6, 0x72
    beq  $t2, $t6, restart_game


    j    check_keyboard_return

#------------------------------------------------------------
do_jet_up:
    la   $t0, jetpack_collided       # Pointer to jumped count.
    lw   $t1, 0($t0)       # t1 = current jump count.
    
    beqz  $t1, jetpack_done   # If jumped count >= 2, no more jumps allowed.
    
    # Initiate jump: set vertical velocity to -5.
    la   $t0, vel         # Get address of vertical velocity.
    li   $t3, -5          # Jump impulse.
    sw   $t3, 0($t0)      # Update vertical velocity.
    
    # Increment jump count.
    #addi $t1, $t1, 1      # t1 = t1 + 1.
    #la   $t0, jumped      # Get pointer to jumped variable.
    #sw   $t1, 0($t0)      # Store updated jump count.
    
jetpack_done:
    jr   $ra              # Return.

do_reset:
    # Simulate one frame passage.
    jal jetpack_reset_check
    


#-----------------------------------------------------------
quit_game:
    li   $v0, 10         # Exit syscall.
    syscall

#-----------------------------------------------------------
restart_game:
    # Reset game state as needed. For now, jump back to main.
    j    main

jetpack_reset_check:
    la   $t0, jetpack_collided   # Address of jetpack flag.
    lw   $t1, 0($t0)             # t1 = current flag.
    beqz $t1, ret_reset          # If flag already 0, return.
    la   $t2, jetpack_timer      # Address of timer.
    lw   $t3, 0($t2)             # t3 = current timer.
    addi $t3, $t3, 1             # Increment timer.
    sw   $t3, 0($t2)             # Store timer.
    li   $t4, 100                # Threshold = 40 frames.
    blt  $t3, $t4, ret_reset     # If timer < 40, do nothing.
    # Reset flag and timer.
    li   $t1, 0
    sw   $t1, 0($t0)             # Reset jetpack_collided to 0.
    li   $t3, 0
    sw   $t3, 0($t2)             # Reset jetpack_timer to 0.
ret_reset:
    jr   $ra
#------------------------------------------------------------
jump_handler:
    la   $t0, jumped       #  to jumped count.
    lw   $t1, 0($t0)       # t1 = current jump count.
    
    la   $t9, double_jump_enabled  
    lw   $t8, 0($t9)               # t8 = double_jump_enabled flag.
    beqz $t8, set_single_max       #  flag is 0, only one jump is allowed.
    li   $t4, 2                   
    j    set_max_done
set_single_max:
    li   $t4, 1                   #  one jump allowed.
set_max_done:
    bge  $t1, $t4, jump_done      #  jumped count >= maximum allowed, do nothing.
    
    la   $t0, vel         
    li   $t3, -5         
    sw   $t3, 0($t0)      
    
    addi $t1, $t1, 1      # t1 = t1 + 1.
    la   $t0, jumped      
    sw   $t1, 0($t0)      
    
jump_done:
    jr   $ra              


#------------------------------------------------------------
move_left:
    blez $t4, check_keyboard_return
    addi $t4, $t4, -2
    sw   $t4, 0($t3)    
    j    check_keyboard_return

#------------------------------------------------------------
move_right:
    li   $t7, SCREEN_WIDTH
    sub  $t7, $t7, 6     
    bge  $t4, $t7, check_keyboard_return
    addi $t4, $t4, 2
    sw   $t4, 0($t3)     
    j    check_keyboard_return


check_keyboard_return:
    jr   $ra
