      *********************************************************
      *                                                       *
      *   PROGRAMA CONSULTA CLIENTES CICS-DB2 SISTEMA CREDITO *
      *                                                       *
      *********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CL01PG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION.

       COPY CL01MPCP.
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
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CL01PG'
              MOVE SPACES TO CL01MPI 
              MOVE SPACES TO CR-CLIENTE  
              PERFORM 200-PROCESAR-ENTRADA
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CL01PG'
              PERFORM 120-INICIALIZAR-USUARIO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 150-MOSTRAR-MAP
           END-IF.

       120-INICIALIZAR-USUARIO.
           MOVE SPACES TO CL01MPO 
           MOVE SPACES TO CL01MPI 
           MOVE SPACES TO CR-CLIENTE

           MOVE CR-USUARIO TO USUARIOO 

           MOVE '________________________________' TO NOMBREO 
           MOVE '________________________________' TO DRECCIONO   
           MOVE '__________'                       TO TELEFONOO 
           MOVE '__________'                       TO DCUMENTOO
           MOVE '__________'                       TO FECHA_AO.

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CL01MP') 
                ERASE 
                FROM(CL01MPI)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.

       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CL01MP')
                INTO(CL01MPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 210-CONSULTAR-CLIENTE 
               WHEN DFHPF2 
                    PERFORM 220-LIMPIAR-MAPA  
               WHEN DFHPF3
                    PERFORM 230-VOLVER-MENU  
           END-EVALUATE.    

       210-CONSULTAR-CLIENTE.
           MOVE SPACES TO CR-CLIENTE

           MOVE NUM_DOCI  TO CR-NRO-DOC 
           MOVE TIPO_DOCI TO CR-TIPO-DOC 
           
           EXEC CICS LINK
                     PROGRAM('CL01DB')
                     COMMAREA(CR-COMMAREA)
           END-EXEC.

           IF CR-CODIGO-ERROR = 0
              MOVE CR-NOMBRE TO NOMBREO 
              MOVE CR-DIRECCION TO DRECCIONO 
              MOVE CR-TELEFONO  TO TELEFONOO 
              MOVE CR-NRO-DOC   TO DCUMENTOO 
              MOVE CR-FECHA     TO FECHA_AO
           END-IF 

           MOVE CR-MENSAJE-ERROR TO MENSAJEO 
           PERFORM 150-MOSTRAR-MAP.

       220-LIMPIAR-MAPA.
           PERFORM 120-INICIALIZAR-USUARIO
           PERFORM 150-MOSTRAR-MAP.

       230-VOLVER-MENU.
           MOVE 'CRMNPG' TO CR-PROXIMO-PROGRAMA 
           MOVE SPACES   TO CR-USUARIO 
           EXEC CICS XCTL 
                PROGRAM(CR-PROXIMO-PROGRAMA)
                COMMAREA(CR-COMMAREA)
           END-EXEC.
       
       300-RETURN.
           EXEC CICS 
                RETURN 
                TRANSID('CL01')
                COMMAREA(CR-COMMAREA)
           END-EXEC.     

       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC. 