// Nand2Tetris Capstone: Make the Computer Draw a Box
// Roll number: 2501730299
// K = 99; X = 99; width = 64 pixels; height = 20 rows.
// Screen word 6 starts at x=96. X=99 is pixel offset 3.
// First word mask 0x1FFF draws x=99..111; last mask 0xE000 draws x=160..162.
// Hold any keyboard key to draw; release it to erase.

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JNE
    @ERASE
    0;JMP

// Draw 20 rows, 64 pixels wide, beginning at x=99.
(DRAW)
    @SCREEN
    D=A
    @6
    D=D+A
    @R12
    M=D
    @20
    D=A
    @R14
    M=D

(DRAW_ROW)
    @R12
    D=M
    @R13
    M=D

    // First partial word: 13 pixels (x=99 through x=111).
    @8191
    D=A
    @R13
    A=M
    M=D

    // Three complete words: 16 pixels each.
    @R13
    M=M+1
    @R13
    A=M
    M=-1

    @R13
    M=M+1
    @R13
    A=M
    M=-1

    @R13
    M=M+1
    @R13
    A=M
    M=-1

    // Last partial word: 3 pixels (x=160 through x=162).
    @R13
    M=M+1
    @8191
    D=A
    D=!D
    @R13
    A=M
    M=D

    // Next screen row is 32 words later.
    @32
    D=A
    @R12
    M=D+M
    @R14
    M=M-1
    D=M
    @DRAW_ROW
    D;JGT
    @LOOP
    0;JMP

// Clear the same 5 words across the same 20 rows.
(ERASE)
    @SCREEN
    D=A
    @6
    D=D+A
    @R12
    M=D
    @20
    D=A
    @R14
    M=D

(ERASE_ROW)
    @R12
    D=M
    @R13
    M=D

    @R13
    A=M
    M=0
    @R13
    M=M+1
    @R13
    A=M
    M=0
    @R13
    M=M+1
    @R13
    A=M
    M=0
    @R13
    M=M+1
    @R13
    A=M
    M=0
    @R13
    M=M+1
    @R13
    A=M
    M=0

    @32
    D=A
    @R12
    M=D+M
    @R14
    M=M-1
    D=M
    @ERASE_ROW
    D;JGT
    @LOOP
    0;JMP
