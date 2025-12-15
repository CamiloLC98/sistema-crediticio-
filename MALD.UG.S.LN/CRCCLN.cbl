      *************************************************************
      *                                                           *
      *   PROGRAMA CREAR CRONOGRAMA LN CICS-DB2 SISTEMA CREDITOS  *    
      *                                                           *
      *************************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCCLN.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01  WS-FILAS.                                            
           05 WS-FILA OCCURS 16 TIMES.                          
              10 WS-TXT-FILA PIC X(78).

       01  WS-FECHA-FORMATEADA.
           05 WS-AAAA                PIC 9(4).
           05 WS-MM                  PIC 9(2).
           05 WS-DIA                 PIC 9(2).  
       
       01  WS-FECHA-TXT.
           05 WS-DIA-TXT   PIC X(2).
           05 WS-MM-TXT    PIC X(2).
           05 WS-AAAA-TXT  PIC X(4).  

       01  FECHA-ACTUAL    PIC X(10).        
             
       01  WS-VARIABLES.
           05 WS-TASA-ANUAL          PIC S9(9)V999.
           05 WS-TASA-MENSUAL        PIC S9(9)V999.
           05 WS-TASA-QUINCENAL      PIC S9(9)V999.
           05 WS-TASA-ELEJIDA        PIC S9(9)V999.
           05 WS-POTENCIA            PIC S9(9)V999.
           05 WS-RECIDUO             PIC S9(9)V999.
           05 WS-A                   PIC S9(9)V999.                 
           05 WS-IK                  PIC S9(9)V999.
           05 WS-CK                  PIC S9(9)V999.
           05 WS-SK                  PIC S9(9)V999.
           05 WS-IDX                 PIC 9(2).
           05 WS-TOTAL-INT           PIC S9(9)V999.
           05 WS-TOTAL-PGO           PIC S9(9)V999.

       01  WS-MASCARA.
           05 Z-VALOR-CUOTA          PIC ZZ.ZZZ.ZZZ,99.
           05 Z-INTERES              PIC ZZ.ZZZ.ZZZ,99.
           05 Z-CAPITAL              PIC ZZ.ZZZ.ZZZ,99.
           05 Z-SALDO                PIC ZZ.ZZZ.ZZ9,99.  
           05 Z-TT-INT               PIC ZZ.ZZZ.ZZ9,99.  
           05 Z-MONTO                PIC ZZ.ZZZ.ZZ9,99.
           05 Z-TT-PGO               PIC ZZ.ZZZ.ZZ9,99.

       01  WS-CALCULO-TABLAS.
           05 WS-CALCULO-TABLA OCCURS 16 TIMES.
              10 WS-N-CUOTA             PIC 9(2).
              10 WS-FECHA               PIC X(10).
              10 WS-VALOR-CUOTA         PIC S9(8)V99.
              10 WS-INTERES             PIC S9(8)V99.
              10 WS-CAPITAL             PIC S9(8)V99.
              10 WS-PAGADO              PIC X(8).
              10 WS-SALDO               PIC S9(8)V99.

       01  WS-CREDITO.
           05  WS-MONTO              PIC 9(10).
           05  WS-PLAZO              PIC 9(3).
           05  WS-TASA               PIC 9(2).
           05  WS-FECHA-INI          PIC X(15).
           05  WS-FREQ               PIC 9(1).
           05  WS-SIS-AMO            PIC X(1). 

       01  WS-CUOTAS-T.                       
           05 WS-CUOTA-T OCCURS 16 TIMES.    
              10  CUOTA-ID       PIC X(3). 
              10  FECHA_VENC     PIC X(12).
              10  VALOR_CUOTA    PIC X(12).
              10  INTERES        PIC X(10).
              10  CAPITAL        PIC X(12).
              10  PAGADO         PIC X(8).
              10  SALDO          PIC X(13).         

       COPY CRCCMPCP.
       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA.
           PERFORM 300-CALCULAR-CUOTAS.

       100-INICIO.
           MOVE SPACES TO WS-FILAS 
           MOVE ZEROES TO WS-VARIABLES 
           MOVE ZEROES TO WS-MASCARA 
           MOVE ZEROES TO WS-CALCULO-TABLAS  
           INITIALIZE WS-CREDITO 
           INITIALIZE WS-CUOTAS-T 
           MOVE SPACES TO CR-COMMAREA
           ACCEPT WS-FECHA-FORMATEADA FROM DATE YYYYMMDD
           STRING 
              WS-DIA  DELIMITED BY SIZE 
              '/'     DELIMITED BY SIZE 
              WS-MM   DELIMITED BY SIZE 
              '/'     DELIMITED BY SIZE 
              WS-AAAA DELIMITED BY SIZE 
              INTO    FECHA-ACTUAL 
           END-STRING. 
              
       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA
           MOVE CR-TASA    TO WS-TASA 
           MOVE CR-MONTO   TO WS-MONTO 
           MOVE CR-PLAZO   TO WS-PLAZO 
           MOVE CR-FREQ    TO WS-FREQ
           MOVE CR-SIS-AMO TO WS-SIS-AMO.         

       300-CALCULAR-CUOTAS.
           EVALUATE WS-SIS-AMO 
               WHEN 'F'
                    PERFORM 310-CALCULAR-CUOTAS-FRANCES
               WHEN 'A'
                    PERFORM 350-CALCULAR-CUOTA-ALEMAN
           END-EVALUATE.        

       310-CALCULAR-CUOTAS-FRANCES.
           MOVE ZEROES TO WS-VARIABLES         
           COMPUTE WS-TASA-ANUAL = WS-TASA / 100
           COMPUTE WS-TASA-MENSUAL = WS-TASA-ANUAL / 12
           COMPUTE WS-TASA-QUINCENAL = WS-TASA-ANUAL  / 24

           EVALUATE WS-FREQ 
               WHEN 1
                    MOVE WS-TASA-MENSUAL TO WS-TASA-ELEJIDA 
               WHEN 2
                    MOVE WS-TASA-QUINCENAL TO WS-TASA-ELEJIDA 
                    COMPUTE WS-PLAZO = WS-PLAZO * 2
           END-EVALUATE                    

           COMPUTE WS-POTENCIA  = (1 + WS-TASA-ELEJIDA) ** (- WS-PLAZO)
           
           MOVE WS-MONTO TO WS-SALDO(1)

           PERFORM VARYING WS-IDX FROM 1 BY 1 UNTIL WS-IDX > WS-PLAZO 
             COMPUTE WS-VALOR-CUOTA(WS-IDX) = 
                        (WS-MONTO * WS-TASA-ELEJIDA) / (1 - WS-POTENCIA)

             IF WS-IDX = 1
                COMPUTE WS-INTERES(WS-IDX) = 
                        WS-SALDO(WS-IDX) * WS-TASA-ELEJIDA 
                COMPUTE WS-CAPITAL(WS-IDX) =
                        WS-VALOR-CUOTA(WS-IDX) - WS-INTERES(WS-IDX) 
                COMPUTE WS-SALDO(WS-IDX) = 
                        WS-SALDO(WS-IDX) - WS-CAPITAL(WS-IDX)              
             ELSE 
                COMPUTE WS-INTERES(WS-IDX) = 
                        WS-SALDO(WS-IDX - 1) * WS-TASA-ELEJIDA  
                COMPUTE WS-CAPITAL(WS-IDX) =
                        WS-VALOR-CUOTA(WS-IDX) - WS-INTERES(WS-IDX) 
                COMPUTE WS-SALDO(WS-IDX) = 
                        WS-SALDO(WS-IDX - 1) - WS-CAPITAL(WS-IDX)                              
             END-IF   

             COMPUTE WS-TOTAL-INT = WS-TOTAL-INT + WS-INTERES(WS-IDX)

             IF WS-IDX = WS-PLAZO 
                MOVE WS-SALDO(WS-IDX) TO WS-RECIDUO
                COMPUTE WS-INTERES(WS-IDX) = 
                        WS-INTERES (WS-IDX) + WS-RECIDUO
                COMPUTE WS-VALOR-CUOTA(WS-IDX) =
                        WS-CAPITAL(WS-IDX) + WS-INTERES(WS-IDX) 
                MOVE 0 TO WS-SALDO(WS-IDX) 
             END-IF         
  
             MOVE WS-IDX  TO WS-N-CUOTA(WS-IDX)

             MOVE '--------' TO WS-PAGADO(WS-IDX)
             PERFORM 420-CALCULAR-FECHA

             MOVE WS-VALOR-CUOTA(WS-IDX) TO Z-VALOR-CUOTA 
             MOVE WS-INTERES(WS-IDX) TO Z-INTERES 
             MOVE WS-CAPITAL(WS-IDX) TO Z-CAPITAL 
             MOVE WS-SALDO(WS-IDX)   TO Z-SALDO

             MOVE WS-N-CUOTA(WS-IDX)    TO CUOTA-ID(WS-IDX)
             MOVE WS-FECHA(WS-IDX)      TO FECHA_VENC(WS-IDX)
             MOVE Z-VALOR-CUOTA         TO VALOR_CUOTA(WS-IDX) 
             MOVE Z-INTERES             TO INTERES(WS-IDX) 
             MOVE Z-CAPITAL             TO CAPITAL(WS-IDX) 
             MOVE WS-PAGADO(WS-IDX)     TO PAGADO(WS-IDX) 
             MOVE Z-SALDO               TO SALDO(WS-IDX)

             MOVE WS-IDX                 TO CR-NUM-CUOTA(WS-IDX)
             MOVE WS-FECHA(WS-IDX)       TO CR-FECHA-VEN(WS-IDX)
             MOVE WS-VALOR-CUOTA(WS-IDX) TO CR-VALOR-CUOTA(WS-IDX)
             MOVE WS-INTERES(WS-IDX)     TO CR-INTERESES(WS-IDX)
             MOVE WS-CAPITAL(WS-IDX)     TO CR-CAPITAL(WS-IDX)
             MOVE WS-SALDO(WS-IDX)       TO CR-SALDO-GLOBAL(WS-IDX)

             MOVE ZEROES TO WS-MASCARA 
           END-PERFORM
           MOVE WS-TOTAL-INT TO Z-TT-INT 
           MOVE Z-TT-INT TO CR-TT-INT 

           MOVE WS-MONTO TO Z-MONTO 
           MOVE Z-MONTO  TO CR-MO-CRD 

           COMPUTE WS-TOTAL-PGO = WS-MONTO + WS-TOTAL-INT 
           MOVE WS-TOTAL-PGO TO Z-TT-PGO 
           MOVE Z-TT-PGO TO CR-TT-PGO 

           MOVE FECHA-ACTUAL TO CR-FCH-DES 

           MOVE WS-PLAZO TO CR-TOTAL-CUOTAS 

           PERFORM 400-IMPRIMIR-TABLA.

       350-CALCULAR-CUOTA-ALEMAN.
           MOVE ZEROES TO WS-VARIABLES         
           COMPUTE WS-TASA-ANUAL = WS-TASA / 100
           COMPUTE WS-TASA-MENSUAL = WS-TASA-ANUAL / 12
           COMPUTE WS-TASA-QUINCENAL = WS-TASA-ANUAL / 24

           EVALUATE WS-FREQ 
               WHEN 1
                    MOVE WS-TASA-MENSUAL TO WS-TASA-ELEJIDA 
               WHEN 2
                    MOVE WS-TASA-QUINCENAL TO WS-TASA-ELEJIDA 
                    COMPUTE WS-PLAZO = WS-PLAZO * 2
           END-EVALUATE   
           
           COMPUTE WS-CK = WS-MONTO / WS-PLAZO 
           MOVE WS-MONTO TO WS-SALDO(1)

           PERFORM VARYING WS-IDX FROM 1 BY 1 UNTIL WS-IDX > WS-PLAZO 
            IF WS-IDX = 1
               COMPUTE WS-IK = WS-SALDO(WS-IDX) * WS-TASA-ELEJIDA 
            ELSE 
               COMPUTE WS-IK = WS-SALDO(WS-IDX - 1) * WS-TASA-ELEJIDA 
            END-IF 

            COMPUTE WS-TOTAL-INT = WS-TOTAL-INT + WS-IK
                
            COMPUTE WS-A = WS-CK + WS-IK
            IF WS-IDX = 1 
               COMPUTE WS-SALDO(WS-IDX) = WS-SALDO(WS-IDX) - WS-CK 
            ELSE 
               COMPUTE WS-SALDO(WS-IDX) = WS-SALDO(WS-IDX - 1) - WS-CK
            END-IF 
            
            MOVE WS-IDX TO WS-N-CUOTA(WS-IDX)
            MOVE '--------' TO WS-PAGADO(WS-IDX)
            PERFORM 420-CALCULAR-FECHA 

            IF WS-IDX = WS-PLAZO 
               ADD WS-SALDO(WS-IDX) TO WS-IK 
               COMPUTE WS-A = WS-CK + WS-IK 
               MOVE 0 TO WS-SALDO(WS-IDX)
            END-IF 
           
            MOVE WS-A TO Z-VALOR-CUOTA 
            MOVE WS-IK TO Z-INTERES 
            MOVE WS-CK  TO Z-CAPITAL 
            MOVE WS-SALDO(WS-IDX) TO Z-SALDO
 
            MOVE WS-N-CUOTA(WS-IDX)    TO CUOTA-ID(WS-IDX)
            MOVE WS-FECHA(WS-IDX)      TO FECHA_VENC(WS-IDX)
            MOVE Z-VALOR-CUOTA         TO VALOR_CUOTA(WS-IDX) 
            MOVE Z-INTERES             TO INTERES(WS-IDX) 
            MOVE Z-CAPITAL             TO CAPITAL(WS-IDX) 
            MOVE WS-PAGADO(WS-IDX)     TO PAGADO(WS-IDX) 
            MOVE Z-SALDO               TO SALDO(WS-IDX)

            MOVE WS-IDX                TO CR-NUM-CUOTA(WS-IDX)
            MOVE WS-FECHA(WS-IDX)      TO CR-FECHA-VEN(WS-IDX)
            MOVE WS-A                  TO CR-VALOR-CUOTA(WS-IDX)
            MOVE WS-IK                 TO CR-INTERESES(WS-IDX)
            MOVE WS-CK                 TO CR-CAPITAL(WS-IDX)
            MOVE WS-SALDO(WS-IDX)      TO CR-SALDO-GLOBAL(WS-IDX)

            MOVE ZEROES TO WS-MASCARA
           END-PERFORM
           MOVE WS-TOTAL-INT TO Z-TT-INT 
           MOVE Z-TT-INT TO CR-TT-INT 

           MOVE WS-MONTO TO Z-MONTO 
           MOVE Z-MONTO  TO CR-MO-CRD 

           COMPUTE WS-TOTAL-PGO = WS-MONTO + WS-TOTAL-INT 
           MOVE WS-TOTAL-PGO TO Z-TT-PGO 
           MOVE Z-TT-PGO TO CR-TT-PGO 

           MOVE FECHA-ACTUAL TO CR-FCH-DES 

           MOVE WS-PLAZO TO CR-TOTAL-CUOTAS 

           PERFORM 400-IMPRIMIR-TABLA.

       400-IMPRIMIR-TABLA.
           MOVE SPACES TO CR-TABLA-CUOTAS 
           PERFORM VARYING WS-IDX FROM 1 BY 1 UNTIL WS-IDX > WS-PLAZO  
              STRING                                           
                 CUOTA-ID(WS-IDX)    DELIMITED BY SIZE         
                 '|'                 DELIMITED BY SIZE         
                 FECHA_VENC(WS-IDX)  DELIMITED BY SIZE         
                 '|'                 DELIMITED BY SIZE         
                 VALOR_CUOTA(WS-IDX) DELIMITED BY SIZE         
                 '|'                 DELIMITED BY SIZE         
                 INTERES(WS-IDX)     DELIMITED BY SIZE         
                 '|'                 DELIMITED BY SIZE         
                 CAPITAL(WS-IDX)     DELIMITED BY SIZE         
                 '|'                 DELIMITED BY SIZE 
                 PAGADO(WS-IDX)      DELIMITED BY SIZE 
                 '|'                 DELIMITED BY SIZE 
                 SALDO(WS-IDX)       DELIMITED BY SIZE 
              INTO                                     
                 WS-TXT-FILA(WS-IDX)                   
             END-STRING                                
           END-PERFORM  

           MOVE WS-TXT-FILA(1)  TO  CR-FILA1              
           MOVE WS-TXT-FILA(2)  TO  CR-FILA2 
           MOVE WS-TXT-FILA(3)  TO  CR-FILA3
           MOVE WS-TXT-FILA(4)  TO  CR-FILA4 
           MOVE WS-TXT-FILA(5)  TO  CR-FILA5 
           MOVE WS-TXT-FILA(6)  TO  CR-FILA6 
           MOVE WS-TXT-FILA(7)  TO  CR-FILA7 
           MOVE WS-TXT-FILA(8)  TO  CR-FILA8 
           MOVE WS-TXT-FILA(9)  TO  CR-FILA9               
           MOVE WS-TXT-FILA(10)  TO  CR-FILA10  
           MOVE WS-TXT-FILA(11)  TO  CR-FILA11 
           MOVE WS-TXT-FILA(12)  TO  CR-FILA12  
           MOVE WS-TXT-FILA(13)  TO  CR-FILA13  
           MOVE WS-TXT-FILA(14)  TO  CR-FILA14 
           MOVE WS-TXT-FILA(15)  TO  CR-FILA15  
           MOVE WS-TXT-FILA(16)  TO  CR-FILA16  
           PERFORM 600-RETORNAR-COMMAREA. 

       420-CALCULAR-FECHA.
           EVALUATE WS-FREQ
              WHEN 1
      *--- Mensual ---
                 ADD 1 TO WS-MM
                 IF WS-MM > 12
                    MOVE 1 TO WS-MM
                    ADD 1 TO WS-AAAA
                 END-IF
           
              WHEN 2
      *--- Quincenal ---
                 IF WS-DIA = 6
                    MOVE 21 TO WS-DIA
                 ELSE
                    MOVE 6 TO WS-DIA
                    ADD 1 TO WS-MM
                    IF WS-MM > 12
                       MOVE 1 TO WS-MM
                       ADD 1 TO WS-AAAA
                    END-IF
                 END-IF
           END-EVALUATE 
           MOVE WS-MM   TO WS-MM-TXT 
           MOVE WS-DIA  TO WS-DIA-TXT 
           MOVE WS-AAAA TO WS-AAAA-TXT 
           STRING  
              WS-AAAA-TXT  DELIMITED BY SIZE 
              '-'          DELIMITED BY SIZE 
              WS-MM-TXT    DELIMITED BY SIZE 
              '-'          DELIMITED BY SIZE 
              WS-DIA-TXT   DELIMITED BY SIZE
              INTO         WS-FECHA(WS-IDX) 
           END-STRING.                                   
           
       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA
           GOBACK.
