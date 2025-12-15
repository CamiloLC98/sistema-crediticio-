      *****************************************************
      *                                                   *
      *   PROGRAMA MENU LN CICS-DB2 SISTEMA CREDITOS      *
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRMNLN.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 

       COPY CRMNMPCP.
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
           PERFORM 500-PREPARAR-RESPUESTA
           PERFORM 600-RETORNAR-COMMAREA.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-VALIDAR-DATOS.
           IF CR-USUARIO = SPACES OR CR-USUARIO = LOW-VALUES 
              MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
              PERFORM 500-PREPARAR-RESPUESTA
           END-IF

           IF CR-OPCION-SELECCION = SPACE
              OR CR-OPCION-SELECCION = LOW-VALUE 
              MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
              PERFORM 500-PREPARAR-RESPUESTA
           END-IF 

           PERFORM 400-CONSULTA-DB2
           PERFORM 500-PREPARAR-RESPUESTA 

           EVALUATE CR-OPCION-SELECCION 
               WHEN 1
                  MOVE 'CRCLPG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA 
                  GOBACK 
               WHEN 2
                  MOVE 'CRCDPG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA  
                  GOBACK 
               WHEN 3
                  MOVE 'CL01PG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA 
                  GOBACK  
               WHEN 4 
                  MOVE 'CRCQPG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA 
                  GOBACK 
               WHEN 5 
                  MOVE 'CRPAPG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA  
                  GOBACK 
               WHEN 6 
                  MOVE 'CRLMPG' TO CR-PROXIMO-PROGRAMA
                  PERFORM 600-RETORNAR-COMMAREA 
                  GOBACK 
               WHEN OTHER 
                  MOVE CR-ERR-OPCION-INVALIDA TO CR-CODIGO-ERROR
                  PERFORM 500-PREPARAR-RESPUESTA  
           END-EVALUATE.

       400-CONSULTA-DB2.
           EXEC CICS LINK
                     PROGRAM('CRMNDB')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC.

       500-PREPARAR-RESPUESTA.
           EVALUATE CR-CODIGO-ERROR 
                WHEN 0
                   CONTINUE 
                WHEN 1
                   MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 2 
                   MOVE CR-MSG-FORMATO TO CR-MENSAJE-ERROR
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK  
                WHEN 3 
                   MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 4 
                   MOVE CR-MSG-DUPLICADO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 5 
                   MOVE CR-MSG-NO-AUTORIZADO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 6 
                   MOVE CR-MSG-TIMEOUT TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 7 
                   MOVE CR-MSG-CICS TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 8 
                   MOVE CR-MSG-OPCION-INVALIDA TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 9 
                   MOVE CR-MSG-DB2 TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN 99
                   MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
                WHEN OTHER 
                   MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR 
                   PERFORM 600-RETORNAR-COMMAREA
                   GOBACK 
           END-EVALUATE.
           
       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA.
                   

           



           



 