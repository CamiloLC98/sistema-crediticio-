     ***********************************************************
      *                                                         *
      *   PROGRAMA PAGO CUOTA DB CICS-DB2 SISTEMA CREDITOS      *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRPCDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CREDITOS END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.
           EXEC SQL INCLUDE CUOTAS   END-EXEC.

       01  WS-VARIABLES. 
           05 WS-NUM-CUOTA       PIC 9(2).
           05 WS-SALDO-CUOTA     PIC 9(12).
           05 WS-ABONO           PIC 9(9).
           05 WS-TOTAL-PAGADO    PIC 9(12).
           05 WS-NUEVO-SALDO     PIC 9(12).
           05 WS-DATE            PIC X(8).
           05 WS-FECHA-EDITADA   PIC X(10).
           05 WS-SQLCODE         PIC X(20).


       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-CONSULTAR-CUOTA
           PERFORM 310-PROCESO-PAGO-CUOTA.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-CONSULTAR-CUOTA.
           MOVE CR-ID-CREDITO    TO CC-ID-CREDITO 
           MOVE CR-NRO-DOC       TO CL-NUM-DOC
           MOVE CR-NUM-CUOTA(1)  TO CL-NUM-CUOTA 

           EXEC SQL
                SELECT 
                   C.ID_CUOTA,
                   C.ID_CREDITO,
                   C.NUM_CUOTA,
                   C.FECHA_VENC,
                   C.VALOR_CUOTA,
                   C.INTERES,
                   C.CAPITAL,
                   C.PAGADO,
                   C.SALDO_CUOTA,
                   C.SALDO_GLOBAL,
                   C.ESTADO
                INTO 
                   :CL-ID-CUOTA,
                   :CL-ID-CREDITO,
                   :CL-NUM-CUOTA,
                   :CL-FECHA-VENC,
                   :CL-VALOR-CUOTA,
                   :CL-INTERES,
                   :CL-CAPITAL,
                   :CL-PAGADO,
                   :CL-SALDO-CUOTA,
                   :CL-SALDO-GLOBAL,
                   :CL-ESTADO
                FROM CUOTAS C
                INNER JOIN CREDITOS CR ON C.ID_CREDITO = CR.ID_CREDITO
                INNER JOIN CLIENTES CL ON CR.ID_CLIENTE = CL.ID_CLIENTE
                WHERE CL.NUM_DOC    = :CL-NUM-DOC 
                  AND CR.ID_CREDITO = :CC-ID-CREDITO
                  AND C.NUM_CUOTA   = :CL-NUM-CUOTA        
           END-EXEC
           PERFORM 400-RESPUESTA-SQL.

       310-PROCESO-PAGO-CUOTA.
           ACCEPT WS-DATE FROM DATE YYYYMMDD 

           MOVE WS-DATE(1:4)  TO WS-FECHA-EDITADA(1:4)
           MOVE '-'           TO WS-FECHA-EDITADA(5:1)
           MOVE WS-DATE(5:2)  TO WS-FECHA-EDITADA(6:2)
           MOVE '-'           TO WS-FECHA-EDITADA(8:1)
           MOVE WS-DATE(7:2)  TO WS-FECHA-EDITADA(9:2)

           MOVE CR-MONTO-PAGO    TO WS-ABONO 
           MOVE CR-ID-CREDITO    TO CC-ID-CREDITO 
           MOVE CR-NUM-CUOTA(1)  TO CL-NUM-CUOTA 

           COMPUTE WS-TOTAL-PAGADO = CL-PAGADO + WS-ABONO 
           COMPUTE WS-NUEVO-SALDO  = CL-SALDO-CUOTA - WS-ABONO 

           IF WS-NUEVO-SALDO <= 0
              MOVE 0                TO CL-SALDO-CUOTA 
              MOVE 'C'              TO CL-ESTADO 
              MOVE WS-FECHA-EDITADA TO CL-FECHA-PAGO 
              MOVE WS-TOTAL-PAGADO  TO CL-PAGADO 
           ELSE
              MOVE WS-TOTAL-PAGADO   TO CL-PAGADO 
              MOVE WS-NUEVO-SALDO    TO CL-SALDO-CUOTA 
              MOVE WS-FECHA-EDITADA  TO CL-FECHA-PAGO 
              MOVE 'A'               TO CL-ESTADO 
           END-IF  

           EXEC SQL
                UPDATE CUOTAS
                SET    SALDO_CUOTA = :CL-SALDO-CUOTA,
                       ESTADO      = :CL-ESTADO,
                       FECHA_PAGO  = :CL-FECHA-PAGO,
                       PAGADO      = :CL-PAGADO
                WHERE  ID_CREDITO  = :CL-ID-CREDITO
                  AND  NUM_CUOTA   = :CL-NUM-CUOTA
           END-EXEC
           PERFORM 410-RESPUESTA-SQL.

       400-RESPUESTA-SQL. 
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                    MOVE CR-OK TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                    CONTINUE  
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN SQLCODE <= 0
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER 
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    PERFORM 600-RETORNAR-COMMAREA  
           END-EVALUATE.

       410-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                    MOVE CR-OK TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                    EXEC SQL COMMIT END-EXEC   
                    PERFORM 600-RETORNAR-COMMAREA   
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                    EXEC SQL ROLLBACK END-EXEC
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN SQLCODE <= 0
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    EXEC SQL ROLLBACK END-EXEC 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER 
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    EXEC SQL ROLLBACK END-EXEC
                    PERFORM 600-RETORNAR-COMMAREA  
           END-EVALUATE.         

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA 
           GOBACK.