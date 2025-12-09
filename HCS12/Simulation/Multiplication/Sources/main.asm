;**************************************************************
;* Multiplying Two Unsigned 8-bit Numbers                     *
;**************************************************************

; export symbols
            XDEF Entry, _Startup      ; export 'Entry' symbol
            ABSENTRY Entry            ; for absolute assembly: mark this as application entry point


; Include derivative-specific definitions 
		INCLUDE 'derivative.inc' 


;**************************************************************
;*                      Code Section                          *
;**************************************************************
            ORG   $3000               ; Following variables will be stored $3000 onwards

MULTIPLICAND    FCB   01              ; First Number - preload 1 for test
MULTIPLIER      FCB   02              ; Second Number - preload 2 for test
PRODUCT         RMB   2               ; Result of multiplicatiom

;**************************************************************
;*                Actual Program Starts Here                  *
;**************************************************************
            ORG   $4000
Entry:
_Startup:
            LDAA   MULTIPLICAND       ; Get the MULTIPLICAND into Accumulator A     
            LDAB   MULTIPLIER         ; Get the MULTIPLIER into Accumulator B
            MUL                       ; Unsigned multiplication
            STD    PRODUCT            ; Assign the result into PRODUCT
            
            SWI                       ; Break to the monitor

;**************************************************************
;*                 Interrupt Vectors                          *
;**************************************************************
            ORG   $FFFE
            DC.W  Entry               ; Reset Vector
            

