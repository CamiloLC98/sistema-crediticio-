      **********************************************************
      *                                                        *
      *   PROGRAMA CREAR CREDITP LN CICS-DB2 SISTEMA CREDITOS  *    
      *                                                        *
      **********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCDLN.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01  WS-VARIABLES.
           05 WS-COUNT          PIC 9(2)     VALUE  0.
           05 WS-FLAG           PIC 9(1)     VALUE  1.
           05 WS-VALOR          PIC X(10)    VALUE SPACES.
           05 WS-VALOR-OUT      PIC 9(10)    VALUE ZEROES.

       COPY CRCDMPCP.
       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-VALIDAR-DATOS
           PERFORM 400-CON-VLORS-NUMERICOS
           PERFORM 500-CONSULTA-DB2.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.
        
       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.
       
       300-VALIDAR-DATOS.
           MOVE CR-OK TO CR-CODIGO-ERROR 
           MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 

           EVALUATE TRUE 
               WHEN CR-USUARIO = SPACES OR CR-USUARIO = LOW-VALUE 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-CC-CLIENTE = SPACES OR CR-CC-CLIENTE = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-DESTINO = SPACES OR CR-DESTINO = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-MONTO-X = SPACES OR CR-MONTO-X = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-PLAZO-X = SPACES OR CR-PLAZO-X = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-TASA-X = SPACES OR CR-TASA-X = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-FREQ-X = SPACES OR CR-FREQ-X = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-SIS-AMO = SPACES OR CR-SIS-AMO = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR      
           END-EVALUATE

           IF CR-FREQ-X NOT = 1 AND CR-FREQ-X NOT = 2
              MOVE CR-ERR-OPCION-INVALIDA TO CR-CODIGO-ERROR 
              MOVE CR-MSG-OPCION-INVALIDA TO CR-MENSAJE-ERROR 
           END-IF 

           IF CR-SIS-AMO NOT = 'F' AND CR-SIS-AMO NOT = 'A'
              MOVE CR-ERR-OPCION-INVALIDA TO CR-CODIGO-ERROR 
              MOVE CR-MSG-OPCION-INVALIDA TO CR-MENSAJE-ERROR 
           END-IF 

           IF CR-CODIGO-ERROR NOT = CR-OK 
              PERFORM 600-RETORNAR-COMMAREA
           END-IF.

       400-CON-VLORS-NUMERICOS.
           MOVE SPACES     TO WS-VALOR 
           MOVE CR-MONTO-X TO WS-VALOR 
           PERFORM 420-PARSE-TO-NUMBER
           MOVE WS-VALOR-OUT TO CR-MONTO  

           MOVE SPACES      TO WS-VALOR 
           MOVE CR-PLAZO-X  TO WS-VALOR 
           PERFORM 420-PARSE-TO-NUMBER 
           MOVE WS-VALOR-OUT  TO CR-PLAZO  

           MOVE SPACES      TO WS-VALOR 
           MOVE CR-TASA-X   TO WS-VALOR 
           PERFORM 420-PARSE-TO-NUMBER 
           MOVE WS-VALOR-OUT TO CR-TASA  

           MOVE SPACES      TO WS-VALOR 
           MOVE CR-FREQ-X   TO WS-VALOR 
           PERFORM 420-PARSE-TO-NUMBER 
           MOVE WS-VALOR-OUT TO CR-FREQ.

       420-PARSE-TO-NUMBER.
           MOVE 0 TO WS-COUNT 
           MOVE ZEROES TO WS-VALOR-OUT 
           MOVE 1 TO WS-FLAG 

           PERFORM VARYING WS-COUNT FROM 1 BY 1 UNTIL WS-COUNT > 10
                                                OR    WS-FLAG = 0      
             IF WS-VALOR(WS-COUNT:1) = '_' OR
                WS-VALOR(WS-COUNT:1) = SPACES
                MOVE WS-VALOR(1:WS-COUNT - 1) TO WS-VALOR-OUT 
                MOVE 0 TO WS-FLAG 
             END-IF 
           END-PERFORM.

       500-CONSULTA-DB2.
           EXEC CICS LINK
                     PROGRAM('CRCDDB')
                     COMMAREA(CR-COMMAREA)
           END-EXEC
           PERFORM 600-RETORNAR-COMMAREA.

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA
           GOBACK.