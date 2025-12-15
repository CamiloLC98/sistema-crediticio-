      *************************************************************
      *                                                           *
      *   PROGRAMA CONSULTAR CUOTAS DB CICS-DB2 SISTEMA CREDITOS  *
      *                                                           *
      *************************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRLCDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CREDITOS END-EXEC.
           EXEC SQL INCLUDE CUOTAS   END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.

           EXEC SQL 
                DECLARE C_CUOTAS CURSOR FOR
                SELECT 
                   C.ID_CUOTA
                  ,C.ID_CREDITO
                  ,C.NUM_CUOTA
                  ,C.FECHA_VENC
                  ,C.VALOR_CUOTA
                  ,C.INTERES
                  ,C.CAPITAL
                  ,C.PAGADO
                  ,C.SALDO_GLOBAL
                  ,C.ESTADO
                FROM
                   CUOTAS C
                WHERE
                   C.ID_CREDITO = :CL-ID-CREDITO
           END-EXEC.


       01  WS-VARIABLES.
              05 WS-INDEX      PIC 9(2)      VALUE 0.
              05 WS-INDEX1     PIC 9(2)      VALUE 0.

       01  WS-FILAS.                                            
           05 WS-FILA OCCURS 16 TIMES.                          
              10 WS-TXT-FILA PIC X(78).

       01  WS-CUOTA-TABLA.
           05 WS-CUOTAS OCCURS 16 TIMES.
              10 WS-ID-CUOTA             PIC 9(4).
              10 WS-ID-CREDITO           PIC 9(4).
              10 WS-NUM-CUOTA            PIC 9(4).
              10 WS-FECHA-VEN            PIC X(10).
              10 WS-VALOR-CUOTA          PIC 9(8)V99.
              10 WS-INTERES              PIC 9(8)V99.
              10 WS-CAPITAL              PIC 9(8)V99.
              10 WS-PAGADO               PIC 9(8)V99.
              10 WS-SALDO-FINAL          PIC 9(8)V99.
              10 WS-ESTADO               PIC X(1).

       01  WS-MASCARA.
           05 Z-VALOR-CUOTA          PIC ZZ.ZZZ.ZZZ,99.
           05 Z-INTERES              PIC ZZ.ZZZ.ZZZ,99.
           05 Z-CAPITAL              PIC ZZ.ZZZ.ZZZ,99.
           05 Z-SALDO                PIC ZZ.ZZZ.ZZ9,99.  
           05 Z-TT-INT               PIC ZZ.ZZZ.ZZ9,99.  
           05 Z-MONTO                PIC ZZ.ZZZ.ZZ9,99.
           05 Z-TT-PGO               PIC ZZ.ZZZ.ZZ9,99.

       01  WC-TABLE-CUOTA.
           05 WC-N-CUOTA             PIC X(3).
           05 WC-FECHA               PIC X(12).
           05 WC-CUOTA               PIC X(12).
           05 WC-INTERES             PIC X(10).
           05 WC-CAPITAL             PIC X(12).
           05 WC-PAGADO              PIC X(8).
           05 WC-SALDO               PIC X(13).

       01  WX-TABLE-NUMERIC.
           05 WX-CUOTA               PIC 9(8)V99.
              
       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-BUSCAR-CREDITO
           PERFORM 400-TRAER-CUOTAS.
           
       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-BUSCAR-CREDITO.
           MOVE CR-ID-CREDITO TO CC-ID-CREDITO 
           EXEC SQL 
                SELECT  ID_CREDITO
                       ,ID_CLIENTE
                       ,FEC_CREACION
                INTO   :CC-ID-CREDITO
                      ,:CC-ID-CLIENTE
                      ,:CC-FEC-CREACION
                FROM   CREDITOS
                WHERE  ID_CREDITO = :CC-ID-CREDITO
           END-EXEC
           PERFORM 310-RESPUESTA-SQL
           PERFORM 305-BUSCAR-CLIENTE.

       305-BUSCAR-CLIENTE.
           MOVE CC-ID-CLIENTE TO CL-ID-CLIENTE 
           EXEC SQL
                SELECT  ID_CLIENTE
                       ,NUM_DOC
                       ,NOMBRE
                INTO   :CL-ID-CLIENTE
                      ,:CL-NUM-DOC
                      ,:CL-NOMBRE
                FROM    CLIENTES
                WHERE   ID_CLIENTE = :CL-ID-CLIENTE
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       310-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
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

       400-TRAER-CUOTAS.
           MOVE CR-ID-CREDITO TO CL-ID-CREDITO
           MOVE 1 TO WS-INDEX 

           EXEC SQL OPEN C_CUOTAS END-EXEC
           PERFORM UNTIL SQLCODE NOT = 0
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
                             :CL-SALDO-GLOBAL,
                             :CL-ESTADO
                   END-EXEC
                   IF SQLCODE = 0
                      MOVE CL-ID-CUOTA     TO WS-ID-CUOTA(WS-INDEX)
                      MOVE CL-ID-CREDITO   TO WS-ID-CREDITO(WS-INDEX)
                      MOVE CL-NUM-CUOTA    TO WS-NUM-CUOTA(WS-INDEX)
                      MOVE CL-FECHA-VENC   TO WS-FECHA-VEN(WS-INDEX)
                      MOVE CL-VALOR-CUOTA  TO WS-VALOR-CUOTA(WS-INDEX)
                      MOVE CL-INTERES      TO WS-INTERES(WS-INDEX)
                      MOVE CL-CAPITAL      TO WS-CAPITAL(WS-INDEX)
                      MOVE CL-PAGADO       TO WS-PAGADO(WS-INDEX)
                      MOVE CL-SALDO-GLOBAL TO WS-SALDO-FINAL(WS-INDEX)
                      MOVE CL-ESTADO       TO WS-ESTADO(WS-INDEX)
                      ADD 1 TO WS-INDEX 
                    END-IF 
                    
           END-PERFORM
           EXEC  SQL CLOSE C_CUOTAS END-EXEC
           PERFORM 410-RESPUESTA-SQL.
                

       410-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                  CONTINUE 
               WHEN SQLCODE >= 100
                    MOVE CR-OK     TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                    PERFORM 420-MOVER-DATOS-A-COMMAREA 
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

       420-MOVER-DATOS-A-COMMAREA.
           MOVE 1 TO WS-INDEX1
           MOVE SPACES TO WS-FILAS

           PERFORM UNTIL WS-INDEX1 > WS-INDEX - 1
              MOVE SPACES TO WS-MASCARA
              MOVE SPACES TO WC-TABLE-CUOTA                  

              MOVE WS-VALOR-CUOTA(WS-INDEX1) TO Z-VALOR-CUOTA  
              MOVE WS-INTERES(WS-INDEX1)     TO Z-INTERES 
              MOVE WS-CAPITAL(WS-INDEX1)     TO Z-CAPITAL
              MOVE WS-PAGADO(WS-INDEX1)      TO Z-TT-PGO 
              MOVE WS-SALDO-FINAL(WS-INDEX1) TO Z-SALDO 

              MOVE WS-INDEX1               TO WC-N-CUOTA 
              MOVE WS-FECHA-VEN(WS-INDEX1) TO WC-FECHA
              MOVE Z-VALOR-CUOTA           TO WC-CUOTA 
              MOVE Z-CAPITAL               TO WC-CAPITAL 
              MOVE Z-INTERES               TO WC-INTERES 
              MOVE Z-TT-PGO                TO WC-PAGADO 
              MOVE Z-SALDO                 TO WC-SALDO 

              IF WS-PAGADO(WS-INDEX1) = 0
                 MOVE 0 TO WC-PAGADO 
              END-IF 
  

              STRING
                WC-N-CUOTA         DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-FECHA           DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-CUOTA           DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-INTERES         DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-CAPITAL         DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-PAGADO          DELIMITED BY SIZE 
                '|'                DELIMITED BY SIZE 
                WC-SALDO           DELIMITED BY SIZE 
                INTO               WS-TXT-FILA(WS-INDEX1)
              END-STRING
              ADD 1 TO WS-INDEX1  
           END-PERFORM

           MOVE SPACES TO CR-CREDITO 

           MOVE CC-ID-CREDITO         TO CR-ID-CREDITO 
           MOVE CC-FEC-CREACION(1:10) TO CR-FECHA-INI 
           MOVE CL-NUM-DOC            TO CR-NRO-DOC 
           MOVE CL-NOMBRE(1:32)       TO CR-NOMBRE 

           MOVE WS-TXT-FILA(1)   TO  CR-FILA1              
           MOVE WS-TXT-FILA(2)   TO  CR-FILA2 
           MOVE WS-TXT-FILA(3)   TO  CR-FILA3
           MOVE WS-TXT-FILA(4)   TO  CR-FILA4 
           MOVE WS-TXT-FILA(5)   TO  CR-FILA5 
           MOVE WS-TXT-FILA(6)   TO  CR-FILA6 
           MOVE WS-TXT-FILA(7)   TO  CR-FILA7 
           MOVE WS-TXT-FILA(8)   TO  CR-FILA8 
           MOVE WS-TXT-FILA(9)   TO  CR-FILA9               
           MOVE WS-TXT-FILA(10)  TO  CR-FILA10  
           MOVE WS-TXT-FILA(11)  TO  CR-FILA11 
           MOVE WS-TXT-FILA(12)  TO  CR-FILA12  
           MOVE WS-TXT-FILA(13)  TO  CR-FILA13  
           MOVE WS-TXT-FILA(14)  TO  CR-FILA14 
           MOVE WS-TXT-FILA(15)  TO  CR-FILA15  
           MOVE WS-TXT-FILA(16)  TO  CR-FILA16.
           
       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA 
           GOBACK.
