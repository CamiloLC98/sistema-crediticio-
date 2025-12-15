      ***********************************************************
      *                                                         *
      *   PROGRAMA CONSULTAR CUOTA DB CICS-DB2 SISTEMA CREDITOS *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRPADB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CUOTAS   END-EXEC.

           EXEC SQL 
                DECLARE C_CUOTAS CURSOR FOR
                SELECT 
                   ID_CUOTA
                  ,FECHA_VENC
                  ,ESTADO
                FROM CUOTAS
                WHERE ESTADO = 'P'
                  AND FECHA_VENC < '2026-03-05'
                FOR UPDATE OF ESTADO
           END-EXEC.

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-ACTUALIZAR-CUOTAS-VENCIDAS.
           PERFORM 200-FIN.

       100-ACTUALIZAR-CUOTAS-VENCIDAS.
           EXEC SQL OPEN C_CUOTAS END-EXEC
           PERFORM UNTIL SQLCODE = 100
               EXEC SQL
                    FETCH C_CUOTAS
                    INTO :CL-ID-CUOTA,
                         :CL-FECHA-VENC,
                         :CL-ESTADO
               END-EXEC
               IF SQLCODE = 0
                  EXEC SQL 
                       UPDATE CUOTAS
                          SET ESTADO = 'V'
                       WHERE CURRENT OF C_CUOTAS
                  END-EXEC
               END-IF 
           END-PERFORM.

       200-FIN.
           STOP RUN.

           