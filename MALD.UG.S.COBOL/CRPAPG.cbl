      *****************************************************
      *                                                   *
      *   PROGRAMA PAGAR CUOTAS CICS-DB2 SISTEMA CREDITO  *
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRPAPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01  WS-PRIMERA-VEZ     PIC X VALUE 'S'.

       01  WS-VARIABLES.
           05 WS-VL-CUOTA     PIC 9(9)   VALUE 0.
           05 WS-TEMP1        PIC X(3)   VALUE SPACES.
           05 WS-TEMP2        PIC X(3)   VALUE SPACES.
           05 WS-TEMP3        PIC X(3)   VALUE SPACES.
           05 WS-TEMPC        PIC X(9)   VALUE SPACES.
         
       COPY CRPAMPCP.
       COPY DDCICS.
       COPY DFHAID. 
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA    PIC X(7738).

       PROCEDURE DIVISION.
       0000-MAIN-LOGIC.
           IF EIBCALEN > 0
              MOVE DFHCOMMAREA TO CR-COMMAREA 
           END-IF
           IF EIBCALEN = 0 
              PERFORM 120-INICIALIZAR-USUARIO 
              PERFORM 150-MOSTRAR-MAP
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRPAPG'
              MOVE SPACES TO CRPAMPI 
              MOVE SPACES TO CR-CREDITO 
              PERFORM 200-PROCESAR-ENTRADA
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRPAPG'
              PERFORM 120-INICIALIZAR-USUARIO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 150-MOSTRAR-MAP
           END-IF.

       120-INICIALIZAR-USUARIO.
           MOVE SPACES TO CRPAMPO 
           MOVE SPACES TO CRPAMPI

           MOVE '__' TO ID_CRDTOO    
           MOVE '__________'  TO CC_CLIENO  
           MOVE '__' TO NO_CUOTAO
           MOVE '000.000.000' TO VL_CUOTAO.

       120-INICIALIZAR-INPUT.
           MOVE '__' TO ID_CRDTOO    
           MOVE '__________'  TO CC_CLIENO  
           MOVE '__' TO NO_CUOTAO
           MOVE '000.000.000' TO VL_CUOTAO.

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRPAMP')
                ERASE
                FROM(CRPAMPO)
                NOHANDLE
           END-EXEC
           PERFORM 300-RETURN.         
                
       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRPAMP')
                INTO(CRPAMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 210-CONSULTAR-CUOTA   
               WHEN DFHPF2  
                    PERFORM 250-REGISTRAR-PAGO
               WHEN DFHPF3
                    PERFORM 240-VOLVER-MENU   
               WHEN DFHPF4 
                     PERFORM 230-LIMPIAR-PANTALLA 
           END-EVALUATE.

       210-CONSULTAR-CUOTA.
           MOVE SPACES TO CR-CLIENTE 
           MOVE SPACES TO CR-CREDITO 
           MOVE ID_CRDTOI TO CR-ID-CREDITO 
           MOVE CC_CLIENI TO CR-NRO-DOC 
           MOVE NO_CUOTAI TO CR-NUM-CUOTA(1)

           EXEC CICS LINK
                     PROGRAM('CRPALN')
                     COMMAREA(CR-COMMAREA)
           END-EXEC

           IF CR-CODIGO-ERROR = CR-OK 
              PERFORM 220-MOSTRAR-CUOTAS 
           END-IF 

           MOVE CR-MENSAJE-ERROR TO MENSAJEO 
           PERFORM 120-INICIALIZAR-INPUT 
           PERFORM 150-MOSTRAR-MAP.

       220-MOSTRAR-CUOTAS.
           MOVE CR-FILA1  TO FILA1O 
           MOVE CR-FILA2  TO FILA2O 
           MOVE CR-FILA3  TO FILA3O 
           MOVE CR-FILA4  TO FILA4O 
           MOVE CR-FILA5  TO FILA5O 
           MOVE CR-FILA6  TO FILA6O 
           MOVE CR-FILA7  TO FILA7O 
           MOVE CR-FILA8  TO FILA8O 
           MOVE CR-FILA9  TO FILA9O 
           MOVE CR-FILA10 TO FILA10O 
           MOVE CR-FILA11 TO FILA11O 
           MOVE CR-FILA12 TO FILA12O 
           MOVE CR-FILA13  TO FILA13O 
           MOVE CR-FILA14  TO FILA14O 
           MOVE CR-FILA15  TO FILA15O 
           MOVE CR-FILA16  TO FILA16O.

       230-LIMPIAR-PANTALLA.
           PERFORM 120-INICIALIZAR-USUARIO  
           PERFORM 150-MOSTRAR-MAP.

       240-VOLVER-MENU.
           MOVE 'CRMNPG' TO CR-PROXIMO-PROGRAMA 
           MOVE SPACES TO CR-USUARIO 
           PERFORM 260-EXEC-XCTL.

       250-REGISTRAR-PAGO.
           MOVE SPACES TO CR-PAGO 
           MOVE SPACES TO CR-CLIENTE 
           MOVE SPACES TO CR-CREDITO 

           IF VL_CUOTAI = SPACES OR VL_CUOTAI = LOW-VALUES 
           OR NO_CUOTAI = SPACES OR NO_CUOTAI = LOW-VALUES 
           OR ID_CRDTOI = SPACES OR ID_CRDTOI = LOW-VALUES 
           OR CC_CLIENI = SPACES OR CC_CLIENI = LOW-VALUES 
              MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
              MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
              PERFORM 120-INICIALIZAR-USUARIO 
              MOVE CR-MENSAJE-ERROR TO MENSAJEO 
              PERFORM 150-MOSTRAR-MAP 
           END-IF 

           PERFORM 270-PROCESAR-VALOR-PAGO

           MOVE ID_CRDTOI   TO CR-ID-CREDITO 
           MOVE CC_CLIENI   TO CR-NRO-DOC 
           MOVE NO_CUOTAI   TO CR-NUM-CUOTA(1)
           MOVE WS-VL-CUOTA TO CR-MONTO-PAGO 

           EXEC CICS LINK
                     PROGRAM('CRPCDB')
                     COMMAREA(CR-COMMAREA)
           END-EXEC   

           EXEC CICS LINK
                     PROGRAM('CRPALN')
                     COMMAREA(CR-COMMAREA)
           END-EXEC.
               
           IF CR-CODIGO-ERROR = CR-OK 
              PERFORM 220-MOSTRAR-CUOTAS 
           END-IF 

           MOVE CR-MENSAJE-ERROR TO MENSAJEO 
           PERFORM 120-INICIALIZAR-INPUT 
           PERFORM 150-MOSTRAR-MAP.

       260-EXEC-XCTL.
           EXEC CICS XCTL 
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.

       270-PROCESAR-VALOR-PAGO.
           INSPECT VL_CUOTAI REPLACING ALL '.' BY SPACE 
           UNSTRING VL_CUOTAI DELIMITED BY SPACE
           INTO WS-TEMP1, WS-TEMP2, WS-TEMP3

           STRING 
              WS-TEMP1 DELIMITED BY SIZE 
              WS-TEMP2 DELIMITED BY SIZE 
              WS-TEMP3 DELIMITED BY SIZE 
           INTO 
              WS-TEMPC 
           END-STRING

           MOVE WS-TEMPC TO WS-VL-CUOTA.

       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('PG01')
                COMMAREA(CR-COMMAREA)
           END-EXEC.

       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.

       

