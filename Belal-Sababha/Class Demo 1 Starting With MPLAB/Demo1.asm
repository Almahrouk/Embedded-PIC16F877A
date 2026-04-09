; ============================================================
; Target MCU : PIC16F84A
; Description: Simple program demonstrating program flow,
;              bank switching, and PORT/TRIS configuration
; ============================================================

        ORG 0x00          ; Reset vector: execution starts here after reset
        MOVLW 0x20        ; Load literal value 0x20 into W register (Working register)
        GOTO 0x20         ; Jump to program location 0x20

; ------------------------------------------------------------
; Main Program
; ------------------------------------------------------------
        ORG 0x20          ; Place main code starting at address 0x20

        ADDLW 0x01        ; W = W + 1 (increment W register)

	; TRISB = 0xF0 
        BSF 0x03, 5       ; Set RP0 bit in STATUS register ? switch to Bank 1
                          ; (needed to access TRIS registers)
        MOVLW 0xF0        ; Load 11110000 into W
        MOVWF 0x06        ; TRISB = 0xF0 ? upper 4 bits input, lower 4 bits output

	; PORTB = 0xFF
        BCF 0x03, 5       ; Clear RP0 bit ? switch back to Bank 0
        MOVLW 0xFF        ; Load 0xFF into W
        MOVWF 0x06        ; PORTB = 0xFF ? set all PORTB pins HIGH

        CLRF 0x0C         ; Clear register at address 0x0C (general-purpose register)

; ------------------------------------------------------------
; Infinite Loop
; ------------------------------------------------------------
here:   GOTO here         ; Stay here forever (halt program execution)

        END               ; End of program (assembler directive)