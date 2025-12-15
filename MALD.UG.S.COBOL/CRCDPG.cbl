      *****************************************************
      *                                                   *
      *   PROGRAMA CREAR CREDITO CICS-DB2 SISTEMA CREDITO *
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCDPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION.

       01  WS-FECHA-FORMATEADA.
           05 WS-AAAA                PIC 9(4).
           05 WS-MM                  PIC 9(2).
           05 WS-DIA                 PIC 9(2).  

       COPY CRCDMPCP.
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
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA NOT = 'CRCDPG'
              MOVE SPACES TO CRCDMPI 
              MOVE SPACES TO CR-CREDITO 
              PERFORM 200-PROCESAR-ENTRADA
           END-IF
           IF EIBCALEN > 0 AND CR-PROXIMO-PROGRAMA = 'CRCDPG'
              PERFORM 120-INICIALIZAR-USUARIO
              MOVE SPACES TO CR-PROXIMO-PROGRAMA 
              PERFORM 150-MOSTRAR-MAP
           END-IF.

       120-INICIALIZAR-USUARIO.
           MOVE SPACES TO CRCDMPO 
           MOVE SPACES TO CRCDMPI
           MOVE SPACES TO CR-CREDITO

           MOVE CR-USUARIO TO USUARIOO 

           ACCEPT WS-FECHA-FORMATEADA FROM DATE YYYYMMDD.
           STRING 
             WS-DIA   DELIMITED BY SIZE 
             '/'      DELIMITED BY SIZE 
             WS-MM    DELIMITED BY SIZE 
             '/'      DELIMITED BY SIZE 
             WS-AAAA  DELIMITED BY SIZE 
             INTO     FCH_INIO  
           END-STRING

           MOVE '__________' TO CC_CLIENO 
           MOVE '______________________________'  TO DESTINOO 
           MOVE '__________' TO MONTOO 
           MOVE '___' TO PLZ_MSESO 
           MOVE '__' TO TSA_ANULO 
           MOVE '_' TO FRC_PGOO 
           MOVE '_' TO SIS_AMORO.

       150-MOSTRAR-MAP.
           EXEC CICS SEND
                MAP('CRCDMP') 
                ERASE 
                FROM(CRCDMPO)
                NOHANDLE 
           END-EXEC
           PERFORM 300-RETURN.         
                
       200-PROCESAR-ENTRADA.
           EXEC CICS RECEIVE
                MAP('CRCDMP')
                INTO(CRCDMPI)
                NOHANDLE 
           END-EXEC

           EVALUATE EIBAID
               WHEN DFHPF1 
                    PERFORM 220-PROCESAR-CRONOGRAMA 
               WHEN DFHPF2 
                    PERFORM 230-LIMPIAR-PANTALLA 
               WHEN DFHPF3
                    PERFORM 240-VOLVER-MENU 
           END-EVALUATE.

       220-PROCESAR-CRONOGRAMA.      
           MOVE CC_CLIENI TO CR-CC-CLIENTE 
           MOVE DESTINOI  TO CR-DESTINO 
           MOVE MONTOI    TO CR-MONTO-X  
           MOVE PLZ_MSESI TO CR-PLAZO-X  
           MOVE TSA_ANULI TO CR-TASA-X  
           MOVE FCH_INII  TO CR-FECHA-INI 
           MOVE FRC_PGOI  TO CR-FREQ-X  
           MOVE SIS_AMORI TO CR-SIS-AMO 

           EXEC CICS LINK
                     PROGRAM('CRCDLN')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC 

           IF CR-CODIGO-ERROR NOT = CR-OK
              MOVE CR-MENSAJE-ERROR TO MENSAJEO 
              MOVE CR-USUARIO TO USUARIOO 
              PERFORM 150-MOSTRAR-MAP
           END-IF

           MOVE 'CRCCPG' TO CR-PROXIMO-PROGRAMA 
           PERFORM 260-EXEC-XCTL.

       230-LIMPIAR-PANTALLA.
           PERFORM 120-INICIALIZAR-USUARIO 
           PERFORM 150-MOSTRAR-MAP.

       240-VOLVER-MENU.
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
                TRANSID('CRCD')
                COMMAREA(CR-COMMAREA)
           END-EXEC.


       400-FIN.
           EXEC CICS SEND CONTROL
                ERASE 
                FREEKB 
           END-EXEC

           EXEC CICS RETURN END-EXEC.
    

       

