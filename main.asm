#include "p16f84a.inc"	; This includes PIC16F84A definitions for the MPASM assembler

;priskiriame pavadinimus registrams
DelayCounter EQU 0X0C
portb 	EQU 06 
porta 	EQU 05

	
    BSF STATUS, RP0		;pasirenkame atminties bank 1
    CLRF TRISB 			;nustatome B kojeles kaip isejimus
	MOVLW b'11111100' 	;perkeliame reiksme i W registra
    MOVWF TRISA			;nustatome A pirmas kojeles kaip isejimus ,o likusias kaip iejimus
    BCF STATUS, RP0		;pasirenkame atminties bank 0
    CLRF portb			;isvalome portb (06) registra
	GOTO main			;einame i main papograme


main	
	
	CALL is0Pressed		;kvieciame is0Pressed 
	CALL is1Pressed		;kvieciame is1Pressed
	CALL is2Pressed		;kvieciame is2Pressed
	CALL is3Pressed		;kvieciame is3Pressed
	CALL is4Pressed		;kvieciame is4Pressed
	CALL is5Pressed		;kvieciame is5Pressed
	CALL is6Pressed		;kvieciame is6Pressed
	CALL is7Pressed		;kvieciame is7Pressed
	CALL is8Pressed		;kvieciame is8Pressed
	CALL is9Pressed		;kvieciame is9Pressed
	GOTO main			;einame i main (nesibaigiantis ciklas) 

;PORTA isvedimo reiksmes
;RA0 RA1	DCD_2TO4	DCD_2TO4(invertuotas)	KEY_PAD(eilute)
; 0   0  	  0111			1000					1
; 1   0  	  1011			0100					2
; 0   1  	  1101			0010					3
; 1   1  	  1110			0001					4


;PORTB veikimas
;jei mygtukas paspaustas (paspaustas 5)
;dabartinis PORTB 00010010 (12)
;pastumiame <--- 4 kartus i kaire
;dabartinis PORTB 00100000 (20)
;pridedame 5 00100000 + 00000101
;dabartinis PORTB 00100101 (25)

is0Pressed				;tikriname ar 0 mygtukas buvo paspaustas
	MOVLW b'11'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine eilute
	MOVLW b'10111'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 0				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro 
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is1Pressed				;tikriname ar 1 mygtukas buvo paspaustas
	MOVLW b'10'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 3 eilute
	MOVLW b'11010'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 1				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is2Pressed				;tikriname ar 2 mygtukas buvo paspaustas
	MOVLW b'10'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 3 eilute
	MOVLW b'10110'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 2				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is3Pressed				;tikriname ar 3 mygtukas buvo paspaustas
	MOVLW b'10'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 3 eilute
	MOVLW b'01110'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 3				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is4Pressed				;tikriname ar 4 mygtukas buvo paspaustas
	MOVLW b'01'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 2 eilute
	MOVLW b'11001'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 4				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is5Pressed				;tikriname ar 5 mygtukas buvo paspaustas
	MOVLW b'01'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 2 eilute
	MOVLW b'10101'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 5				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is6Pressed				;tikriname ar 6 mygtukas buvo paspaustas
	MOVLW b'01'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 2 eilute
	MOVLW b'01101'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 6				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is7Pressed				;tikriname ar 7 mygtukas buvo paspaustas
	MOVLW b'00'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 1 eilute
	MOVLW b'11000'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 7				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is8Pressed				;tikriname ar 8 mygtukas buvo paspaustas
	MOVLW b'00'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 1 eilute
	MOVLW b'10100'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 8				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN

is9Pressed				;tikriname ar 9 mygtukas buvo paspaustas
	MOVLW b'00'			;perkeliame reiksme i W registra
	MOVWF porta			;perkeliame W reiksme i porta (5) registra si reiksme atitinka klavaituros paskutine 1 eilute
	MOVLW b'01100'		;perkeliame reiksme i W registra
	SUBWF porta,W		;atimame W reiksme is porta reiksmes
	BTFSS STATUS,Z		;jei rezultatas lygus 0 praleidziame sekancia kodo eilute
	RETURN
	CALL shiftBits		;kvieciame shiftBits
	MOVLW 9				;perkeliame  reiksme i W registra
	ADDWF portb,W		;pridedame portb prie W registro
	MOVWF portb			;perkeliame W registro reiksme i portb (6) registra ,atvaizduojame displejuose
	CALL DELAY			;kvieciame DELAY
	RETURN



							;4Mhz
							;9 mikro sekundziu uzdelsimas
DELAY					
	MOVLW 0X02				;1
	MOVWF DelayCounter		;1
	LOOP
		DECFSZ DelayCounter	;2
		GOTO LOOP			;2+1
		
		
	RETURN					;2
	
shiftBits			;pastumeme portb registra 4 kartus i kaire
	
	BCF STATUS,C	;isvalome STATUS regsitro Carry/Pernesimo veliavele tam kad perstumti bitai negryztu is kitos puses
	RLF portb		;pastumiame portb registra i kaire
	BCF STATUS,C	;kartojame 4 kartus
	RLF portb
	BCF STATUS,C
	RLF portb
	BCF STATUS,C
	RLF portb
	BCF STATUS,C
	RETURN

END
