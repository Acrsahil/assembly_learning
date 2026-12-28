; What are register
; registers are the places where we can store numbers

; Al (8-bit) AH(8-bits)
; AX (16-bit) (AH | AL >> 8)
; AH -> upper 8 bit
; AL -> lower 8 bit



mov ax, 0xfff4
; AL = F3F4

; EAX  = 32 bits
; E-> (upper 16) | AX -> (lower 16 bits)
; we cannot access E bits which is upper 16 bits
mov eax, 0xf4f4ffff
; AX -> ffff
; E -> f4f4 (Remember we cannot access E seperately)


; RAX (64 bits register)
; R | EAX
; R (upper 32 bits ) EAX (lower 32 bits)


mov RAX, 0xf4f4f4f4ffffffff
; EAX = ffffffff
; R -> f4f4f4f4 (R cannot be access seperately)


; AX, CX, DX, BX
; CX (CH | CL) ; 16 bits ECX(32 bits) RCX(64 bits)
; AX (AH | AL) ; 16 bits EAX(32 bits) RAX(64 bits)
; DX (DH | DL) ; 16 bits EDX(32 bits) RDX(64 bits)
; BX (BH | BL) ; 16 bits EBX(32 bits) RBX(64 bits)


; RAX EAX AX AH AL = Mathematical operations i.e division , multiplication , substraction , 
; RCX ECX CX CH CL = Counting (loops)
; RDX EDX DX DH DL = Data I/O in and out ins
; RBX EBX BX BH BL = Expects a calling convention where we push and pop the register


; Stack Pointer
; RSP(64 bit), ESP(32 bit) AND SP(16 bits)
; it points anywhere in memory
; we decide where to point also kernal decide where to point
; push  instruction is called
; push instruction called decrements  by one word
; pop instruction called increments by one word

; RBP (64 bit) , EBP(32 bit) and BP (16 bit)
; Points to an old stack pointer. 
; Can also relatively address on the stack 


; RDI (64 bit) EDI(32 bit) (DI 16 bit)
; Used for string or data copying  instructions
; for output

; RSI(64 bit) ESI(32 bit) SI(16 bit)
; Used for string or data copying instructions for input. 
