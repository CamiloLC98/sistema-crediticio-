      *******************************************************
      *                                                     *
      *   PROGRAMA COLSULTA CUOTAS CICS-DB2 SISTEMA CREDITO *
      *                                                     * 
      *******************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRLCPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION.

       COPY CRLCMPCP.
       COPY DDCICS.
       COPY DFHAID. 
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA    PIC X(7738).

       PROCEDURE DIVISION.
       0000-MAIN-LOGIC.
           IF EIBCALEN > 0
              MOVE SPACES TO CR-COMMAREA 
              MOVE DFHCOMMAREA TO CR-COMMAREA 
           END-IF
           IF EIBCALEN = 0 
              PERFORM 120-INICIALIZAR-USUARIO 
              PERFORM 150-MOSTRAR-MAP
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRLCPG'
              MOVE SPACES TO CRLCMPI 
              MOVE SPACES TO CR-CREDITO 
              PERFORM 200-PROCESAR-ENTRADA
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRLCPG'
              PERFORM 120-INICIALIZAR-USUARIO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 230-MOSTRAR-CUOTAS
           END-IF.

       120-INICIALIZAR-USUARIO.
           MOVE SPACES TO CRLCMPO 
           MOVE SPACES TO CRLCMPI.

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRLCMP') 
                ERASE 
                FROM(CRLCMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.         
                
       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRLCMP')
                INTO(CRLCMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 220-VOLVER-CONSULTAR-CREDITO 
           END-EVALUATE.


       220-VOLVER-CONSULTAR-CREDITO.
           MOVE SPACES TO CR-PROXIMO-PROGRAMA 
           MOVE 'CRCQPG' TO CR-PROXIMO-PROGRAMA 
           EXEC CICS XCTL
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.

       230-MOSTRAR-CUOTAS.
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
           MOVE CR-FILA16  TO FILA16O

           MOVE CR-ID-CREDITO       TO ID_CREDIO 
           MOVE CR-FECHA-INI(1:10)  TO FEC_CREAO 
           MOVE CR-NRO-DOC          TO CC_CLIENO 
           MOVE CR-NOMBRE(1:21)     TO NOMBREO 

           PERFORM 150-MOSTRAR-MAP.

       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('CRLC')
                COMMAREA(CR-COMMAREA)
           END-EXEC.


       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.