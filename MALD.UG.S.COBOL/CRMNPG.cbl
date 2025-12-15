      *****************************************************
      *                                                   *
      *   PROGRAMA MENU CICS-DB2 SISTEMA CREDITOS         *
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRMNPG.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01  WS-VARIABLES.
           05  WS-TERMINAL            PIC X(4).

       COPY CRMNMPCP.
       COPY DDCICS.
       COPY DFHAID.

       LINKAGE SECTION. 
       01 DFHCOMMAREA           PIC X(7738).

       PROCEDURE DIVISION.
      *-----------------------------------------------------------------
      *--- Detectar si es primer ingreso (no hay COMMAREA)           --- 
      *-----------------------------------------------------------------
       000-MAIN-LOGIC.
           IF EIBCALEN > 0
              MOVE DFHCOMMAREA TO CR-COMMAREA 
           END-IF 
           IF EIBCALEN = 0
              MOVE EIBTRMID TO WS-TERMINAL 
              PERFORM 100-INICIALIZAR
              PERFORM 110-MOSTRAR-TERMINAL 
              PERFORM 150-MOSTRAR-MENU-VACIO
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA  NOT = 'CRMNPG'
              PERFORM 100-INICIALIZAR
              PERFORM 200-PROCESAR-ENTRADA
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRMNPG'
              PERFORM 100-INICIALIZAR
              MOVE EIBTRMID TO TERMINALO 
              PERFORM 150-MOSTRAR-MENU-VACIO
           END-IF.

       100-INICIALIZAR.
           MOVE SPACES    TO CR-COMMAREA
           MOVE SPACES    TO CRMNMPI
           MOVE SPACES    TO CRMNMPO.

       110-MOSTRAR-TERMINAL.
           MOVE WS-TERMINAL TO CR-TERMINAL
           MOVE CR-TERMINAL TO TERMINALO.
           
       150-MOSTRAR-MENU-VACIO.
           EXEC CICS SEND
                MAP('CRMNMP')            
                ERASE 
                FROM(CRMNMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.

       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE 
                MAP('CRMNMP')
                INTO(CRMNMPI)
                NOHANDLE 
            END-EXEC

            EVALUATE EIBAID
                WHEN DFHPF3 
                     PERFORM 400-FIN
                WHEN DFHENTER 
                     PERFORM 210-PROCESAR-OPCION   
                END-EVALUATE.

       210-PROCESAR-OPCION. 
           MOVE USUARIOI TO CR-USUARIO 
           MOVE SELECI TO CR-OPCION-SELECCION 
           EXEC CICS LINK PROGRAM('CRMNLN')
                COMMAREA(CR-COMMAREA)
                LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC

           IF CR-CODIGO-ERROR NOT = 0
              MOVE CR-MENSAJE-ERROR  TO MENSAJEO 
              MOVE EIBTRMID TO TERMINALO 
              PERFORM 240-ENVIAR-MAPA
           END-IF

           MOVE USUARIOI TO CR-USUARIO 
           EXEC CICS XCTL
                PROGRAM(CR-PROXIMO-PROGRAMA)
                COMMAREA(CR-COMMAREA)
           END-EXEC.

       240-ENVIAR-MAPA.
           EXEC CICS SEND
                MAP('CRMNMP')
                ERASE 
                FROM(CRMNMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN. 
                
       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('MENU')
                COMMAREA(CR-COMMAREA)
           END-EXEC.

       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.
                         

            

                       
              
              

   

       

