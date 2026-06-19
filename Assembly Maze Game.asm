[org 0x0100]

jmp start

; ============ DATA SECTION ============

player_pos: dw 0
player_dir: dw 2
timer_count: db 0
old_timer: dd 0
old_keyboard: dd 0
game_over: db 0

msg_win: db 'Game Win'
msg_lost: db 'Game Lost'

; ============ CLEAR SCREEN ============

clrscr:
push ax
push cx
push di
push es
mov ax, 0xb800
mov es, ax
xor di, di
mov ax, 0x0720
mov cx, 2000
cld
rep stosw
pop es
pop di
pop cx
pop ax
ret

; ============ PLACE OBSTACLES ============

place_obstacles:
push ax
push bx
push cx
push dx
push di
push es
mov ax, 0xb800
mov es, ax

; ===== LEFT VERTICAL (col 8, rows 4-12) =====
mov bx, 8
mov cx, 4
left_vert_loop:
mov ax, cx
mov dx, 80
mul dx
add ax, bx
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
inc cx
cmp cx, 13
jl left_vert_loop

; ===== CENTER VERTICAL (col 38, rows 7-15)=====
mov bx, 38
mov cx, 7
center_vert_loop:
mov ax, cx
mov dx, 80
mul dx
add ax, bx
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
inc cx
cmp cx, 16
jl center_vert_loop

; ===== RIGHT VERTICAL (col 46, rows 3-11) =====
mov bx, 46
mov cx, 3
right_vert_loop:
mov ax, cx
mov dx, 80
mul dx
add ax, bx
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
inc cx
cmp cx,12
jl right_vert_loop

; ===== FIRST HORIZONTAL (row 5, cols 15-29) =====
mov ax, 5
mov dx, 80
mul dx
add ax, 15
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220

; ===== SECOND HORIZONTAL (row 5, cols 55-68) =====
mov ax, 5
mov dx, 80
mul dx
add ax, 55
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220


; ===== THIRD HORIZONTAL (row 14, cols 17-31) =====
mov ax, 14
mov dx, 80
mul dx
add ax, 17
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2 
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220
add di, 2
mov word [es:di], 0x2220


; ===== RIGHT BOUNDARY (col 79, all rows) =====
mov bx, 79
mov cx, 0
right_boundary:
mov ax, cx
mov dx, 80
mul dx
add ax, bx
shl ax, 1
mov di, ax
mov word [es:di], 0x2220
inc cx
cmp cx, 25
jl right_boundary

pop es
pop di
pop dx
pop cx
pop bx
pop ax
ret

; ============ PLACE GOAL ============

place_goal:
push ax
push di
push es
mov ax, 0xb800
mov es, ax
xor di, di
mov word [es:di], 0x4420
pop es
pop di
pop ax
ret

; ============ PLACE PLAYER ============

place_player:
push ax
push bx
push di
push es
mov ax, 0xb800
mov es, ax
mov ax, 24
mov bx, 80
mul bx
add ax, 40
shl ax, 1
mov di, ax
mov [player_pos], di
mov word [es:di], 0x1F2A
pop es
pop di
pop bx
pop ax
ret

; ============ MOVE PLAYER ============

move_player:
push ax
push bx
push di
push es
mov ax, 0xb800
mov es, ax
mov di, [player_pos]
mov bx, [player_dir]

cmp bx, 0
je calc_up
cmp bx, 1
je calc_down
cmp bx, 2
je calc_right
cmp bx, 3
je calc_left
jmp move_done

calc_up:
sub di, 160
cmp di, 0
jl move_done
jmp check_new_pos

calc_down:
add di, 160
cmp di, 4000
jge move_done
jmp check_new_pos

calc_right:
add di, 2
cmp di, 4000
jge move_done
jmp check_new_pos

calc_left:
mov ax, di
shr ax, 1
xor dx, dx
mov bx, 80
div bx
cmp dx, 0
je move_done
sub di, 2
jmp check_new_pos

check_new_pos:
mov ax, [es:di]
cmp ax, 0x4420
je goal_reached
cmp ax, 0x2220
je collision_detected

push di
mov di, [player_pos]
mov word [es:di], 0x0720
pop di
mov [player_pos], di
mov word [es:di], 0x1F2A
jmp move_done

collision_detected:
mov byte [game_over], 1
jmp move_done

goal_reached:
mov byte [game_over], 2

move_done:
pop es
pop di
pop bx
pop ax
ret

; ============ KEYBOARD INTERRUPT HANDLER ============

keyboard_isr:
push ax
push es
push ax
mov ax, 0xb800
mov es, ax
pop ax

in al, 0x60

cmp al, 0x48
je set_dir_up
cmp al, 0x50
je set_dir_down
cmp al, 0x4D
je set_dir_right
cmp al, 0x4B
je set_dir_left
jmp kb_done

set_dir_up:
mov word [cs:player_dir], 0
jmp kb_done

set_dir_down:
mov word [cs:player_dir], 1
jmp kb_done

set_dir_right:
mov word [cs:player_dir], 2
jmp kb_done

set_dir_left:
mov word [cs:player_dir], 3

kb_done:
mov al, 0x20
out 0x20, al
pop es
pop ax
iret

; ============ TIMER INTERRUPT HANDLER ============

timer_isr:
push ax
cmp byte [cs:game_over], 0
jne timer_done

inc byte [cs:timer_count]
cmp byte [cs:timer_count], 2
jb timer_done

mov byte [cs:timer_count], 0
call move_player

timer_done:
mov al, 0x20
out 0x20, al
pop ax
iret

; ============ DISPLAY MESSAGE ============

display_message:
push ax
push cx
push di
push si
push es

call clrscr

mov ax, 0xb800
mov es, ax
mov di, 1920

cmp byte [game_over], 1
je show_lost

mov si, msg_win
mov cx, 8
jmp show_msg

show_lost:
mov si, msg_lost
mov cx, 9

show_msg:
lodsb
mov ah, 0x0F
stosw
loop show_msg

pop es
pop si
pop di
pop cx
pop ax
ret

; ============ MAIN START ============

start:
call clrscr
call place_obstacles
call place_goal
call place_player

xor ax, ax
mov es, ax

mov ax, [es:8*4]
mov [old_timer], ax
mov ax, [es:8*4+2]
mov [old_timer+2], ax

cli
mov word [es:8*4], timer_isr
mov [es:8*4+2], cs
sti

mov ax, [es:9*4]
mov [old_keyboard], ax
mov ax, [es:9*4+2]
mov [old_keyboard+2], ax

cli
mov word [es:9*4], keyboard_isr
mov [es:9*4+2], cs
sti

game_loop:
cmp byte [game_over], 0
je game_loop

xor ax, ax
mov es, ax

cli
mov ax, [old_timer]
mov [es:8*4], ax
mov ax, [old_timer+2]
mov [es:8*4+2], ax

mov ax, [old_keyboard]
mov [es:9*4], ax
mov ax, [old_keyboard+2]
mov [es:9*4+2], ax
sti

call display_message

mov ah, 0
int 0x16

mov ax, 0x4c00
int 0x21
