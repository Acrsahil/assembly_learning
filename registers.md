# x86-64 Registers

Registers are small, very fast storage locations inside the CPU. They hold numbers, including memory addresses.

## Register sizes

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
| ------ | ------ | ------ | ---------- | --------- |
| RAX    | EAX    | AX     | AH         | AL        |
| RCX    | ECX    | CX     | CH         | CL        |
| RDX    | EDX    | DX     | DH         | DL        |
| RBX    | EBX    | BX     | BH         | BL        |
| RSP    | ESP    | SP     | -          | SPL       |
| RBP    | EBP    | BP     | -          | BPL       |
| RSI    | ESI    | SI     | -          | SIL       |
| RDI    | EDI    | DI     | -          | DIL       |

The smaller names are not separate registers. They are the lower parts of the 64-bit register.

```
|63                             32|31            16|15     8|7      0|
|                                 |                |   AH   |   AL   |
                                                   |<------ AX ----->|
                                  |<------------ EAX --------------->|
|<----------------------------- RAX -------------------------------->|
```

`AX = (AH << 8) | AL`

The upper 16 bits of EAX, and the upper 32 bits of RAX, have no register names of their own. To reach them, shift or rotate the value first.

## Examples

### 16-bit

```nasm
mov ax, 0xfff4          ; AH = 0xff, AL = 0xf4
```

### 32-bit

```nasm
mov eax, 0xf4f4ffff     ; AX = 0xffff, upper 16 bits = 0xf4f4
```

### 64-bit

```nasm
mov rax, 0xf4f4f4f4ffffffff   ; EAX = 0xffffffff, upper 32 bits = 0xf4f4f4f4
```

### Effect of partial writes

```nasm
mov rax, 0x1122334455667788
mov al,  0x00           ; RAX = 0x1122334455667700
mov ax,  0x0000         ; RAX = 0x1122334455660000
mov eax, 0x1            ; RAX = 0x0000000000000001
```

Writing an 8-bit or 16-bit part leaves the other bits unchanged. Writing a 32-bit register **clears the upper 32 bits**.

## Register roles

These are traditional uses and conventions. Most of these registers can also be used for general work.

| Register | Name              | Typical use                                                       |
| -------- | ----------------- | ----------------------------------------------------------------- |
| RAX      | Accumulator       | Arithmetic, implicit in `mul` and `div`, function return value    |
| RCX      | Counter           | Loop counts (`loop`, `rep`), shift counts in CL                   |
| RDX      | Data              | High half in `mul` and `div`, port number (DX) for `in` and `out` |
| RBX      | Base              | General use, preserved across function calls                      |
| RSP      | Stack pointer     | Points to the top of the stack                                    |
| RBP      | Base pointer      | Points to the current stack frame                                 |
| RSI      | Source index      | Source address for string and copy instructions                   |
| RDI      | Destination index | Destination address for string and copy instructions              |

## The stack

The stack grows **downward**, toward lower addresses. The operating system sets up the initial stack pointer, and your program can change it.

In 64-bit mode:

```nasm
push rax    ; RSP = RSP - 8, then store RAX at [RSP]
pop  rbx    ; load [RSP] into RBX, then RSP = RSP + 8
```

In 32-bit mode, `push` and `pop` of a 32-bit register move ESP by 4 bytes.

## Stack frames

RBP usually holds a fixed reference point, so local variables can be addressed relative to it.

```nasm
push rbp            ; save the old base pointer
mov  rbp, rsp       ; start a new frame
sub  rsp, 16        ; reserve space for locals

mov  qword [rbp-8], 5

mov  rsp, rbp       ; release locals
pop  rbp            ; restore the old base pointer
ret
```

## Calling conventions

RBX, RBP and RSP must be preserved by a called function, in both the System V (Linux, macOS) and Windows x64 conventions. If your function changes RBX, save and restore it:

```nasm
push rbx
; ... use rbx ...
pop  rbx
```

RSI and RDI are also preserved on Windows, but not on System V, where they carry the first arguments.
