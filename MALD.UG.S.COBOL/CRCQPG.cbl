      ********************************************************
      *                                                      *
      *   PROGRAMA CONSULTA CREDITO CICS-DB2 SISTEMA CREDITO *
      *                                                      *
      ********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCQPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION.

       COPY CRCQMPCP.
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
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRCQPG'
              MOVE SPACES TO CRCQMPI 
              MOVE SPACES TO CR-CREDITO 
              PERFORM 200-PROCESAR-ENTRADA
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRCQPG'
              PERFORM 120-INICIALIZAR-USUARIO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 150-MOSTRAR-MAP
           END-IF.

       120-INICIALIZAR-USUARIO.
           MOVE SPACES TO CRCQMPO 
           MOVE SPACES TO CRCQMPI
           MOVE SPACES TO CR-CREDITO

           MOVE CR-USUARIO TO USUARIOO 

           MOVE '__________' TO FECHA_IO 
           MOVE '________________________________'  TO DESTINOO 
           MOVE '__________' TO MONTOO 
           MOVE '___' TO PLZ_MSESO 
           MOVE '__' TO TSA_ANULO 
           MOVE '_' TO FRC_PGOO 
           MOVE '_' TO SIS_AMORO
           MOVE '_' TO ESTADOO. 

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRCQMP') 
                ERASE 
                FROM(CRCQMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.

       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRCQMP')
                INTO(CRCQMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 210-CONSULTAR-CREDITO  
               WHEN DFHPF2 
                    PERFORM 220-LIMPIAR-PANTALLA 
               WHEN DFHPF3
                    PERFORM 230-VOLVER-MENU 
               WHEN DFHPF4
                    PERFORM 240-CUOTA-CREDITO                    
           END-EVALUATE.


       210-CONSULTAR-CREDITO.
           MOVE ID_CRDTOI TO CR-ID-CREDITO 

           EXEC CICS LINK
                     PROGRAM('CRCQDB')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC

           IF CR-CODIGO-ERROR = CR-OK 
              MOVE CR-FECHA-INI(1:10)      TO FECHA_IO 
              MOVE CR-DESTINO              TO DESTINOO 
              MOVE CR-MONTO-X              TO MONTOO 
              MOVE CR-TASA                 TO TSA_ANULO
              MOVE CR-PLAZO-X              TO PLZ_MSESO 
              MOVE CR-FREQ                 TO FRC_PGOO 
              MOVE CR-SIS-AMO              TO SIS_AMORO 
              MOVE CR-FREQ-X               TO ESTADOO 
           END-IF 

           MOVE CR-USUARIO TO USUARIOO 
           MOVE CR-MENSAJE-ERROR TO MENSAJEO
           PERFORM 150-MOSTRAR-MAP.    

       220-LIMPIAR-PANTALLA.
           PERFORM 120-INICIALIZAR-USUARIO
           PERFORM 150-MOSTRAR-MAP.

       230-VOLVER-MENU.
           MOVE 'CRMNPG' TO CR-PROXIMO-PROGRAMA 
           MOVE SPACES TO CR-USUARIO 
           EXEC CICS XCTL 
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.

       240-CUOTA-CREDITO. 
           MOVE ID_CRDTOI TO CR-ID-CREDITO 
           EXEC CICS LINK
                     PROGRAM('CRLCDB')
                     COMMAREA(CR-COMMAREA)
           END-EXEC

           IF CR-CODIGO-ERROR NOT = CR-OK 
              MOVE CR-MENSAJE-ERROR TO MENSAJEO 
              MOVE CR-USUARIO TO USUARIOO 
              PERFORM 150-MOSTRAR-MAP 
           END-IF 

           MOVE 'CRLCPG' TO CR-PROXIMO-PROGRAMA 
           EXEC CICS XCTL 
                     PROGRAM(CR-PROXIMO-PROGRAMA)
                     COMMAREA(CR-COMMAREA)
           END-EXEC.           

       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('CR01')
                COMMAREA(CR-COMMAREA)
           END-EXEC.

       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.
