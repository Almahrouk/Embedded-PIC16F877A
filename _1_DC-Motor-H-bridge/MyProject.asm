
_main:

;MyProject.c,7 :: 		void main() {
;MyProject.c,8 :: 		TRISC.RC0 = 0;
	BCF        TRISC+0, 0
;MyProject.c,9 :: 		TRISC.RC1 = 0;
	BCF        TRISC+0, 1
;MyProject.c,10 :: 		TRISC.RC2 = 0;               // PORT C: PIN RC2 -> OUTPUT
	BCF        TRISC+0, 2
;MyProject.c,11 :: 		TRISC.RD0 = 1;               // PORT D: PIN RD0 -> INPUT
	BSF        TRISC+0, 0
;MyProject.c,12 :: 		EN = 0;                      // CLEAR EN PIN
	BCF        PORTC+0, 2
;MyProject.c,13 :: 		MTR_1 = 0;                   // CLEAR MTR_1 PIN
	BCF        PORTC+0, 0
;MyProject.c,14 :: 		MTR_2 = 0;
	BCF        PORTC+0, 1
;MyProject.c,15 :: 		while(1)
L_main0:
;MyProject.c,17 :: 		EN = 1;
	BSF        PORTC+0, 2
;MyProject.c,18 :: 		if (SW)
	BTFSS      PORTD+0, 0
	GOTO       L_main2
;MyProject.c,20 :: 		MTR_1 = 1;
	BSF        PORTC+0, 0
;MyProject.c,21 :: 		MTR_2 = 0;
	BCF        PORTC+0, 1
;MyProject.c,22 :: 		}
	GOTO       L_main3
L_main2:
;MyProject.c,25 :: 		MTR_1 = 0;
	BCF        PORTC+0, 0
;MyProject.c,26 :: 		MTR_2 = 1;
	BSF        PORTC+0, 1
;MyProject.c,27 :: 		}
L_main3:
;MyProject.c,28 :: 		}
	GOTO       L_main0
;MyProject.c,30 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
