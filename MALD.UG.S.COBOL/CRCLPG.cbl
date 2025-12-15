      *****************************************************
      *                                                   *
      *   PROGRAMA CREAR CLIENTE CICS-DB2 SISTEMA CREDITOS*
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCLPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 

       COPY CRCLMPCP.
       COPY DDCICS.
       COPY DFHAID.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           IF EIBCALEN > 0
              MOVE DFHCOMMAREA TO CR-COMMAREA 
           END-IF 
           IF EIBCALEN = 0
              PERFORM 100-INICIALIZAR
              PERFORM 150-MOSTRAR-MAP
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRCLPG'
              MOVE SPACES TO CRCLMPI 
              MOVE SPACES TO CR-CLIENTE
              PERFORM 200-PROCESAR-ENTRADA
           END-IF 
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRCLPG'
              PERFORM 100-INICIALIZAR 
              MOVE SPACES TO CR-PROXIMO-PROGRAMA
              PERFORM 150-MOSTRAR-MAP
           END-IF.

       100-INICIALIZAR.
           MOVE SPACES TO CRCLMPI 
           MOVE SPACES TO CRCLMPO 

           MOVE CR-USUARIO TO USUARIOO 
           MOVE '__' TO TIPO_DOCO 
           MOVE '__________' TO NUM_DOCO 
           MOVE '________________________________' TO NOMBREO
           MOVE '_____________________________' TO DIRECO 
           MOVE '__________' TO TELEFONOO.

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRCLMP') 
                ERASE 
                FROM(CRCLMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.

       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRCLMP')
                INTO(CRCLMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 230-GRABAR-CLIENTE
               WHEN DFHPF2 
                    PERFORM 240-LIMPIAR-PANTALLA
               WHEN DFHPF3
                    PERFORM 250-VOLVER-MENU
           END-EVALUATE.

       230-GRABAR-CLIENTE.
           PERFORM 232-MOVER-DATOS-A-COMMAREA
           EXEC CICS LINK
                     PROGRAM('CRCLLN')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC

           IF CR-CODIGO-ERROR NOT = 0
              MOVE CR-MENSAJE-ERROR TO MENSAJEO 
              MOVE CR-USUARIO TO USUARIOO 
              PERFORM 150-MOSTRAR-MAP
           END-IF

           MOVE 'USUARIO GUARDADO' TO MENSAJEO
           MOVE CR-USUARIO TO USUARIOO 
           PERFORM 150-MOSTRAR-MAP.

       232-MOVER-DATOS-A-COMMAREA.
           MOVE TIPO_DOCI  TO CR-TIPO-DOC 
           MOVE NUM_DOCI   TO CR-NRO-DOC 
           MOVE NOMBREI    TO CR-NOMBRE 
           MOVE DIRECI     TO CR-DIRECCION 
           MOVE TELEFONOI  TO CR-TELEFONO.

       240-LIMPIAR-PANTALLA.
           PERFORM 100-INICIALIZAR 
           PERFORM 150-MOSTRAR-MAP.

       250-VOLVER-MENU.
           MOVE 'CRMNPG' TO CR-PROXIMO-PROGRAMA 
           MOVE SPACES TO CR-USUARIO 
           PERFORM 260-EXEC-XCTL.

       260-EXEC-XCTL.
           EXEC CICS XCTL
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.    

       300-RETURN.
           EXEC CICS
                RETURN 
                TRANSID('CRCL')
                COMMAREA(CR-COMMAREA)
           END-EXEC.

                
          


       

