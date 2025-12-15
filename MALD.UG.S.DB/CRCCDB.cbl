      ***********************************************************
      *                                                         *
      *   PROGRAMA CREAR CREDITO  DB CICS-DB2 SISTEMA CREDITOS  *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCCDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CREDITOS END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.
           EXEC SQL INCLUDE CUOTAS   END-EXEC.

       01  WS-VARIABLES.
           05 WS-T-CUOTAS           PIC 9(2).
           05 WS-K0                 PIC 9(2).

       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-VALIDAR-CLIENTES
           PERFORM 400-CREAR-CREDITO
           PERFORM 500-CREAR-CUOTAS.
           
       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA

           MOVE CR-TOTAL-CUOTAS TO WS-T-CUOTAS 
           MOVE CR-CC-CLIENTE  TO CL-NUM-DOC.

       300-VALIDAR-CLIENTES.
           EXEC SQL 
                SELECT  ID_CLIENTE,
                        NUM_DOC        
                INTO   :CL-ID-CLIENTE,
                       :CL-NUM-DOC
                FROM   CLIENTES
                WHERE  NUM_DOC = :CL-NUM-DOC
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       400-CREAR-CREDITO.
           MOVE CL-ID-CLIENTE     TO CC-ID-CLIENTE
           MOVE CR-USUARIO        TO CC-ID-USUARIO-CR 
           MOVE '2025-10-14'      TO CC-FECHA-INICIO
           MOVE CR-DESTINO        TO CC-DESTINO 
           MOVE CR-MONTO          TO CC-MONTO 
           MOVE CR-PLAZO          TO CC-PLAZO-MESES 
           MOVE CR-TASA           TO CC-TASA-ANUAL 
           MOVE CR-FREQ           TO CC-FRECUENCIA-PAGO 
           MOVE CR-SIS-AMO        TO CC-SISTEMA-AMORTIZACION 
           MOVE '2025-10-14'      TO CC-FECHA-DESEMBOLSO 
           MOVE 'A'               TO CC-ESTADO 
           MOVE SPACES            TO CC-FEC-CREACION 

           EXEC SQL
               SELECT ID_CREDITO
               INTO :CC-ID-CREDITO
               FROM FINAL TABLE (
                   INSERT INTO CREDITOS (
                       ID_CLIENTE,
                       ID_USUARIO_CR,
                       FECHA_INICIO,
                       DESTINO,
                       MONTO,
                       PLAZO_MESES,
                       TASA_ANUAL,
                       FRECUENCIA_PAGO,
                       SISTEMA_AMORTIZACION,
                       FECHA_DESEMBOLSO,
                       ESTADO,
                       FEC_CREACION
                   ) VALUES (
                       :CC-ID-CLIENTE,
                       :CC-ID-USUARIO-CR,
                       DATE(:CC-FECHA-INICIO),
                       :CC-DESTINO,
                       :CC-MONTO,
                       :CC-PLAZO-MESES,
                       :CC-TASA-ANUAL,
                       :CC-FRECUENCIA-PAGO,
                       :CC-SISTEMA-AMORTIZACION,
                       DATE(:CC-FECHA-DESEMBOLSO),
                       :CC-ESTADO,
                       CURRENT TIMESTAMP
                   )
               )
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       500-CREAR-CUOTAS.
           MOVE 1 TO WS-K0 
           MOVE SPACES TO CL-CUOTAS 

           PERFORM VARYING WS-K0 FROM 1 BY 1 UNTIL WS-K0 > WS-T-CUOTAS
              MOVE CC-ID-CREDITO          TO CL-ID-CREDITO
              MOVE CR-NUM-CUOTA(WS-K0)    TO CL-NUM-CUOTA
              MOVE CR-FECHA-VEN(WS-K0)    TO CL-FECHA-VENC 
              MOVE CR-VALOR-CUOTA(WS-K0)  TO CL-VALOR-CUOTA 
              MOVE CR-INTERESES(WS-K0)    TO CL-INTERES 
              MOVE CR-CAPITAL(WS-K0)      TO CL-CAPITAL 
              MOVE CR-VALOR-CUOTA(WS-K0)  TO CL-SALDO-CUOTA 
              MOVE CR-SALDO-GLOBAL(WS-K0) TO CL-SALDO-GLOBAL 
              MOVE 0                      TO CL-PAGADO
              MOVE 'P'                    TO CL-ESTADO

              EXEC SQL
                   INSERT INTO CUOTAS (
                       ID_CREDITO,
                       NUM_CUOTA,
                       FECHA_VENC,
                       VALOR_CUOTA,
                       INTERES,
                       CAPITAL,
                       PAGADO,
                       SALDO_CUOTA,
                       SALDO_GLOBAL,
                       ESTADO
                   ) VALUES (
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
                   )
              END-EXEC
           END-PERFORM
      *    MOVE SPACES TO CR-CUOTA-T 
      *    MOVE ZEROES  TO CL-CUOTAS
      *    MOVE ZEROES  TO WS-T-CUOTAS
           PERFORM 410-RESPUESTA-SQL.

       310-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                  MOVE CR-OK TO CR-CODIGO-ERROR 
                  MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                  CONTINUE 
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA 
               WHEN SQLCODE < 0 
                    MOVE CR-ERR-DB2 TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DB2 TO CR-MENSAJE-ERROR 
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
                  PERFORM 600-RETORNAR-COMMAREA 
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA 
               WHEN SQLCODE < 0 
                    MOVE CR-ERR-DB2 TO CR-CODIGO-ERROR 
                    MOVE SQLCODE TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    PERFORM 600-RETORNAR-COMMAREA  
           END-EVALUATE.                                                               

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA 
           GOBACK.


       


           
 


           


