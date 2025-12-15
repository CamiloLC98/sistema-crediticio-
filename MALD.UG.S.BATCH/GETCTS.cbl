      ***************************************************************
      *                                                             *
      *PROGRAMA OBTENER TODAS LAS CUOTAS BATCH-DB2 SISTEMA CREDITOS *
      *                                                             *
      ***************************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. GETCTS.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       INPUT-OUTPUT SECTION. 
       FILE-CONTROL. 
           SELECT SALIDA
                  ASSIGN SCUOTAS
                  ORGANIZATION IS SEQUENTIAL 
                  ACCESS MODE IS SEQUENTIAL 
                  FILE STATUS FS-CUOTAS.
           SELECT CREDITO
                  ASSIGN SCREDITO
                  ORGANIZATION IS SEQUENTIAL 
                  ACCESS MODE IS SEQUENTIAL 
                  FILE STATUS FS-CREDITO.
           SELECT CLIENTE
                  ASSIGN SCLIENTE
                  ORGANIZATION IS SEQUENTIAL 
                  ACCESS MODE IS SEQUENTIAL 
                  FILE STATUS FS-CLIENTE.
       DATA DIVISION. 
       FILE SECTION. 
       FD  SALIDA 
           LABEL RECORD IS STANDARD
           BLOCK CONTAINS 0 RECORDS 
           RECORDING MODE IS F
           DATA RECORD IS REG-CUOTAS.
       01  REG-CUOTAS          PIC X(200).
       FD  CREDITO
           LABEL RECORD IS STANDARD
           BLOCK CONTAINS 0 RECORDS 
           RECORDING MODE IS F 
           DATA RECORD IS REG-CREDITO.
       01  REG-CREDITO    PIC X(200).
       FD  CLIENTE
           LABEL RECORD IS STANDARD 
           BLOCK CONTAINS 0 RECORDS 
           RECORDING MODE IS F 
           DATA RECORD IS REG-CLIENTE.
       01  REG-CLIENTE    PIC X(200). 
          
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA    END-EXEC.
           EXEC SQL INCLUDE CUOTAS   END-EXEC.
           EXEC SQL INCLUDE CREDITOS END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.

           EXEC SQL 
                DECLARE C_CUOTAS CURSOR  FOR 
                SELECT 
                   ID_CUOTA
                  ,ID_CREDITO
                  ,NUM_CUOTA
                  ,FECHA_VENC
                  ,VALOR_CUOTA
                  ,INTERES
                  ,CAPITAL
                  ,PAGADO
                  ,SALDO_CUOTA
                  ,SALDO_GLOBAL
                  ,ESTADO
               FROM
                   CUOTAS
           END-EXEC.

           EXEC SQL 
                DECLARE C_CREDITOS CURSOR  FOR 
                SELECT 
                    ID_CREDITO          
                   ,ID_CLIENTE          
                   ,ID_USUARIO_CR       
                   ,FECHA_INICIO        
                   ,FECHA_DESEMBOLSO    
                   ,DESTINO             
                   ,MONTO               
                   ,PLAZO_MESES         
                   ,TASA_ANUAL          
                   ,FRECUENCIA_PAGO     
                   ,SISTEMA_AMORTIZACION
                   ,SALDO_ACTUAL        
                   ,INTERES_ACUMULADO   
                   ,ESTADO              
                   ,FEC_CREACION        
               FROM
                   CREDITOS
           END-EXEC.

           EXEC SQL 
                DECLARE C_CLIENTES CURSOR  FOR 
                SELECT 
                    ID_CLIENTE          
                   ,ID_USUARIO_C          
                   ,TIPO_DOC       
                   ,NUM_DOC        
                   ,NOMBRE    
                   ,DIRECCION             
                   ,TELEFONO               
                   ,FEC_CREACION         
               FROM
                   CLIENTES
           END-EXEC.

       01  WS-CUOTA. 
           05 WS-ID-CUOTA        PIC 9(4).
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-ID-CREDITO      PIC 9(4).
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-NUM-CUOTA       PIC 9(4).
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-FECHA-VENC      PIC X(10).
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-VALOR-CUOTA     PIC 9(8)V99.
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-INTERES         PIC 9(8)V99.
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-CAPITAL         PIC 9(8)V99.
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-PAGADO          PIC 9(8)V99.
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-SALDO-CUOTA     PIC 9(8)V99. 
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-SALDO-GLOBAL    PIC 9(8)V99.
           05 FILLER             PIC X(2)         VALUE SPACES.
           05 WS-ESTADO          PIC X(1).  
       01  WS-CREDITOS. 
           05 WS-ID-CREDITO-C          PIC 9(4).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-ID-CLIENTE            PIC 9(4).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-USUARIO-CR            PIC 9(4).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FECHA-INICIO          PIC X(10).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FECHA-DESEMBOLSO      PIC X(10).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-DESTINO               PIC X(30).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-MONTO                 PIC 9(8)V99.
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-PLAZO-MENSES          PIC X(1).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-TASA-ANUAL            PIC 9(5)V99. 
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FRECUENCIA-PAGO       PIC X(1).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-SISTEMA-AMORTIZACION  PIC X(1).  
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-SALDO-ACTUAL          PIC 9(8)V99.
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-INTERES-ACUMULADO     PIC 9(8)V99.
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-ESTADO-C              PIC X(1).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FECHA-CIERRE          PIC X(10).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FEC-CREACION          PIC X(10).
       01  WS-CLIENTES.
           05 WS-ID-CLIENTE-C          PIC 9(4).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-ID-USUARIO-C          PIC X(8).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-TIPO-DOC              PIC X(2).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-NUM-DOC               PIC X(10).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-NOMBRE                PIC X(50).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-DIRECCION             PIC X(50).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-TELEFONO              PIC X(10).
           05 FILLER                   PIC X(2)         VALUE SPACES.
           05 WS-FEC-CREACION-C        PIC X(10).

       01  WS-VARIABLES.
           05 WS-COUNT           PIC 9(3).
           05 FS-CUOTAS          PIC 9(2)         VALUE ZEROES.
           05 FS-CREDITO         PIC 9(2)         VALUE ZEROES.
           05 FS-CLIENTE         PIC 9(2)         VALUE ZEROES.
          

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-LERR-CUOTAS
           PERFORM 250-LERR-CREDITOS 
           PERFORM 260-LEER-CLIENTES 
           PERFORM 400-END.

       100-INICIO.
           OPEN OUTPUT SALIDA CREDITO CLIENTE  
           IF FS-CUOTAS NOT = ZEROES 
              PERFORM 999-CANCELAR
           END-IF

           IF FS-CREDITO NOT = ZEROES 
              PERFORM 999-CANCELAR
           END-IF. 

           IF FS-CLIENTE NOT = ZEROES 
              PERFORM 999-CANCELAR
           END-IF.

       200-LERR-CUOTAS.
           MOVE SPACES TO WS-CUOTA 
           MOVE 0 TO WS-COUNT 
           EXEC SQL OPEN C_CUOTAS END-EXEC
           PERFORM UNTIL SQLCODE = 100
              EXEC SQL 
                   FETCH C_CUOTAS
                   INTO :CL-ID-CUOTA,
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
              END-EXEC
              IF SQLCODE = 0
                 MOVE CL-ID-CUOTA            TO WS-ID-CUOTA 
                 MOVE CL-ID-CREDITO          TO WS-ID-CREDITO 
                 MOVE CL-NUM-CUOTA           TO WS-NUM-CUOTA 
                 MOVE CL-FECHA-VENC          TO WS-FECHA-VENC 
                 MOVE CL-VALOR-CUOTA         TO WS-VALOR-CUOTA 
                 MOVE CL-INTERES             TO WS-INTERES 
                 MOVE CL-CAPITAL             TO WS-CAPITAL 
                 MOVE CL-PAGADO              TO WS-PAGADO 
                 MOVE CL-SALDO-CUOTA         TO WS-SALDO-CUOTA 
                 MOVE CL-SALDO-GLOBAL        TO WS-SALDO-GLOBAL
                 MOVE CL-ESTADO              TO WS-ESTADO 
                 ADD 1 TO WS-COUNT 
                 MOVE WS-CUOTA TO REG-CUOTAS 
                 WRITE REG-CUOTAS 
              END-IF 
           END-PERFORM
           EXEC SQL CLOSE C_CUOTAS END-EXEC
           PERFORM 300-RESPUESTA-SQL.   

       250-LERR-CREDITOS.
           MOVE 0 TO SQLCODE
           MOVE SPACES TO WS-CREDITOS  
           MOVE 0 TO WS-COUNT 
           EXEC SQL OPEN C_CREDITOS END-EXEC
           PERFORM UNTIL SQLCODE = 100
              EXEC SQL
                   FETCH C_CREDITOS
                   INTO :CC-ID-CREDITO          
                        ,:CC-ID-CLIENTE          
                        ,:CC-ID-USUARIO-CR       
                        ,:CC-FECHA-INICIO        
                        ,:CC-FECHA-DESEMBOLSO    
                        ,:CC-DESTINO             
                        ,:CC-MONTO               
                        ,:CC-PLAZO-MESES         
                        ,:CC-TASA-ANUAL          
                        ,:CC-FRECUENCIA-PAGO     
                        ,:CC-SISTEMA-AMORTIZACION
                        ,:CC-SALDO-ACTUAL        
                        ,:CC-INTERES-ACUMULADO   
                        ,:CC-ESTADO              
                        ,:CC-FEC-CREACION        
              END-EXEC
              IF SQLCODE = 0
                 MOVE CC-ID-CREDITO           TO WS-ID-CREDITO-C  
                 MOVE CC-ID-CLIENTE           TO WS-ID-CLIENTE  
                 MOVE CC-ID-USUARIO-CR        TO WS-USUARIO-CR 
                 MOVE CC-FECHA-INICIO         TO WS-FECHA-INICIO  
                 MOVE CC-FECHA-DESEMBOLSO     TO WS-FECHA-DESEMBOLSO  
                 MOVE CC-DESTINO              TO WS-DESTINO  
                 MOVE CC-MONTO                TO WS-MONTO  
                 MOVE CC-PLAZO-MESES          TO WS-PLAZO-MENSES  
                 MOVE CC-TASA-ANUAL           TO WS-TASA-ANUAL  
                 MOVE CC-FRECUENCIA-PAGO      TO WS-FRECUENCIA-PAGO 
                 MOVE CC-SISTEMA-AMORTIZACION TO WS-SISTEMA-AMORTIZACION 
                 MOVE CC-SALDO-ACTUAL         TO WS-SALDO-ACTUAL  
                 MOVE CC-INTERES-ACUMULADO    TO WS-INTERES-ACUMULADO  
                 MOVE CC-ESTADO               TO WS-ESTADO-C 
                 MOVE CC-FECHA-CIERRE         TO WS-FECHA-CIERRE 
                 MOVE CC-FEC-CREACION         TO WS-FEC-CREACION 

                 ADD 1                         TO WS-COUNT 
                 MOVE  WS-CREDITOS             TO REG-CREDITO
                 WRITE REG-CREDITO 
              END-IF 
           END-PERFORM
           EXEC SQL CLOSE C_CREDITOS END-EXEC
           PERFORM 301-RESPUESTA-SQL.  

       260-LEER-CLIENTES.
           MOVE SPACES TO WS-CLIENTES 
           MOVE 0 TO WS-COUNT 
           EXEC SQL OPEN C_CLIENTES END-EXEC
           PERFORM UNTIL SQLCODE = 100
              EXEC SQL
                   FETCH C_CLIENTES
                   INTO  :CL-ID-CLIENTE,
                         :CL-ID-USUARIO-C,
                         :CL-TIPO-DOC,
                         :CL-NUM-DOC,
                         :CL-NOMBRE,
                         :CL-DIRECCION,
                         :CL-TELEFONO,
                         :CL-FEC-CREACION
              END-EXEC
              IF SQLCODE = 0
                 MOVE CL-ID-CLIENTE    TO WS-ID-CLIENTE-C 
                 MOVE CL-ID-USUARIO-C  TO WS-ID-USUARIO-C
                 MOVE CL-TIPO-DOC      TO WS-TIPO-DOC 
                 MOVE CL-NUM-DOC       TO WS-NUM-DOC 
                 MOVE CL-NOMBRE        TO WS-NOMBRE 
                 MOVE CL-DIRECCION     TO WS-DIRECCION 
                 MOVE CL-TELEFONO      TO WS-TELEFONO 
                 MOVE CL-FEC-CREACION  TO WS-FEC-CREACION-C 
                 ADD   1               TO WS-COUNT 
                 MOVE WS-CLIENTES      TO REG-CLIENTE
                 WRITE REG-CLIENTE 
              END-IF 

           END-PERFORM
           EXEC SQL CLOSE C_CLIENTES END-EXEC
           PERFORM 302-RESPUESTA-SQL.
                 

       300-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN WS-COUNT = 0
                    DISPLAY SQLCODE 'FALLO'
               WHEN WS-COUNT > 0
                    DISPLAY 'SUCCESS'
                    DISPLAY 'REGISTROS LEIDOS: ' WS-COUNT 
                    STRING 
                      'REGISTROS LEIDOS: ' DELIMITED BY SIZE 
                      WS-COUNT             DELIMITED BY SIZE 
                      INTO                 REG-CUOTAS 
                    END-STRING
                    WRITE REG-CUOTAS   
           END-EVALUATE.
         
       301-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN WS-COUNT = 0
                    DISPLAY SQLCODE 'FALLO'
               WHEN WS-COUNT > 0
                    DISPLAY 'SUCCESS'
                    DISPLAY 'REGISTROS LEIDOS: ' WS-COUNT 
                    STRING 
                      'REGISTROS LEIDOS: ' DELIMITED BY SIZE 
                      WS-COUNT             DELIMITED BY SIZE 
                      INTO                 REG-CREDITO
                    END-STRING
                    WRITE REG-CREDITO   
           END-EVALUATE.

       302-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN WS-COUNT = 0
                    DISPLAY SQLCODE 'FALLO'
               WHEN WS-COUNT > 0
                    DISPLAY 'SUCCESS'
                    DISPLAY 'REGISTROS LEIDOS: ' WS-COUNT 
                    STRING 
                      'REGISTROS LEIDOS: ' DELIMITED BY SIZE 
                      WS-COUNT             DELIMITED BY SIZE 
                      INTO                 REG-CLIENTE 
                    END-STRING
                    WRITE REG-CLIENTE  
           END-EVALUATE.

       400-END.
           DISPLAY 'FIN DEL PROGRAMA'
           CLOSE SALIDA CREDITO 
           IF FS-CUOTAS NOT = ZEROES 
              DISPLAY 'ERROR AL CERRAR EL FICHERO CUOTAS: ' FS-CUOTAS 
           END-IF 
           IF FS-CREDITO NOT = ZEROES 
              DISPLAY 'ERROR AL CERRAR EL FICHERO CREDITO: ' FS-CREDITO 
           END-IF 
           IF FS-CLIENTE NOT = ZEROES 
              DISPLAY 'ERROR AL CERRAR EL FICHERO CLIENTE: ' FS-CLIENTE  
           END-IF 
           STOP RUN.

       999-CANCELAR.
           IF FS-CUOTAS NOT = ZEROES 
              DISPLAY 'ERROR EN LA APERTURA: ' FS-CUOTAS 
           END-IF 
           IF FS-CREDITO NOT = ZEROES 
              DISPLAY 'ERROR EN LA APERTURA: ' FS-CREDITO 
           END-IF 
           IF FS-CLIENTE NOT = ZEROES 
              DISPLAY 'ERROR EN LA APERTURA: ' FS-CLIENTE  
           END-IF 
           CLOSE SALIDA CREDITO CLIENTE 
           STOP RUN.
           

