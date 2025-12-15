      *********************************************************
      *                                                       *
      *   PROGRAMA CREAR CRONOGRAMA CICS-DB2 SISTEMA CREDITOS *      
      *                                                       *
      *********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCCPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
    
       COPY CRCCMPCP.
       COPY DDCICS.
       COPY DFHAID.

       LINKAGE SECTION. 
       01 DFHCOMMAREA       PIC X(7738).

       PROCEDURE DIVISION.
       0000-MAIN-LOGIC.
           IF EIBCALEN > 0
              MOVE DFHCOMMAREA TO CR-COMMAREA 
           END-IF 
           IF EIBCALEN = 0
              PERFORM 150-MOSTRAR-MAP-VACIO 
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRCCPG'
              PERFORM 200-PROCESAR-ENTRADA
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRCCPG'
              MOVE SPACES TO CRCCMPI 
              MOVE SPACES TO CRCCMPO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 210-CALCULAR-CRONOGRAMA 
           END-IF.         

       150-MOSTRAR-MAP-VACIO.
           EXEC CICS SEND
                MAP('CRCCMP')
                MAPONLY 
                ERASE 
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.    

       160-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRCCMP') 
                ERASE 
                FROM(CRCCMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.               

       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRCCMP')
                INTO(CRCCMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 400-FIN 
               WHEN DFHPF2 
                    PERFORM 220-VOLVER-CREAR-CREDITO 
               WHEN DFHPF3 
                    PERFORM 230-CREAR-CREDITO                  
           END-EVALUATE.    

       210-CALCULAR-CRONOGRAMA.
           EXEC CICS LINK
                     PROGRAM('CRCCLN')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC
           PERFORM 215-MOSTRAR-CRONOGRAMA.

       215-MOSTRAR-CRONOGRAMA.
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

           MOVE CR-MO-CRD   TO MONTOO 
           MOVE CR-TT-PGO   TO T_PGADOO 
           MOVE CR-TT-INT   TO T_INTRESO 
           MOVE CR-FCH-DES  TO FECHA_DO  

           PERFORM 160-MOSTRAR-MAP. 

       220-VOLVER-CREAR-CREDITO.
           MOVE SPACES TO CR-PROXIMO-PROGRAMA 
           MOVE 'CRCDPG' TO CR-PROXIMO-PROGRAMA 
           EXEC CICS XCTL
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.

       230-CREAR-CREDITO.
           EXEC CICS LINK
                     PROGRAM('CRCCDB')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC

           MOVE CR-MENSAJE-ERROR TO MENSAJEO
           PERFORM 215-MOSTRAR-CRONOGRAMA.
        
       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('CRCC')
                COMMAREA(CR-COMMAREA)
           END-EXEC.

       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.